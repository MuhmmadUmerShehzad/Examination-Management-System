Imports System

Partial Class _Default
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If User.Identity.IsAuthenticated Then
            Response.Redirect("Dashboard.aspx")
        End If
    End Sub
End Class
