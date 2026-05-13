Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class Result
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If String.IsNullOrEmpty(Request.QueryString("attempt_id")) Then
            Response.Redirect("Dashboard.aspx")
        End If

        Dim attemptId As Integer = Convert.ToInt32(Request.QueryString("attempt_id"))
        LoadResult(attemptId)
    End Sub

    Private Sub LoadResult(attemptId As Integer)
        Dim query As String = "SELECT a.total_score, (SELECT SUM(marks) FROM Questions WHERE exam_id = a.exam_id) as total_possible " &
                             "FROM ExamAttempts a WHERE a.attempt_id = @AttemptId"
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, {New SqlParameter("@AttemptId", attemptId)})

        If dt.Rows.Count > 0 Then
            Dim score As Decimal = Convert.ToDecimal(dt.Rows(0)("total_score"))
            Dim total As Decimal = Convert.ToDecimal(dt.Rows(0)("total_possible"))
            
            litMarks.Text = score.ToString("0.##")
            litTotal.Text = total.ToString("0.##")
            
            If total > 0 Then
                Dim percentage As Decimal = (score / total) * 100
                litScore.Text = percentage.ToString("0")
            Else
                litScore.Text = "0"
            End If
        End If
    End Sub
End Class
