Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports ExamManagementSystem

' This page displays all exams that are currently active and NOT yet attempted by the student
Partial Class StudentExams
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' 1. Check if the user is logged in
        If Not Context.User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        ' 2. Verify that the user is actually a student
        If Session("UserRole") Is Nothing OrElse Session("UserRole").ToString().ToLower() <> "student" Then
            Response.Redirect("TeacherDashboard.aspx")
        End If

        ' 3. Load the exams on the first visit
        If Not IsPostBack Then
            LoadAvailableExams()
        End If
    End Sub

    ' Fetches exams from the database that meet the criteria
    Private Sub LoadAvailableExams()
        Try
            Dim studentId As Integer = Convert.ToInt32(Session("UserId"))

            ' Query explanation:
            ' We select exams that have started and not yet ended (Current time is between start and end)
            ' AND we exclude any exam that this student has already submitted an attempt for
            Dim query As String = "SELECT e.*, c.course_code, " &
                                 "(SELECT COUNT(*) FROM Questions q WHERE q.exam_id = e.exam_id) as total_questions " &
                                 "FROM Exams e " &
                                 "JOIN Courses c ON e.course_id = c.course_id " &
                                 "WHERE e.start_time <= GETDATE() AND e.end_time >= GETDATE() " &
                                 "AND e.exam_id NOT IN (SELECT exam_id FROM ExamAttempts WHERE student_id = @StudentId AND status = 'submitted') " &
                                 "ORDER BY e.end_time ASC"

            Dim parameters As SqlParameter() = {New SqlParameter("@StudentId", studentId)}
            Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

            ' Bind to repeater if we have data, otherwise show the "No Exams" panel
            If dt.Rows.Count > 0 Then
                rptExams.DataSource = dt
                rptExams.DataBind()
                rptExams.Visible = True
                pnlNoExams.Visible = False
            Else
                rptExams.Visible = False
                pnlNoExams.Visible = True
            End If

        Catch ex As Exception
            ' Simple error handling for a student project
            Response.Write("<script>alert('Error loading exams: " & ex.Message.Replace("'", "") & "');</script>")
        End Try
    End Sub

End Class
