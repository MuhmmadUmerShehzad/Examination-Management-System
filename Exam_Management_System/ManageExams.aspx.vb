Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class ManageExams
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse (Session("UserRole").ToString() <> "teacher" AndAlso Session("UserRole").ToString() <> "admin") Then
            Response.Redirect("Dashboard.aspx")
        End If

        If Not IsPostBack Then
            LoadExams()
        End If
    End Sub

    Private Sub LoadExams()
        Dim query As String = "SELECT e.*, c.course_name FROM Exams e JOIN Courses c ON e.course_id = c.course_id "
        Dim parameters As SqlParameter() = Nothing

        Dim role As String = If(Session("UserRole") IsNot Nothing, Session("UserRole").ToString(), "")
        If role = "teacher" Then
            query &= " WHERE e.created_by = @UserId "
            parameters = {New SqlParameter("@UserId", Session("UserId"))}
        End If

        query &= " ORDER BY e.start_time DESC"

        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)
        rptExams.DataSource = dt
        rptExams.DataBind()
    End Sub

    Public Function GetStatusBadge(startTime As Object, endTime As Object) As String
        Dim sTime As DateTime = Convert.ToDateTime(startTime)
        Dim eTime As DateTime = Convert.ToDateTime(endTime)
        Dim now As DateTime = DateTime.Now

        If now < sTime Then
            Return "<span class='status-badge status-upcoming'>Upcoming</span>"
        ElseIf now >= sTime AndAlso now <= eTime Then
            Return "<span class='status-badge status-active'>Active</span>"
        Else
            Return "<span class='status-badge status-expired'>Expired</span>"
        End If
    End Function

    Protected Sub rptExams_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles rptExams.ItemCommand
        If e.CommandName = "Delete" Then
            Dim examId As Integer = Convert.ToInt32(e.CommandArgument)
            Try
                Dim query As String = "DELETE FROM Exams WHERE exam_id = @ExamId"
                Dim parameters As SqlParameter() = {New SqlParameter("@ExamId", examId)}
                DBHelper.ExecuteNonQuery(query, parameters)
                lblMsg.Text = "Exam deleted successfully!"
                lblMsg.ForeColor = Drawing.Color.Green
                LoadExams()
            Catch ex As Exception
                lblMsg.Text = "Error deleting exam: " & ex.Message
                lblMsg.ForeColor = Drawing.Color.Red
            End Try
        End If
    End Sub
End Class
