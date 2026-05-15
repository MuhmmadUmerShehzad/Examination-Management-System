<%@ Page Title="Teacher Dashboard" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="TeacherDashboard.aspx.vb" Inherits="TeacherDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; font-weight: 700;">Teacher Dashboard</h1>
        <div style="display: flex; gap: 1rem;">
            <a href="QuestionBank.aspx" class="btn" style="background: white; border: 1px solid #e5e7eb; display: flex; align-items: center; gap: 0.5rem; padding: 0.625rem 1.25rem; color: var(--text-main);">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M4 6h16M4 12h16M4 18h7"/></svg>
                Question Bank
            </a>
            <a href="CreateExam.aspx" class="btn btn-primary" style="display: flex; align-items: center; gap: 0.5rem; padding: 0.625rem 1.25rem;">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 4v16m8-8H4"/></svg>
                Create New Exam
            </a>
        </div>
    </div>

    <div class="card" style="padding: 2rem; border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
        <h3 style="margin-bottom: 1.5rem; font-size: 1.125rem; font-weight: 600;">Exams Management</h3>
        
        <table class="table">
            <thead>
                <tr>
                    <th>Exam Title</th>
                    <th>Course</th>
                    <th>Status</th>
                    <th>Students Attempted</th>
                    <th>Average Score</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptExams" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("title") %></td>
                            <td><%# Eval("course_name") %></td>
                            <td>
                                <span class='status-badge <%# GetStatusClass(Eval("start_time"), Eval("end_time")) %>'>
                                    <%# GetStatusText(Eval("start_time"), Eval("end_time")) %>
                                </span>
                            </td>
                            <td><%# Eval("attempt_count") %></td>
                            <td><%# If(IsDBNull(Eval("avg_score")), "-", Convert.ToDecimal(Eval("avg_score")).ToString("0.0")) %></td>
                            <td>
                                <a href='<%# "EditExam.aspx?exam_id=" & Eval("exam_id") %>' class="action-link">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                                    Edit
                                </a>
                                <a href='<%# "Reports.aspx?exam_id=" & Eval("exam_id") %>' class="action-link secondary">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.91 15.51a1 1 0 0 0-1.24.08A11 11 0 0 1 12 18a11 11 0 0 1-6.67-2.41 1 1 0 0 0-1.24-.08 11.08 11.08 0 0 0-2.53 3.37 1 1 0 0 0 1.64 1.1A9 9 0 0 0 12 20a9 9 0 0 0 8.8-6.13 1 1 0 0 0-0.89-1.36z"></path><path d="M12 5a9 9 0 0 0-9 9 1 1 0 0 0 2 0 7 7 0 1 1 14 0 1 1 0 0 0 2 0 9 9 0 0 0-9-9z"></path></svg>
                                    View Results
                                </a>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Panel ID="pnlNoExams" runat="server" Visible="false" style="text-align: center; padding: 3rem; color: var(--text-muted);">
            No exams created yet. Click "Create New Exam" to get started.
        </asp:Panel>
    </div>
</asp:Content>
