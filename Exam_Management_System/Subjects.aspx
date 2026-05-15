<%@ Page Title="Subjects" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="Subjects.aspx.vb" Inherits="Subjects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .subject-card {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.5rem;
            margin-bottom: 1rem;
            transition: transform 0.2s;
        }
        .subject-card:hover {
            transform: scale(1.01);
        }
        .invite-form {
            display: flex;
            gap: 0.5rem;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid #f1f5f9;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.875rem; font-weight: 800; color: var(--text-main);">My Subjects</h1>
        <p style="color: var(--text-muted);">Manage your courses and invite students to join.</p>
    </div>

    <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom: 1rem; font-weight: 600;"></asp:Label>

    <div style="display: grid; gap: 1.5rem;">
        <asp:Repeater ID="rptSubjects" runat="server" OnItemCommand="rptSubjects_ItemCommand">
            <ItemTemplate>
                <div class="card subject-card">
                    <div style="flex: 1;">
                        <span style="font-size: 0.75rem; font-weight: 800; color: var(--primary-color); text-transform: uppercase;"><%# Eval("course_code") %></span>
                        <h3 style="margin: 0.25rem 0;"><%# Eval("course_name") %></h3>
                        
                        <div class="invite-form">
                            <asp:TextBox ID="txtStudentEmail" runat="server" CssClass="form-control" style="flex: 1; max-width: 300px;" placeholder="Enter Student Email..."></asp:TextBox>
                            <asp:Button ID="btnInvite" runat="server" Text="Send Invitation" CommandName="Invite" CommandArgument='<%# Eval("course_id") %>' CssClass="btn btn-primary" style="font-size: 0.8125rem;" />
                        </div>
                    </div>
                    
                    <div style="text-align: right; min-width: 150px;">
                        <div style="font-size: 0.75rem; color: var(--text-muted); margin-bottom: 0.5rem;">Enrollment Stats</div>
                        <div style="font-weight: 700; font-size: 1.125rem;"><%# Eval("student_count") %> Students</div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <asp:Panel ID="pnlNoSubjects" runat="server" Visible="false" style="text-align: center; padding: 5rem; color: var(--text-muted);">
        <p>You haven't created any subjects yet. Go to Manage Exams to get started.</p>
    </asp:Panel>
</asp:Content>
