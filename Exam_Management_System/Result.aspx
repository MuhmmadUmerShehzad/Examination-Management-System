<%@ Page Title="Exam Result" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="Result.aspx.vb" Inherits="Result" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .result-container { text-align: center; max-width: 500px; margin: 4rem auto; }
        .score-circle {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 8px solid var(--primary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 2rem auto;
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--primary-color);
        }
        .result-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid #f1f5f9;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="result-container card">
        <h1 style="color: var(--success);">Submission Successful!</h1>
        <p style="color: var(--text-muted); margin-top: 0.5rem;">You have completed the examination.</p>
        
        <div class="score-circle">
            <asp:Literal ID="litScore" runat="server"></asp:Literal>%
        </div>

        <div class="result-stats">
            <div>
                <div style="font-size: 0.75rem; color: var(--text-muted); font-weight: 700; text-transform: uppercase;">Marks Obtained</div>
                <div style="font-size: 1.25rem; font-weight: 700;"><asp:Literal ID="litMarks" runat="server"></asp:Literal></div>
            </div>
            <div>
                <div style="font-size: 0.75rem; color: var(--text-muted); font-weight: 700; text-transform: uppercase;">Total Marks</div>
                <div style="font-size: 1.25rem; font-weight: 700;"><asp:Literal ID="litTotal" runat="server"></asp:Literal></div>
            </div>
        </div>

        <div style="margin-top: 3rem;">
            <asp:HyperLink runat="server" NavigateUrl="StudentDashboard.aspx" CssClass="btn btn-primary" style="width:100%; padding: 1rem;">Back to Dashboard</asp:HyperLink>
        </div>
    </div>
</asp:Content>
