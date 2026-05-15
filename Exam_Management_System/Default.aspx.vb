Imports System

Partial Class _Default
    Inherits System.Web.UI.Page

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
            Else
                Response.Redirect("Login.aspx")
            End If
        End If
    End Sub
End Class
