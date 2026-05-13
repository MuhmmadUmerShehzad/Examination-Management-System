Imports System
Imports System.Collections.Generic
Imports System.Data.SqlClient
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class Register
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
    End Sub

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)
        Dim name As String = txtName.Text.Trim()
        Dim email As String = txtEmail.Text.Trim()
        Dim password As String = txtPassword.Text.Trim()
        Dim role As String = ddlRole.SelectedValue

        If String.IsNullOrEmpty(name) OrElse String.IsNullOrEmpty(email) OrElse String.IsNullOrEmpty(password) Then
            lblMessage.Text = "All fields are required."
            lblMessage.ForeColor = System.Drawing.Color.Red
            Return
        End If

        Try
            Dim query As String = "INSERT INTO Users (name, email, password_hash, role) VALUES (@Name, @Email, @Password, @Role)"
            Dim parameters As SqlParameter() = {
                New SqlParameter("@Name", name),
                New SqlParameter("@Email", email),
                New SqlParameter("@Password", password),
                New SqlParameter("@Role", role)
            }

            Dim result As Integer = DBHelper.ExecuteNonQuery(query, parameters)

            If result > 0 Then
                lblMessage.Text = "Registration successful! Redirecting to login..."
                lblMessage.ForeColor = System.Drawing.Color.Green
                Response.AddHeader("REFRESH", "2;URL=Login.aspx")
            End If
        Catch ex As SqlException
            If ex.Number = 2627 Then
                lblMessage.Text = "Email already exists."
            Else
                lblMessage.Text = "An error occurred: " & ex.Message
            End If
            lblMessage.ForeColor = System.Drawing.Color.Red
        End Try
    End Sub
End Class
