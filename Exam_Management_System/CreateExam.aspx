<%@ Page Title="Create Exam" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="CreateExam.aspx.vb" Inherits="CreateExam" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .form-container { max-width: 600px; margin: 2rem auto; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-bottom: 1rem; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="form-container card">
        <h2 style="margin-bottom: 2rem;">Create New Exam</h2>
        
        <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom: 1rem;"></asp:Label>

        <div class="form-group" style="margin-bottom: 1rem;">
            <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Exam Title</label>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Midterm Examination"></asp:TextBox>
        </div>

        <div class="form-group" style="margin-bottom: 1rem;">
            <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Course</label>
            <asp:DropDownList ID="ddlCourses" runat="server" CssClass="form-control"></asp:DropDownList>
        </div>

        <div class="form-group" style="margin-bottom: 1rem;">
            <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Description</label>
            <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter exam instructions..."></asp:TextBox>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Duration (Minutes)</label>
                <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" TextMode="Number" placeholder="60"></asp:TextBox>
            </div>
            <div class="form-group">
                <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Start Time</label>
                <asp:TextBox ID="txtStartTime" runat="server" CssClass="form-control" TextMode="DateTimeLocal"></asp:TextBox>
            </div>
        </div>

        <div class="form-group" style="margin-bottom: 2rem;">
            <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">End Time</label>
            <asp:TextBox ID="txtEndTime" runat="server" CssClass="form-control" TextMode="DateTimeLocal"></asp:TextBox>
        </div>

        <div style="display:flex; gap: 1rem;">
            <asp:Button ID="btnSave" runat="server" Text="Create Exam" CssClass="btn btn-primary" OnClick="btnSave_Click" style="flex: 1; padding: 0.875rem;" />
            <asp:HyperLink runat="server" NavigateUrl="ManageExams.aspx" CssClass="btn" style="background: #f1f5f9; padding: 0.875rem;">Cancel</asp:HyperLink>
        </div>
    </div>
</asp:Content>
