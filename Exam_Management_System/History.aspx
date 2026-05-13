<%@ Page Title="My History" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="History.aspx.vb" Inherits="History" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .history-table { width: 100%; border-collapse: collapse; margin-top: 1.5rem; }
        .history-table th, .history-table td { padding: 1rem; text-align: left; border-bottom: 1px solid #f1f5f9; }
        .history-table th { color: var(--text-muted); font-weight: 600; font-size: 0.875rem; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <h1>My Exam History</h1>
    <p style="color: var(--text-muted);">View all your previous attempts and scores.</p>

    <div class="card" style="padding: 0; overflow: hidden; margin-top: 2rem;">
        <table class="history-table">
            <thead>
                <tr>
                    <th>Exam Title</th>
                    <th>Course</th>
                    <th>Date Taken</th>
                    <th>Score</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptHistory" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("title") %></td>
                            <td><%# Eval("course_name") %></td>
                            <td><%# Eval("submitted_at", "{0:MMM dd, yyyy HH:mm}") %></td>
                            <td><%# Eval("total_score") %></td>
                            <td>
                                <span class="status-badge" style="background: #dcfce7; color: #166534;">Completed</span>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Panel ID="pnlNoHistory" runat="server" Visible="false" style="padding: 2rem; text-align: center; color: var(--text-muted);">
            You haven't taken any exams yet.
        </asp:Panel>
    </div>
</asp:Content>
