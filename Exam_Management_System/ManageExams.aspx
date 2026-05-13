<%@ Page Title="Manage Exams" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="ManageExams.aspx.vb" Inherits="ManageExams" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .exam-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }
        .exam-table th, .exam-table td {
            text-align: left;
            padding: 1rem;
            border-bottom: 1px solid #e2e8f0;
        }
        .exam-table th {
            background: #f8fafc;
            font-weight: 600;
            color: var(--text-muted);
        }
        .status-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        .status-active { background: #dcfce7; color: #166534; }
        .status-upcoming { background: #fef9c3; color: #854d0e; }
        .status-expired { background: #fee2e2; color: #991b1b; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="display:flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
        <h1>Manage Exams</h1>
        <asp:HyperLink runat="server" NavigateUrl="CreateExam.aspx" CssClass="btn btn-primary">+ Create New Exam</asp:HyperLink>
    </div>

    <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom: 1rem;"></asp:Label>

    <div class="card" style="padding: 0; overflow: hidden;">
        <table class="exam-table">
            <thead>
                <tr>
                    <th>Exam Title</th>
                    <th>Course</th>
                    <th>Duration</th>
                    <th>Start Time</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptExams" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight: 600;"><%# Eval("title") %></td>
                            <td><%# Eval("course_name") %></td>
                            <td><%# Eval("duration_minutes") %> min</td>
                            <td><%# Eval("start_time", "{0:MMM dd, yyyy HH:mm}") %></td>
                            <td>
                                <%# GetStatusBadge(Eval("start_time"), Eval("end_time")) %>
                            </td>
                            <td>
                                <div style="display:flex; gap: 0.5rem;">
                                    <asp:HyperLink runat="server" NavigateUrl='<%# "ManageQuestions.aspx?exam_id=" & Eval("exam_id") %>' CssClass="btn" style="background: #e0e7ff; color: #4338ca; font-size: 0.75rem;">Questions</asp:HyperLink>
                                    <asp:LinkButton runat="server" CommandName="Delete" CommandArgument='<%# Eval("exam_id") %>' OnClientClick="return confirm('Delete this exam?')" CssClass="btn" style="background: #fee2e2; color: #ef4444; font-size: 0.75rem;">Delete</asp:LinkButton>
                                </div>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</asp:Content>
