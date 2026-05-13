Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class ManageQuestions
    Inherits Page

    Dim examId As Integer

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If String.IsNullOrEmpty(Request.QueryString("exam_id")) Then
            Response.Redirect("ManageExams.aspx")
        End If

        examId = Convert.ToInt32(Request.QueryString("exam_id"))

        If Not IsPostBack Then
            LoadExamDetails()
            LoadQuestions()
        End If
    End Sub

    Private Sub LoadExamDetails()
        Dim query As String = "SELECT title FROM Exams WHERE exam_id = @ExamId"
        Dim parameters As SqlParameter() = {New SqlParameter("@ExamId", examId)}
        Dim title As Object = DBHelper.ExecuteScalar(query, parameters)
        If title IsNot Nothing Then
            hExamTitle.InnerText = "Questions for: " & title.ToString()
        End If
    End Sub

    Private Sub LoadQuestions()
        Dim query As String = "SELECT * FROM Questions WHERE exam_id = @ExamId ORDER BY question_id"
        Dim parameters As SqlParameter() = {New SqlParameter("@ExamId", examId)}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)
        rptQuestions.DataSource = dt
        rptQuestions.DataBind()
    End Sub

    Protected Sub btnAdd_Click(sender As Object, e As EventArgs)
        Dim qText As String = txtQuestion.Text.Trim()
        Dim a As String = txtA.Text.Trim()
        Dim b As String = txtB.Text.Trim()
        Dim c As String = txtC.Text.Trim()
        Dim d As String = txtD.Text.Trim()
        Dim correct As String = ddlCorrect.SelectedValue
        Dim marks As String = txtMarks.Text.Trim()

        If qText = "" OrElse a = "" OrElse b = "" OrElse c = "" OrElse d = "" OrElse marks = "" Then
            lblMsg.Text = "Please fill in all fields."
            lblMsg.ForeColor = Drawing.Color.Red
            Return
        End If

        Try
            Dim query As String = "INSERT INTO Questions (exam_id, question_text, option_a, option_b, option_c, option_d, correct_option, marks) " &
                                 "VALUES (@ExamId, @Text, @A, @B, @C, @D, @Correct, @Marks)"
            Dim parameters As SqlParameter() = {
                New SqlParameter("@ExamId", examId),
                New SqlParameter("@Text", qText),
                New SqlParameter("@A", a),
                New SqlParameter("@B", b),
                New SqlParameter("@C", c),
                New SqlParameter("@D", d),
                New SqlParameter("@Correct", correct),
                New SqlParameter("@Marks", Convert.ToInt32(marks))
            }

            DBHelper.ExecuteNonQuery(query, parameters)
            lblMsg.Text = "Question added!"
            lblMsg.ForeColor = Drawing.Color.Green
            
            ' Clear fields
            txtQuestion.Text = ""
            txtA.Text = ""
            txtB.Text = ""
            txtC.Text = ""
            txtD.Text = ""
            txtMarks.Text = "1"
            
            LoadQuestions()
        Catch ex As Exception
            lblMsg.Text = "Error: " & ex.Message
            lblMsg.ForeColor = Drawing.Color.Red
        End Try
    End Sub

    Protected Sub rptQuestions_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles rptQuestions.ItemCommand
        If e.CommandName = "Delete" Then
            Dim qId As Integer = Convert.ToInt32(e.CommandArgument)
            Try
                Dim query As String = "DELETE FROM Questions WHERE question_id = @QId"
                Dim parameters As SqlParameter() = {New SqlParameter("@QId", qId)}
                DBHelper.ExecuteNonQuery(query, parameters)
                LoadQuestions()
            Catch ex As Exception
                lblMsg.Text = "Error deleting question."
            End Try
        End If
    End Sub
End Class
