Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class StudentResults
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Context.User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Not IsPostBack Then
            LoadResults()
        End If
    End Sub

    Private Sub LoadResults()
        Dim query As String = "SELECT a.attempt_id, a.total_score, a.submitted_at, e.title, c.course_name, " &
                             "(SELECT COUNT(*) * 10 FROM Questions q WHERE q.exam_id = e.exam_id) as max_score " &
                             "FROM ExamAttempts a " &
                             "JOIN Exams e ON a.exam_id = e.exam_id " &
                             "JOIN Courses c ON e.course_id = c.course_id " &
                             "WHERE a.student_id = @StudentId AND a.status = 'submitted' " &
                             "ORDER BY a.submitted_at DESC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@StudentId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptResults.DataSource = dt
            rptResults.DataBind()
            pnlNoResults.Visible = False
        Else
            pnlNoResults.Visible = True
        End If
    End Sub
End Class
