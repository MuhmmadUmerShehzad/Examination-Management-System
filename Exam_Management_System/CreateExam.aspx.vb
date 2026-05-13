Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class CreateExam
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Not IsPostBack Then
            LoadCourses()
        End If
    End Sub

    Private Sub LoadCourses()
        Dim query As String = "SELECT course_id, course_name + ' (' + course_code + ')' as display_name FROM Courses"
        Dim role As String = If(Session("UserRole") IsNot Nothing, Session("UserRole").ToString(), "")
        If role = "teacher" Then
            query &= " WHERE teacher_id = @TeacherId"
        End If

        Dim parameters As SqlParameter() = {New SqlParameter("@TeacherId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, If(role = "teacher", parameters, Nothing))

        ddlCourses.DataSource = dt
        ddlCourses.DataTextField = "display_name"
        ddlCourses.DataValueField = "course_id"
        ddlCourses.DataBind()
        ddlCourses.Items.Insert(0, New ListItem("-- Select Course --", "0"))
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        Dim title As String = txtTitle.Text.Trim()
        Dim desc As String = txtDesc.Text.Trim()
        Dim duration As String = txtDuration.Text.Trim()
        Dim startTime As String = txtStartTime.Text
        Dim endTime As String = txtEndTime.Text
        Dim courseId As String = ddlCourses.SelectedValue

        If title = "" OrElse duration = "" OrElse startTime = "" OrElse endTime = "" OrElse courseId = "0" Then
            lblMsg.Text = "Please fill in all required fields."
            lblMsg.ForeColor = Drawing.Color.Red
            Return
        End If

        Try
            Dim query As String = "INSERT INTO Exams (title, description, duration_minutes, start_time, end_time, course_id, created_by) " &
                                 "VALUES (@Title, @Desc, @Duration, @Start, @End, @CourseId, @UserId)"
            Dim parameters As SqlParameter() = {
                New SqlParameter("@Title", title),
                New SqlParameter("@Desc", desc),
                New SqlParameter("@Duration", Convert.ToInt32(duration)),
                New SqlParameter("@Start", Convert.ToDateTime(startTime)),
                New SqlParameter("@End", Convert.ToDateTime(endTime)),
                New SqlParameter("@CourseId", Convert.ToInt32(courseId)),
                New SqlParameter("@UserId", Session("UserId"))
            }

            DBHelper.ExecuteNonQuery(query, parameters)
            Response.Redirect("ManageExams.aspx")
        Catch ex As Exception
            lblMsg.Text = "Error: " & ex.Message
            lblMsg.ForeColor = Drawing.Color.Red
        End Try
    End Sub
End Class
