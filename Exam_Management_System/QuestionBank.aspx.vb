Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports ExamManagementSystem

' This page allows teachers to view all questions across different exams
' It provides searching and filtering functionality to easily find questions
Partial Class QuestionBank
    Inherits System.Web.UI.Page

    ' This runs when the page loads
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Check if user is logged in
        If Not User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        ' Only load data on first load, not on button clicks (postbacks)
        If Not IsPostBack Then
            LoadExams()
            LoadQuestions()
        End If
    End Sub

    ' Fill the dropdown with all available exams
    Private Sub LoadExams()
        Try
            Dim query As String = "SELECT exam_id, title FROM Exams ORDER BY title"
            Dim dt As DataTable = DBHelper.ExecuteQuery(query)
            
            ddlExams.DataSource = dt
            ddlExams.DataTextField = "title"
            ddlExams.DataValueField = "exam_id"
            ddlExams.DataBind()
            
            ' Add a default "All Exams" option at the top
            ddlExams.Items.Insert(0, New System.Web.UI.WebControls.ListItem("All Exams", "0"))
        Catch ex As Exception
            ' Handle errors quietly or log them
        End Try
    End Sub

    ' Main method to load questions based on search and filters
    Private Sub LoadQuestions()
        Try
            Dim query As String = "SELECT Q.*, E.title as exam_title " &
                                 "FROM Questions Q " &
                                 "JOIN Exams E ON Q.exam_id = E.exam_id " &
                                 "WHERE 1=1 "
            
            Dim parameters As New List(Of SqlParameter)()

            ' Filter by exam if selected
            If ddlExams.SelectedValue <> "0" Then
                query &= " AND Q.exam_id = @ExamId"
                parameters.Add(New SqlParameter("@ExamId", ddlExams.SelectedValue))
            End If

            ' Filter by search text if entered
            If Not String.IsNullOrEmpty(txtSearch.Text.Trim()) Then
                query &= " AND (Q.question_text LIKE @Search OR Q.option_a LIKE @Search OR Q.option_b LIKE @Search)"
                parameters.Add(New SqlParameter("@Search", "%" & txtSearch.Text.Trim() & "%"))
            End If

            query &= " ORDER BY E.title, Q.question_id"

            ' Execute the query using our helper
            Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters.ToArray())
            
            ' Show/Hide no results panel
            If dt.Rows.Count > 0 Then
                rptQuestions.DataSource = dt
                rptQuestions.DataBind()
                rptQuestions.Visible = True
                pnlNoResults.Visible = False
            Else
                rptQuestions.Visible = False
                pnlNoResults.Visible = True
            End If
            
        Catch ex As Exception
            ' In a real app, we might show an error message
        End Try
    End Sub

    ' Event when the search button is clicked or search text changes
    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        LoadQuestions()
    End Sub

    ' Event when the exam dropdown selection changes
    Protected Sub ddlExams_SelectedIndexChanged(sender As Object, e As EventArgs)
        LoadQuestions()
    End Sub

End Class
