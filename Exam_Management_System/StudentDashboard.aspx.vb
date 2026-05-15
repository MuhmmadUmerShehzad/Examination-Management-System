Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports ExamManagementSystem

Partial Class StudentDashboard
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Context.User.Identity.IsAuthenticated Then
            Response.Redirect("Login.aspx")
        End If

        If Session("UserRole") Is Nothing OrElse Session("UserRole").ToString().ToLower() <> "student" Then
            Response.Redirect("TeacherDashboard.aspx") ' Or fallback
        End If

        If Not IsPostBack Then
            LoadInvitations()
            LoadUpcomingExams()
            LoadPreviousResults()
        End If
    End Sub

    ' Loads pending course invitations for the student
    Private Sub LoadInvitations()
        Try
            Dim query As String = "SELECT ce.enrollment_id, c.course_name, c.course_code, u.name as teacher_name " &
                                 "FROM CourseEnrollments ce " &
                                 "JOIN Courses c ON ce.course_id = c.course_id " &
                                 "JOIN Users u ON c.teacher_id = u.user_id " &
                                 "WHERE ce.student_id = @StudentId AND ce.status = 'invited'"
            
            Dim dt As DataTable = DBHelper.ExecuteQuery(query, {New SqlParameter("@StudentId", Session("UserId"))})
            
            If dt.Rows.Count > 0 Then
                rptInvitations.DataSource = dt
                rptInvitations.DataBind()
                pnlInvitations.Visible = True
            Else
                pnlInvitations.Visible = False
            End If
        Catch ex As Exception
            ' Silently fail or log
        End Try
    End Sub

    ' Handles the Join Subject action
    Protected Sub rptInvitations_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        If e.CommandName = "Join" Then
            Dim enrollmentId As Integer = Convert.ToInt32(e.CommandArgument)
            Try
                Dim query As String = "UPDATE CourseEnrollments SET status = 'joined' WHERE enrollment_id = @Id"
                DBHelper.ExecuteNonQuery(query, {New SqlParameter("@Id", enrollmentId)})
                
                ' Refresh dashboard
                LoadInvitations()
                LoadUpcomingExams()
                
                ' Show success message (simple)
                Response.Write("<script>alert('Successfully joined the subject!');</script>")
            Catch ex As Exception
                Response.Write("<script>alert('Error joining subject: " & ex.Message.Replace("'", "") & "');</script>")
            End Try
        End If
    End Sub

    Private Sub LoadUpcomingExams()
        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        ' Updated query to only show exams from courses the student has JOINED
        Dim query As String = "SELECT e.exam_id, e.title, e.start_time, e.duration_minutes, c.course_code " &
                             "FROM Exams e " &
                             "JOIN Courses c ON e.course_id = c.course_id " &
                             "JOIN CourseEnrollments ce ON c.course_id = ce.course_id " &
                             "WHERE ce.student_id = @UserId AND ce.status = 'joined' AND e.end_time > GETDATE() " &
                             "AND e.exam_id NOT IN (SELECT exam_id FROM ExamAttempts WHERE student_id = @UserId AND status = 'submitted') " &
                             "ORDER BY e.start_time ASC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@UserId", userId)}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptUpcomingExams.DataSource = dt
            rptUpcomingExams.DataBind()
            pnlNoUpcoming.Visible = False
        Else
            pnlNoUpcoming.Visible = True
        End If
    End Sub

    Private Sub LoadPreviousResults()
        ' Fetch completed exam attempts for the student
        Dim query As String = "SELECT e.title, a.submitted_at, a.total_score, " &
                             "(SELECT COUNT(*) * 10 FROM Questions q WHERE q.exam_id = e.exam_id) as max_score " &
                             "FROM ExamAttempts a " &
                             "JOIN Exams e ON a.exam_id = e.exam_id " &
                             "WHERE a.student_id = @UserId AND a.status = 'submitted' " &
                             "ORDER BY a.submitted_at DESC"
        
        Dim parameters As SqlParameter() = {New SqlParameter("@UserId", Session("UserId"))}
        Dim dt As DataTable = DBHelper.ExecuteQuery(query, parameters)

        If dt.Rows.Count > 0 Then
            rptPreviousResults.DataSource = dt
            rptPreviousResults.DataBind()
            pnlNoResults.Visible = False
        Else
            pnlNoResults.Visible = True
        End If
    End Sub
End Class
