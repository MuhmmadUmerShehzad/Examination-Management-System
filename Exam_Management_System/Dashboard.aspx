<%@ Page Title="Dashboard" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="Dashboard.aspx.vb" Inherits="Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .welcome-section {
            margin-bottom: 3rem;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }
        .stat-card {
            padding: 1.5rem;
            border-left: 4px solid var(--primary-color);
        }
        .stat-value {
            font-size: 2rem;
            font-weight: 800;
            color: var(--primary-color);
        }
        .stat-label {
            color: var(--text-muted);
            font-weight: 500;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="welcome-section">
        <h1>Welcome, <asp:Literal ID="litUserName" runat="server"></asp:Literal>!</h1>
        <p class="text-muted">You are logged in as a <strong><asp:Literal ID="litRole" runat="server"></asp:Literal></strong>.</p>
    </div>

    <div class="stats-grid">
        <div class="card stat-card">
            <div class="stat-label">Active Courses</div>
            <div class="stat-value">0</div>
        </div>
        <div class="card stat-card">
            <div class="stat-label">Upcoming Exams</div>
            <div class="stat-value">0</div>
        </div>
        <div class="card stat-card">
            <div class="stat-label">Completed Exams</div>
            <div class="stat-value">0</div>
        </div>
    </div>

    <div class="card">
        <h3><% If Session("UserRole") IsNot Nothing AndAlso Session("UserRole").ToString() = "student" Then %>Available Exams<% Else %>Recent Activity<% End If %></h3>
        
        <asp:Repeater ID="rptStudentExams" runat="server" Visible="false">
            <HeaderTemplate>
                <table style="width:100%; border-collapse: collapse; margin-top: 1rem;">
                    <tr style="text-align:left; color: var(--text-muted); font-size: 0.875rem;">
                        <th style="padding: 1rem;">Exam</th>
                        <th style="padding: 1rem;">Course</th>
                        <th style="padding: 1rem;">Duration</th>
                        <th style="padding: 1rem;">Action</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr style="border-top: 1px solid #f1f5f9;">
                    <td style="padding: 1rem; font-weight: 600;"><%# Eval("title") %></td>
                    <td style="padding: 1rem;"><%# Eval("course_name") %></td>
                    <td style="padding: 1rem;"><%# Eval("duration_minutes") %> min</td>
                    <td style="padding: 1rem;">
                        <asp:HyperLink runat="server" NavigateUrl='<%# "ExamPortal.aspx?exam_id=" & Eval("exam_id") %>' CssClass="btn btn-primary" style="font-size: 0.75rem;">Start Exam</asp:HyperLink>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoActivity" runat="server">
            <p style="color: var(--text-muted); margin-top: 1rem;">No active exams available at this moment.</p>
        </asp:Panel>
    </div>
</asp:Content>
