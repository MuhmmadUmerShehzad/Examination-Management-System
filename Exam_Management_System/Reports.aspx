<%@ Page Title="Reports" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="Reports.aspx.vb" Inherits="Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .report-table { width: 100%; border-collapse: collapse; }
        .report-table th, .report-table td { padding: 1rem; text-align: left; border-bottom: 1px solid #f1f5f9; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; font-weight: 700;">Class Performance Report</h1>
        <p style="color: var(--text-muted);">Analyze student scores and submission times for your exams.</p>
    </div>
    
    <div class="card" style="padding: 2rem; border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1); margin-bottom: 2rem;">
        <div style="display: flex; align-items: center; gap: 1rem;">
            <label style="font-weight: 600; font-size: 0.875rem;">Select Examination:</label>
            <asp:DropDownList ID="ddlExams" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlExams_SelectedIndexChanged" CssClass="form-control" style="width: auto; padding: 0.5rem 1rem; border-radius: 8px; border: 1px solid #e5e7eb;"></asp:DropDownList>
        </div>
    </div>

    <div class="card" style="padding: 2rem; border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
        <table class="table">
            <thead>
                <tr>
                    <th>Student Name</th>
                    <th>Email Address</th>
                    <th>Score</th>
                    <th>Submission Date</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptReports" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("name") %></td>
                            <td style="color: var(--text-muted);"><%# Eval("email") %></td>
                            <td style="font-weight: 700; color: var(--primary-color);"><%# Eval("total_score") %></td>
                            <td><%# Eval("submitted_at", "{0:MMM dd, yyyy HH:mm}") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Panel ID="pnlNoData" runat="server" Visible="false" style="padding: 4rem; text-align: center; color: var(--text-muted);">
            <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1" style="margin-bottom: 1rem; opacity: 0.5;"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
            <p>No attempts found for this examination yet.</p>
        </asp:Panel>
    </div>
</asp:Content>
