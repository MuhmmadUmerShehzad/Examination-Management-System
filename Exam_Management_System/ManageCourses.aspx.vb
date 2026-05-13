Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class ManageCourses
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        ' Check if user is a teacher or admin
        If Session("UserRole") Is Nothing OrElse (Session("UserRole").ToString() <> "teacher" AndAlso Session("UserRole").ToString() <> "admin") Then
            Response.Redirect("Dashboard.aspx")
        End If

        If Not IsPostBack Then
            LoadCourses()
        End If
    End Sub

    Private Sub LoadCourses()
        Dim query As String = ""
        Dim parameters As SqlParameter() = Nothing

        Dim role As String = If(Session("UserRole") IsNot Nothing, Session("UserRole").ToString(), "")
        If role = "admin" Then
            query = "SELECT * FROM Courses ORDER BY course_name"
        Else
            ' Teachers only see their own courses
            query = "SELECT * FROM Courses WHERE teacher_id = @TeacherId ORDER BY course_name"
            parameters = {New SqlParameter("@TeacherId", Session("UserId"))}
        End If

        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)
        rptCourses.DataSource = dt
        rptCourses.DataBind()
    End Sub

    Protected Sub btnAddCourse_Click(sender As Object, e As EventArgs)
        Dim name As String = txtCourseName.Text.Trim()
        Dim code As String = txtCourseCode.Text.Trim()

        If String.IsNullOrEmpty(name) OrElse String.IsNullOrEmpty(code) Then
            lblMsg.Text = "Course name and code are required."
            lblMsg.ForeColor = Drawing.Color.Red
            Return
        End If

        Try
            Dim query As String = "INSERT INTO Courses (course_name, course_code, teacher_id) VALUES (@Name, @Code, @TeacherId)"
            Dim parameters As SqlParameter() = {
                New SqlParameter("@Name", name),
                New SqlParameter("@Code", code),
                New SqlParameter("@TeacherId", Session("UserId"))
            }

            DBHelper.ExecuteNonQuery(query, parameters)
            lblMsg.Text = "Course added successfully!"
            lblMsg.ForeColor = Drawing.Color.Green
            txtCourseName.Text = ""
            txtCourseCode.Text = ""
            LoadCourses()
        Catch ex As SqlException
            If ex.Number = 2627 Then
                lblMsg.Text = "Course code already exists."
            Else
                lblMsg.Text = "Error: " & ex.Message
            End If
            lblMsg.ForeColor = Drawing.Color.Red
        End Try
    End Sub

    Protected Sub rptCourses_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles rptCourses.ItemCommand
        If e.CommandName = "Delete" Then
            Dim courseId As Integer = Convert.ToInt32(e.CommandArgument)
            Try
                Dim query As String = "DELETE FROM Courses WHERE course_id = @CourseId"
                Dim parameters As SqlParameter() = {New SqlParameter("@CourseId", courseId)}
                DBHelper.ExecuteNonQuery(query, parameters)
                lblMsg.Text = "Course deleted successfully!"
                lblMsg.ForeColor = Drawing.Color.Green
                LoadCourses()
            Catch ex As Exception
                lblMsg.Text = "Cannot delete course: It might have associated exams."
                lblMsg.ForeColor = Drawing.Color.Red
            End Try
        End If
    End Sub
End Class
