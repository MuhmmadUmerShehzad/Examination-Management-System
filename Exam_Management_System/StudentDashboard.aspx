<%@ Page Title="Student Dashboard" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="StudentDashboard.aspx.vb" Inherits="StudentDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; font-weight: 700;">Student Dashboard</h1>
        <a href="StudentExams.aspx" class="btn btn-primary" style="display: flex; align-items: center; gap: 0.5rem; padding: 0.625rem 1.25rem;">
            <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/></svg>
            View Available Exams
        </a>
    </div>

    <!-- Invitations Section -->
    <asp:Panel ID="pnlInvitations" runat="server" Visible="false" style="margin-bottom: 2rem;">
        <div style="background: #fffbeb; border-left: 4px solid #f59e0b; padding: 1.5rem; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
            <div style="display: flex; align-items: center; gap: 0.75rem; margin-bottom: 1rem;">
                <svg width="24" height="24" style="color: #f59e0b;" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/></svg>
                <h3 style="font-size: 1.125rem; font-weight: 700; color: #92400e;">New Course Invitations</h3>
            </div>
            <asp:Repeater ID="rptInvitations" runat="server" OnItemCommand="rptInvitations_ItemCommand">
                <ItemTemplate>
                    <div style="display: flex; justify-content: space-between; align-items: center; background: white; padding: 1rem; border-radius: 8px; margin-bottom: 0.5rem; border: 1px solid #fef3c7;">
                        <div>
                            <span style="font-weight: 700; color: var(--primary-color);"><%# Eval("course_code") %></span>: 
                            <span style="font-weight: 500;"><%# Eval("course_name") %></span>
                            <div style="font-size: 0.75rem; color: var(--text-muted);">Teacher: <%# Eval("teacher_name") %></div>
                        </div>
                        <asp:Button ID="btnJoin" runat="server" Text="Join Subject" CommandName="Join" CommandArgument='<%# Eval("enrollment_id") %>' CssClass="btn btn-success" style="font-size: 0.75rem; padding: 0.4rem 1rem;" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>

    <!-- Upcoming Exams Section -->
    <div class="card" style="padding: 2rem; border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1); margin-bottom: 2rem;">
        <h3 style="margin-bottom: 1.5rem; font-size: 1.125rem; font-weight: 600;">Upcoming Exams</h3>
        <table class="table">
            <thead>
                <tr>
                    <th>Course</th>
                    <th>Exam Title</th>
                    <th>Date</th>
                    <th>Duration</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptUpcomingExams" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("course_code") %></td>
                            <td><%# Eval("title") %></td>
                            <td><%# Convert.ToDateTime(Eval("start_time")).ToString("MMM dd, yyyy") %></td>
                            <td><%# Eval("duration_minutes") %> min</td>
                            <td>
                                <%# If(Convert.ToDateTime(Eval("start_time")) <= DateTime.Now, 
                                    "<a href='ExamPortal.aspx?exam_id=" & Eval("exam_id") & "' class='btn btn-success' style='padding: 0.5rem 1.25rem; font-size: 0.8125rem; border-radius: 6px;'>Start Exam</a>", 
                                    "<span class='status-badge status-upcoming' style='font-size: 0.75rem;'>Scheduled</span>") %>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Panel ID="pnlNoUpcoming" runat="server" Visible="false" style="text-align: center; padding: 2rem; color: var(--text-muted);">
            No upcoming exams found.
        </asp:Panel>
    </div>

    <!-- Previous Results Section -->
    <div class="card" style="padding: 2rem; border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
        <h3 style="margin-bottom: 1.5rem; font-size: 1.125rem; font-weight: 600;">Previous Results</h3>
        <table class="table">
            <thead>
                <tr>
                    <th>Exam Name</th>
                    <th>Date</th>
                    <th>Score</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptPreviousResults" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("title") %></td>
                            <td><%# Convert.ToDateTime(Eval("submitted_at")).ToString("MMM dd, yyyy") %></td>
                            <td><%# Eval("total_score") %> / <%# Eval("max_score") %></td>
                            <td>
                                <span class="status-badge status-active">Passed</span>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Panel ID="pnlNoResults" runat="server" Visible="false" style="text-align: center; padding: 2rem; color: var(--text-muted);">
            No previous results found.
        </asp:Panel>
    </div>
</asp:Content>
