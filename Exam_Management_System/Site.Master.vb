Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.Security

Partial Class SiteMaster
    Inherits MasterPage

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
    End Sub

    Protected Sub lnkLogout_Click(sender As Object, e As EventArgs)
        FormsAuthentication.SignOut()
        Session.Abandon()
        Response.Redirect("Login.aspx")
    End Sub
End Class
