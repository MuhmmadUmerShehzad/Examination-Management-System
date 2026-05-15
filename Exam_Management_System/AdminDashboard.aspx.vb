Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports ExamManagementSystem

' This page allows administrators to manage all user accounts in the system
' Admins can create new users, edit existing ones, or delete accounts
Partial Class AdminDashboard
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Security: Only allow administrators to access this page
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse Session("UserRole").ToString().ToLower() <> "admin" Then
            Response.Redirect("Dashboard.aspx")
        End If

        If Not IsPostBack Then
            LoadStats()
            LoadUsers()
        End If
    End Sub

    ' Fetches counts for the dashboard stats section
    Private Sub LoadStats()
        Try
            Dim total As Integer = Convert.ToInt32(DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Users"))
            Dim teachers As Integer = Convert.ToInt32(DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Users WHERE role = 'teacher'"))
            Dim students As Integer = Convert.ToInt32(DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Users WHERE role = 'student'"))

            litTotalUsers.Text = total.ToString()
            litTeachers.Text = teachers.ToString()
            litStudents.Text = students.ToString()
        Catch ex As Exception
            ' Log or handle error
        End Try
    End Sub

    ' Loads the list of users into the repeater
    Private Sub LoadUsers()
        Try
            Dim query As String = "SELECT user_id, name, email, role FROM Users WHERE role<> 'admin' "
            Dim parameters As New List(Of SqlParameter)()

            ' Handle search
            If Not String.IsNullOrEmpty(txtSearch.Text.Trim()) Then
                query &= " AND (name LIKE @Search OR email LIKE @Search) "
                parameters.Add(New SqlParameter("@Search", "%" & txtSearch.Text.Trim() & "%"))
            End If

            query &= " ORDER BY role, name"

            Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters.ToArray())
            
            If dt.Rows.Count > 0 Then
                rptUsers.DataSource = dt
                rptUsers.DataBind()
                rptUsers.Visible = True
                pnlNoUsers.Visible = False
            Else
                rptUsers.Visible = False
                pnlNoUsers.Visible = True
            End If
        Catch ex As Exception
            lblMsg.Text = "Error loading users: " & ex.Message
            lblMsg.ForeColor = Drawing.Color.Red
        End Try
    End Sub

    ' Handles search button or text change
    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        LoadUsers()
    End Sub

    ' Handles both adding and updating users
    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        Dim name As String = txtName.Text.Trim()
        Dim email As String = txtEmail.Text.Trim()
        Dim role As String = ddlRole.SelectedValue
        Dim password As String = txtPassword.Text.Trim()
        Dim userId As Integer = Convert.ToInt32(hfSelectedUserId.Value)

        ' Simple validation
        If name = "" OrElse email = "" Then
            lblMsg.Text = "Name and Email are required."
            lblMsg.ForeColor = Drawing.Color.Red
            Return
        End If

        Try
            If userId = 0 Then
                ' INSERT NEW USER
                If password = "" Then
                    lblMsg.Text = "Password is required for new users."
                    lblMsg.ForeColor = Drawing.Color.Red
                    Return
                End If

                Dim query As String = "INSERT INTO Users (name, email, role, password_hash) VALUES (@Name, @Email, @Role, @Pass)"
                Dim parameters As SqlParameter() = {
                    New SqlParameter("@Name", name),
                    New SqlParameter("@Email", email),
                    New SqlParameter("@Role", role),
                    New SqlParameter("@Pass", password)
                }
                DBHelper.ExecuteNonQuery(query, parameters)
                lblMsg.Text = "User created successfully!"
            Else
                ' UPDATE EXISTING USER
                Dim query As String = "UPDATE Users SET name = @Name, email = @Email, role = @Role "
                Dim parameters As New List(Of SqlParameter)()
                parameters.Add(New SqlParameter("@Name", name))
                parameters.Add(New SqlParameter("@Email", email))
                parameters.Add(New SqlParameter("@Role", role))
                parameters.Add(New SqlParameter("@UserId", userId))

                ' Only update password if provided
                If password <> "" Then
                    query &= ", password_hash = @Pass "
                    parameters.Add(New SqlParameter("@Pass", password))
                End If

                query &= " WHERE user_id = @UserId"
                DBHelper.ExecuteNonQuery(query, parameters.ToArray())
                lblMsg.Text = "User updated successfully!"
            End If

            lblMsg.ForeColor = Drawing.Color.Green
            ResetForm()
            LoadUsers()
            LoadStats()

        Catch ex As Exception
            lblMsg.Text = "Error saving user: " & ex.Message
            lblMsg.ForeColor = Drawing.Color.Red
        End Try
    End Sub

    ' Handles Edit and Delete actions from the table
    Protected Sub rptUsers_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles rptUsers.ItemCommand
        Dim userId As Integer = Convert.ToInt32(e.CommandArgument)

        If e.CommandName = "EditUser" Then
            ' LOAD USER INTO FORM
            Try
                Dim query As String = "SELECT * FROM Users WHERE user_id = @UserId"
                Dim dt As DataTable = DBHelper.ExecuteQuery(query, {New SqlParameter("@UserId", userId)})
                
                If dt.Rows.Count > 0 Then
                    Dim row As DataRow = dt.Rows(0)
                    hfSelectedUserId.Value = userId.ToString()
                    txtName.Text = row("name").ToString()
                    txtEmail.Text = row("email").ToString()
                    ddlRole.SelectedValue = row("role").ToString().ToLower()
                    txtPassword.Text = "" ' Keep blank for security
                    
                    litFormTitle.Text = "Edit User: " & row("name").ToString()
                    btnSave.Text = "Update User"
                    btnCancel.Visible = True
                    lblMsg.Text = ""
                End If
            Catch ex As Exception
                lblMsg.Text = "Error loading user data."
            End Try

        ElseIf e.CommandName = "DeleteUser" Then
            ' DELETE USER
            Try
                ' Check if user is not deleting themselves
                If userId = Convert.ToInt32(Session("UserId")) Then
                    lblMsg.Text = "You cannot delete your own account!"
                    lblMsg.ForeColor = Drawing.Color.Red
                    Return
                End If

                Dim query As String = "DELETE FROM Users WHERE user_id = @UserId"
                DBHelper.ExecuteNonQuery(query, {New SqlParameter("@UserId", userId)})
                lblMsg.Text = "User deleted successfully."
                lblMsg.ForeColor = Drawing.Color.Green
                LoadUsers()
                LoadStats()
            Catch ex As Exception
                lblMsg.Text = "Error deleting user: " & ex.Message
                lblMsg.ForeColor = Drawing.Color.Red
            End Try
        End If
    End Sub

    ' Resets the management form to its default state
    Protected Sub btnCancel_Click(sender As Object, e As EventArgs)
        ResetForm()
    End Sub

    Private Sub ResetForm()
        hfSelectedUserId.Value = "0"
        txtName.Text = ""
        txtEmail.Text = ""
        txtPassword.Text = ""
        ddlRole.SelectedIndex = 0
        litFormTitle.Text = "Add New User"
        btnSave.Text = "Save User"
        btnCancel.Visible = False
        lblMsg.Text = ""
    End Sub

End Class
