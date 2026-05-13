Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class Reports
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse (Session("UserRole").ToString() <> "teacher" AndAlso Session("UserRole").ToString() <> "admin") Then
            Response.Redirect("Dashboard.aspx")
        End If

        If Not IsPostBack Then
            LoadExams()
        End If
    End Sub

    Private Sub LoadExams()
        Dim query As String = "SELECT exam_id, title FROM Exams"
        Dim role As String = If(Session("UserRole") IsNot Nothing, Session("UserRole").ToString(), "")
        If role = "teacher" Then
            query &= " WHERE created_by = @TeacherId"
        End If
        
        Dim parameters As SqlParameter() = {New SqlParameter("@TeacherId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, If(role = "teacher", parameters, Nothing))
        
        ddlExams.DataSource = dt
        ddlExams.DataTextField = "title"
        ddlExams.DataValueField = "exam_id"
        ddlExams.DataBind()
        ddlExams.Items.Insert(0, New ListItem("-- Select Exam --", "0"))
    End Sub

    Protected Sub ddlExams_SelectedIndexChanged(sender As Object, e As EventArgs)
        Dim examId As Integer = Convert.ToInt32(ddlExams.SelectedValue)
        If examId > 0 Then
            LoadReports(examId)
        Else
            rptReports.DataSource = Nothing
            rptReports.DataBind()
        End If
    End Sub

    Private Sub LoadReports(examId As Integer)
        Dim query As String = "SELECT u.name, u.email, a.total_score, a.submitted_at FROM ExamAttempts a " &
                             "JOIN Users u ON a.student_id = u.user_id " &
                             "WHERE a.exam_id = @ExamId AND a.status = 'submitted' " &
                             "ORDER BY a.total_score DESC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@ExamId", examId)}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptReports.DataSource = dt
            rptReports.DataBind()
            pnlNoData.Visible = False
        Else
            rptReports.DataSource = Nothing
            rptReports.DataBind()
            pnlNoData.Visible = True
        End If
    End Sub
End Class
