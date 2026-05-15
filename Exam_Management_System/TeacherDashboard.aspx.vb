Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class TeacherDashboard
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse Session("UserRole").ToString().ToLower() <> "teacher" Then
            Response.Redirect("Login.aspx")
        End If

        If Not IsPostBack Then
            LoadExams()
        End If
    End Sub

    Private Sub LoadExams()
        Dim query As String = "SELECT e.exam_id, e.title, e.start_time, e.end_time, c.course_name, " &
                             "(SELECT COUNT(*) FROM ExamAttempts WHERE exam_id = e.exam_id AND status = 'submitted') as attempt_count, " &
                             "(SELECT AVG(total_score) FROM ExamAttempts WHERE exam_id = e.exam_id AND status = 'submitted') as avg_score " &
                             "FROM Exams e " &
                             "JOIN Courses c ON e.course_id = c.course_id " &
                             "WHERE e.created_by = @TeacherId " &
                             "ORDER BY e.start_time DESC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@TeacherId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptExams.DataSource = dt
            rptExams.DataBind()
            pnlNoExams.Visible = False
        Else
            pnlNoExams.Visible = True
        End If
    End Sub

    Public Function GetStatusText(startTime As Object, endTime As Object) As String
        Dim sTime As DateTime = Convert.ToDateTime(startTime)
        Dim eTime As DateTime = Convert.ToDateTime(endTime)
        Dim now As DateTime = DateTime.Now

        If now < sTime Then
            Return "Scheduled"
        ElseIf now >= sTime AndAlso now <= eTime Then
            Return "Active"
        Else
            Return "Closed"
        End If
    End Function

    Public Function GetStatusClass(startTime As Object, endTime As Object) As String
        Dim sTime As DateTime = Convert.ToDateTime(startTime)
        Dim eTime As DateTime = Convert.ToDateTime(endTime)
        Dim now As DateTime = DateTime.Now

        If now < sTime Then
            Return "status-scheduled"
        ElseIf now >= sTime AndAlso now <= eTime Then
            Return "status-active"
        Else
            Return "status-closed"
        End If
    End Function
End Class
