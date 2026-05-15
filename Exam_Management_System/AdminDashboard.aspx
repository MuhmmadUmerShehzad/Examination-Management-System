<%@ Page Title="Admin Dashboard" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="AdminDashboard.aspx.vb" Inherits="AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .admin-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .user-type-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 6px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
        }
        .badge-admin { background: #fee2e2; color: #991b1b; }
        .badge-teacher { background: #e0e7ff; color: #4338ca; }
        .badge-student { background: #dcfce7; color: #166534; }
        
        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            margin-bottom: 1rem;
            font-size: 0.875rem;
        }
        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            font-size: 0.875rem;
            color: var(--text-main);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="margin-bottom: 2.5rem;">
        <h1 style="font-size: 1.875rem; font-weight: 800; color: var(--text-main);">Admin Dashboard</h1>
        <p style="color: var(--text-muted);">Manage all users and system accounts.</p>
    </div>

    <div class="admin-stats">
        <div class="card" style="padding: 1.5rem; border-left: 4px solid var(--primary-color);">
            <div style="color: var(--text-muted); font-size: 0.875rem; font-weight: 600;">Total Users</div>
            <div style="font-size: 1.75rem; font-weight: 800;"><asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal></div>
        </div>
        <div class="card" style="padding: 1.5rem; border-left: 4px solid #4338ca;">
            <div style="color: var(--text-muted); font-size: 0.875rem; font-weight: 600;">Teachers</div>
            <div style="font-size: 1.75rem; font-weight: 800;"><asp:Literal ID="litTeachers" runat="server">0</asp:Literal></div>
        </div>
        <div class="card" style="padding: 1.5rem; border-left: 4px solid #166534;">
            <div style="color: var(--text-muted); font-size: 0.875rem; font-weight: 600;">Students</div>
            <div style="font-size: 1.75rem; font-weight: 800;"><asp:Literal ID="litStudents" runat="server">0</asp:Literal></div>
        </div>
    </div>

    <div style="display: grid; grid-template-columns: 1fr 350px; gap: 2rem;">
        <!-- Users Table -->
        <div class="card" style="padding: 0; overflow: hidden;">
            <div style="padding: 1.5rem; border-bottom: 1px solid #f1f5f9; display: flex; justify-content: space-between; align-items: center;">
                <h3 style="font-size: 1.125rem; font-weight: 700;">User Accounts</h3>
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by name or email..." CssClass="form-control" style="width: 250px; margin-bottom: 0;" AutoPostBack="true" OnTextChanged="btnSearch_Click"></asp:TextBox>
            </div>
            
            <table class="table">
                <thead>
                    <tr>
                        <th>User Name</th>
                        <th>Email Address</th>
                        <th>Role</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptUsers" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="font-weight: 600;"><%# Eval("name") %></td>
                                <td style="color: var(--text-muted);"><%# Eval("email") %></td>
                                <td>
                                    <span class='user-type-badge badge-<%# Eval("role").ToString().ToLower() %>'>
                                        <%# Eval("role") %>
                                    </span>
                                </td>
                                <td>
                                    <div style="display: flex; gap: 0.75rem;">
                                        <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditUser" CommandArgument='<%# Eval("user_id") %>' CssClass="action-link" style="color: var(--primary-color);">Edit</asp:LinkButton>
                                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("user_id") %>' OnClientClick="return confirm('Are you sure you want to delete this user?')" CssClass="action-link" style="color: var(--error);">Delete</asp:LinkButton>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
            
            <asp:Panel ID="pnlNoUsers" runat="server" Visible="false" style="text-align: center; padding: 3rem; color: var(--text-muted);">
                No users found.
            </asp:Panel>
        </div>

        <!-- Management Form -->
        <div class="card" style="height: fit-content; position: sticky; top: 100px;">
            <h3 style="margin-bottom: 1.5rem; font-size: 1.125rem; font-weight: 700;"><asp:Literal ID="litFormTitle" runat="server">Add New User</asp:Literal></h3>
            <asp:HiddenField ID="hfSelectedUserId" runat="server" Value="0" />
            
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. John Doe"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="email@example.com"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label class="form-label">Role</label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                    <asp:ListItem Value="student">Student</asp:ListItem>
                    <asp:ListItem Value="teacher">Teacher</asp:ListItem>
                    <asp:ListItem Value="admin">Administrator</asp:ListItem>
                </asp:DropDownList>
            </div>
            
            <div class="form-group">
                <label class="form-label">Password <span style="font-weight: 400; font-size: 0.75rem; color: var(--text-muted);">(Leave empty to keep current)</span></label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="********"></asp:TextBox>
            </div>

            <div style="margin-top: 1rem; display: flex; gap: 0.5rem;">
                <asp:Button ID="btnSave" runat="server" Text="Save User" CssClass="btn btn-primary" style="flex: 1;" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn" style="background: #f3f4f6; color: var(--text-muted);" OnClick="btnCancel_Click" Visible="false" />
            </div>
            
            <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top: 1rem; font-size: 0.875rem; font-weight: 600;"></asp:Label>
        </div>
    </div>
</asp:Content>
