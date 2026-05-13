<%@ Page Title="Register" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="Register.aspx.vb" Inherits="Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .register-card {
            max-width: 480px;
            margin: 4rem auto;
            padding: 2.5rem;
        }
        .register-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            text-align: center;
        }
        .register-subtitle {
            color: var(--text-muted);
            font-size: 0.875rem;
            margin-bottom: 2rem;
            text-align: center;
        }
        .form-group {
            margin-bottom: 1.25rem;
        }
        .form-group label {
            font-size: 0.75rem;
            font-weight: 600;
            color: var(--text-muted);
            margin-bottom: 0.5rem;
            display: block;
        }
        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            outline: none;
            font-size: 0.875rem;
        }
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 4px rgba(45, 62, 140, 0.1);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="register-card card animate-fade-in">
        <h2 class="register-title">Create Account</h2>
        <p class="register-subtitle">Join the Online Examination System</p>
        
        <asp:Label ID="lblMessage" runat="server" style="display:block; text-align:center; margin-bottom: 1rem; font-size: 0.875rem;"></asp:Label>

        <div class="form-group">
            <label>Full Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email address"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Create a strong password"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>I am a:</label>
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                <asp:ListItem Value="student">Student</asp:ListItem>
                <asp:ListItem Value="teacher">Teacher</asp:ListItem>
            </asp:DropDownList>
        </div>

        <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-primary" style="width: 100%; padding: 0.875rem; margin-top: 1rem;" OnClick="btnRegister_Click" />

        <p style="text-align: center; margin-top: 2rem; color: var(--text-muted); font-size: 0.875rem;">
            Already have an account? <a href="Login.aspx" style="color: var(--primary-color); font-weight: 600; text-decoration: none;">Login here</a>
        </p>
    </div>
</asp:Content>
