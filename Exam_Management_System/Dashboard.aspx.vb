Imports System

Partial Class Dashboard
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Context.User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") IsNot Nothing Then
            Dim role As String = Session("UserRole").ToString().ToLower()
            If role = "student" Then
                Response.Redirect("StudentDashboard.aspx")
            ElseIf role = "admin" Then
                Response.Redirect("AdminDashboard.aspx")
            Else
                Response.Redirect("TeacherDashboard.aspx")
            End If
        Else
            Response.Redirect("Login.aspx")
        End If
    End Sub
End Class
