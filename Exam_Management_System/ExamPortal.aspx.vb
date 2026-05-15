Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem
Imports System.Web.Script.Serialization

Partial Class ExamPortal
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        Dim examIdStr As String = Request.QueryString("exam_id")
        If String.IsNullOrEmpty(examIdStr) Then
            Response.Redirect("StudentDashboard.aspx")
        End If

        Dim examId As Integer = Convert.ToInt32(examIdStr)

        If Not IsPostBack Then
            LoadExam(examId)
        End If
    End Sub

    Private Sub LoadExam(examId As Integer)
        ' Check if already attempted
        Dim checkQuery As String = "SELECT COUNT(*) FROM ExamAttempts WHERE student_id = @StudentId AND exam_id = @ExamId AND status = 'submitted'"
        Dim checkParams As SqlParameter() = {
            New SqlParameter("@StudentId", Session("UserId")),
            New SqlParameter("@ExamId", examId)
        }
        If Convert.ToInt32(DBHelper.ExecuteScalar(checkQuery, checkParams)) > 0 Then
            Response.Redirect("StudentDashboard.aspx")
            Return
        End If

        ' Fetch Exam Details
        Dim examQuery As String = "SELECT title, duration_minutes, start_time, end_time FROM Exams WHERE exam_id = @ExamId"
        Dim dtExam As DataTable = DBHelper.ExecuteQuery(examQuery, {New SqlParameter("@ExamId", examId)})

        If dtExam.Rows.Count > 0 Then
            Dim row As DataRow = dtExam.Rows(0)
            examTitleLabel.InnerText = row("title").ToString()
            Dim duration As Integer = Convert.ToInt32(row("duration_minutes"))
            
            ' Fetch Questions
            Dim qQuery As String = "SELECT question_id, question_text, option_a, option_b, option_c, option_d FROM Questions WHERE exam_id = @ExamId"
            Dim dtQs As DataTable = DBHelper.ExecuteQuery(qQuery, {New SqlParameter("@ExamId", examId)})

            Dim qList As New List(Of Object)()
            For Each qRow As DataRow In dtQs.Rows
                qList.Add(New With {
                    .id = qRow("question_id"),
                    .text = qRow("question_text"),
                    .option_a = qRow("option_a"),
                    .option_b = qRow("option_b"),
                    .option_c = qRow("option_c"),
                    .option_d = qRow("option_d")
                })
            Next

            ' Initialize JS
            Dim serializer As New JavaScriptSerializer()
            Dim qJson As String = serializer.Serialize(qList)
            Dim timeLeft As Integer = duration * 60

            ' Create Attempt record if not exists
            CreateAttemptIfNotExists(examId)

            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "init", "initExam(" & qJson & ", " & timeLeft & ");", True)
        Else
            Response.Redirect("StudentDashboard.aspx")
        End If
    End Sub

    Private Sub CreateAttemptIfNotExists(examId As Integer)
        Dim query As String = "IF NOT EXISTS (SELECT 1 FROM ExamAttempts WHERE student_id = @StudentId AND exam_id = @ExamId) " &
                             "INSERT INTO ExamAttempts (student_id, exam_id, start_time, status) " &
                             "VALUES (@StudentId, @ExamId, GETDATE(), 'in_progress')"
        
        Dim parameters As SqlParameter() = {
            New SqlParameter("@StudentId", Session("UserId")),
            New SqlParameter("@ExamId", examId)
        }
        DBHelper.ExecuteNonQuery(query, parameters)
    End Sub

    Protected Sub btnSubmit_Click(sender As Object, e As EventArgs)
        Dim examId As Integer = Convert.ToInt32(Request.QueryString("exam_id"))
        Dim answersJson As String = hfAnswers.Value
        
        If String.IsNullOrEmpty(answersJson) Then
            ' No answers selected? 
            answersJson = "{}"
        End If

        Dim serializer As New JavaScriptSerializer()
        Dim answersDict As Dictionary(Of String, String) = serializer.Deserialize(Of Dictionary(Of String, String))(answersJson)

        ' Fetch Correct Answers
        Dim qQuery As String = "SELECT question_id, correct_option FROM Questions WHERE exam_id = @ExamId"
        Dim dtQs As DataTable = DBHelper.ExecuteQuery(qQuery, {New SqlParameter("@ExamId", examId)})

        Dim score As Integer = 0
        For Each row As DataRow In dtQs.Rows
            Dim qId As String = row("question_id").ToString()
            Dim correctOpt As String = row("correct_option").ToString().ToLower()

            If answersDict.ContainsKey(qId) AndAlso answersDict(qId).ToLower() = correctOpt Then
                score += 10 ' 10 points per question
            End If
        Next

        ' Update Attempt
        Dim queryU As String = "UPDATE ExamAttempts SET submitted_at = GETDATE(), total_score = @Score, status = 'submitted' " &
                              "WHERE student_id = @StudentId AND exam_id = @ExamId"
        
        Dim parametersU As SqlParameter() = {
            New SqlParameter("@Score", score),
            New SqlParameter("@StudentId", Session("UserId")),
            New SqlParameter("@ExamId", examId)
        }

        DBHelper.ExecuteNonQuery(queryU, parametersU)
        Response.Redirect("StudentDashboard.aspx?msg=Exam Submitted Successfully! Score: " & score)
    End Sub
End Class
