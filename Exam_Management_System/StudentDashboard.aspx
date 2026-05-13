<%@ Page Title="Student Dashboard" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="StudentDashboard.aspx.vb" Inherits="StudentDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; font-weight: 700;">Student Dashboard</h1>
    </div>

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
                                <a href='<%# "ExamPortal.aspx?exam_id=" & Eval("exam_id") %>' class="btn btn-success" style="padding: 0.5rem 1.25rem; font-size: 0.8125rem; border-radius: 6px;">
                                    Start Exam
                                </a>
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
