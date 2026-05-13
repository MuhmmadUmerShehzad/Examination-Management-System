Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class StudentDashboard
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Context.User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse Session("UserRole").ToString().ToLower() <> "student" Then
            Response.Redirect("TeacherDashboard.aspx") ' Or fallback
        End If

        If Not IsPostBack Then
            LoadUpcomingExams()
            LoadPreviousResults()
        End If
    End Sub

    Private Sub LoadUpcomingExams()
        ' Fetch active or upcoming exams that the student hasn't attempted yet
        Dim query As String = "SELECT e.exam_id, e.title, e.start_time, e.duration_minutes, c.course_code " &
                             "FROM Exams e " &
                             "JOIN Courses c ON e.course_id = c.course_id " &
                             "WHERE e.end_time > GETDATE() " &
                             "AND e.exam_id NOT IN (SELECT exam_id FROM ExamAttempts WHERE student_id = @UserId AND status = 'submitted') " &
                             "ORDER BY e.start_time ASC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@UserId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptUpcomingExams.DataSource = dt
            rptUpcomingExams.DataBind()
            pnlNoUpcoming.Visible = False
        Else
            pnlNoUpcoming.Visible = True
        End If
    End Sub

    Private Sub LoadPreviousResults()
        ' Fetch completed exam attempts for the student
        Dim query As String = "SELECT e.title, a.submitted_at, a.total_score, " &
                             "(SELECT COUNT(*) * 10 FROM Questions q WHERE q.exam_id = e.exam_id) as max_score " &
                             "FROM ExamAttempts a " &
                             "JOIN Exams e ON a.exam_id = e.exam_id " &
                             "WHERE a.student_id = @UserId AND a.status = 'submitted' " &
                             "ORDER BY a.submitted_at DESC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@UserId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptPreviousResults.DataSource = dt
            rptPreviousResults.DataBind()
            pnlNoResults.Visible = False
        Else
            pnlNoResults.Visible = True
        End If
    End Sub
End Class
