<%@ Page Title="My Results" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="StudentResults.aspx.vb" Inherits="StudentResults" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; font-weight: 700;">My Examination Results</h1>
        <p style="color: var(--text-muted);">View your performance history across all courses.</p>
    </div>

    <div class="card" style="padding: 2rem; border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
        <table class="table">
            <thead>
                <tr>
                    <th>Exam Title</th>
                    <th>Course</th>
                    <th>Date Attempted</th>
                    <th>Score</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptResults" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("title") %></td>
                            <td><%# Eval("course_name") %></td>
                            <td><%# Convert.ToDateTime(Eval("submitted_at")).ToString("MMM dd, yyyy") %></td>
                            <td style="font-weight: 600; color: var(--primary-color);">
                                <%# Eval("total_score") %> / <%# Eval("max_score") %>
                            </td>
                            <td>
                                <span class="status-badge status-active">Completed</span>
                            </td>
                            <td>
                                <a href='<%# "ResultDetail.aspx?attempt_id=" & Eval("attempt_id") %>' class="action-link secondary">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                                    View Details
                                </a>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        
        <asp:Panel ID="pnlNoResults" runat="server" Visible="false" style="text-align: center; padding: 4rem; color: var(--text-muted);">
            <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1" style="margin-bottom: 1rem; opacity: 0.5;"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline></svg>
            <p>You haven't attempted any exams yet.</p>
        </asp:Panel>
    </div>
</asp:Content>
