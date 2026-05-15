Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Linq
Imports System.Web
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class Login
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If User.Identity.IsAuthenticated Then
            ' Redirect based on role
            If Session("UserRole") IsNot Nothing Then
                Dim roleLower As String = Session("UserRole").ToString().ToLower()
                If roleLower = "admin" Then
                    Response.Redirect("AdminDashboard.aspx")
                ElseIf roleLower = "teacher" Then
                    Response.Redirect("TeacherDashboard.aspx")
                Else
                    Response.Redirect("StudentDashboard.aspx")
                End If
            End If
        End If
    End Sub

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        Dim email As String = txtEmail.Text.Trim()
        Dim password As String = txtPassword.Text.Trim()

        If String.IsNullOrEmpty(email) OrElse String.IsNullOrEmpty(password) Then
            lblError.Text = "Please enter both email and password."
            Return
        End If

        Dim query As String = "SELECT user_id, name, role, password_hash FROM Users WHERE email = @Email AND is_active = 1"
        Dim parameters As SqlParameter() = {
            New SqlParameter("@Email", email)
        }

        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            Dim storedHash As String = row("password_hash").ToString()
            Dim actualRole As String = row("role").ToString()

            If password = storedHash Then
                FormsAuthentication.SetAuthCookie(email, False)
                Session("UserId") = row("user_id")
                Session("UserName") = row("name")
                Session("UserRole") = actualRole
                
                ' Navigation logic: Redirect directly to the correct dashboard
                Dim roleLower As String = actualRole.ToLower()
                If roleLower = "admin" Then
                    Response.Redirect("AdminDashboard.aspx")
                ElseIf roleLower = "teacher" Then
                    Response.Redirect("TeacherDashboard.aspx")
                Else
                    Response.Redirect("StudentDashboard.aspx")
                End If
            Else
                lblError.Text = "Invalid password."
            End If
        Else
            lblError.Text = "No active account found with this email."
        End If
    End Sub
End Class
