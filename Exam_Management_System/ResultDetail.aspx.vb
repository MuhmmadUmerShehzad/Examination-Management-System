Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports ExamManagementSystem

' This page shows the specific details of a single exam attempt for a student
Partial Class ResultDetail
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' 1. Security Check
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        ' 2. Get the Attempt ID from the URL
        Dim attemptIdStr As String = Request.QueryString("attempt_id")
        If String.IsNullOrEmpty(attemptIdStr) Then
            Response.Redirect("StudentResults.aspx")
        End If

        ' 3. Load the data
        If Not IsPostBack Then
            LoadResultDetails(Convert.ToInt32(attemptIdStr))
        End If
    End Sub

    ' Fetches all relevant information about the specific exam attempt
    Private Sub LoadResultDetails(attemptId As Integer)
        Try
            ' We need to join multiple tables to get the full picture:
            ' ExamAttempts (score, date) -> Exams (title) -> Courses (name)
            Dim query As String = "SELECT a.*, e.title as exam_title, e.exam_id, c.course_name " &
                                 "FROM ExamAttempts a " &
                                 "JOIN Exams e ON a.exam_id = e.exam_id " &
                                 "JOIN Courses c ON e.course_id = c.course_id " &
                                 "WHERE a.attempt_id = @AttemptId AND a.student_id = @UserId"
            
            Dim parameters As SqlParameter() = {
                New SqlParameter("@AttemptId", attemptId),
                New SqlParameter("@UserId", Session("UserId"))
            }

            Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

            ' If we found the record
            If dt.Rows.Count > 0 Then
                Dim row As DataRow = dt.Rows(0)
                Dim examId As Integer = Convert.ToInt32(row("exam_id"))
                
                ' Set basic info
                litExamTitle.Text = row("exam_title").ToString()
                litCourse.Text = row("course_name").ToString()
                litDate.Text = Convert.ToDateTime(row("submitted_at")).ToString("MMMM dd, yyyy (hh:mm tt)")
                
                Dim score As Integer = Convert.ToInt32(row("total_score"))
                litScore.Text = score.ToString()

                ' Calculate Max Marks (assuming 10 marks per question based on ExamPortal logic)
                Dim qCountQuery As String = "SELECT COUNT(*) FROM Questions WHERE exam_id = @ExamId"
                Dim maxQs As Integer = Convert.ToInt32(DBHelper.ExecuteScalar(qCountQuery, {New SqlParameter("@ExamId", examId)}))
                Dim totalMarks As Integer = maxQs * 10
                litMaxMarks.Text = totalMarks.ToString()

                ' Calculate Percentage
                Dim percentage As Double = 0
                If totalMarks > 0 Then
                    percentage = (score / totalMarks) * 100
                End If
                litPercentage.Text = percentage.ToString("0")

                ' Determine Status and Note
                If percentage >= 50 Then
                    lblStatus.Text = "PASSED"
                    lblStatus.CssClass = "status-pill status-pass"
                    litNote.Text = "Great job! You have successfully cleared this examination. Your performance shows a good understanding of the course material."
                Else
                    lblStatus.Text = "FAILED"
                    lblStatus.CssClass = "status-pill status-fail"
                    litNote.Text = "Don't be discouraged! It seems you need to review some concepts. We recommend consulting your teacher for feedback on this exam."
                End If

            Else
                ' Security: If attempt doesn't belong to student or doesn't exist
                Response.Redirect("StudentResults.aspx")
            End If

        Catch ex As Exception
            ' Simple student-style error message
            litNote.Text = "An error occurred while loading result details: " & ex.Message
        End Try
    End Sub

End Class
