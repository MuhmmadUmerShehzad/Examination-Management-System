Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports ExamManagementSystem

' This page allows teachers to view their subjects and invite students to join
Partial Class Subjects
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Check if teacher is logged in
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse Session("UserRole").ToString().ToLower() <> "teacher" Then
            Response.Redirect("Dashboard.aspx")
        End If

        If Not IsPostBack Then
            LoadSubjects()
        End If
    End Sub

    ' Loads the subjects created by this teacher
    Private Sub LoadSubjects()
        Try
            Dim teacherId As Integer = Convert.ToInt32(Session("UserId"))
            
            ' Query to get courses and count of joined students
            Dim query As String = "SELECT c.*, " &
                                 "(SELECT COUNT(*) FROM CourseEnrollments ce WHERE ce.course_id = c.course_id AND ce.status = 'joined') as student_count " &
                                 "FROM Courses c " &
                                 "WHERE c.teacher_id = @TeacherId"
            
            Dim dt As DataTable = DBHelper.ExecuteQuery(query, {New SqlParameter("@TeacherId", teacherId)})
            
            If dt.Rows.Count > 0 Then
                rptSubjects.DataSource = dt
                rptSubjects.DataBind()
                rptSubjects.Visible = True
                pnlNoSubjects.Visible = False
            Else
                rptSubjects.Visible = False
                pnlNoSubjects.Visible = True
            End If
        Catch ex As Exception
            lblMsg.Text = "Error: " & ex.Message
        End Try
    End Sub

    ' Handles invitation sending
    Protected Sub rptSubjects_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        If e.CommandName = "Invite" Then
            Dim courseId As Integer = Convert.ToInt32(e.CommandArgument)
            Dim txtEmail As TextBox = DirectCast(e.Item.FindControl("txtStudentEmail"), TextBox)
            Dim studentEmail As String = txtEmail.Text.Trim()

            If String.IsNullOrEmpty(studentEmail) Then
                lblMsg.Text = "Please enter a student email."
                lblMsg.ForeColor = Drawing.Color.Red
                Return
            End If

            Try
                ' 1. Find the student by email
                Dim studentQuery As String = "SELECT user_id FROM Users WHERE email = @Email AND role = 'student'"
                Dim studentIdObj = DBHelper.ExecuteScalar(studentQuery, {New SqlParameter("@Email", studentEmail)})

                If studentIdObj Is Nothing Then
                    lblMsg.Text = "No student found with this email."
                    lblMsg.ForeColor = Drawing.Color.Red
                    Return
                End If

                Dim studentId As Integer = Convert.ToInt32(studentIdObj)

                ' 2. Check if already enrolled or invited
                Dim checkQuery As String = "SELECT COUNT(*) FROM CourseEnrollments WHERE course_id = @CourseId AND student_id = @StudentId"
                Dim count As Integer = Convert.ToInt32(DBHelper.ExecuteScalar(checkQuery, {
                    New SqlParameter("@CourseId", courseId),
                    New SqlParameter("@StudentId", studentId)
                }))

                If count > 0 Then
                    lblMsg.Text = "Student is already invited or enrolled in this subject."
                    lblMsg.ForeColor = Drawing.Color.Orange
                    Return
                End If

                ' 3. Insert invitation
                Dim inviteQuery As String = "INSERT INTO CourseEnrollments (course_id, student_id, status) VALUES (@CourseId, @StudentId, 'invited')"
                DBHelper.ExecuteNonQuery(inviteQuery, {
                    New SqlParameter("@CourseId", courseId),
                    New SqlParameter("@StudentId", studentId)
                })

                lblMsg.Text = "Invitation sent successfully to " & studentEmail
                lblMsg.ForeColor = Drawing.Color.Green
                txtEmail.Text = "" ' Clear the box

            Catch ex As Exception
                lblMsg.Text = "Error sending invitation: " & ex.Message
                lblMsg.ForeColor = Drawing.Color.Red
            End Try
        End If
    End Sub

End Class
