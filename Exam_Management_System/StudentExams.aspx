<%@ Page Title="My Exams" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="StudentExams.aspx.vb" Inherits="StudentExams" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .exam-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
            margin-top: 1rem;
        }
        .exam-card {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 100%;
            transition: transform 0.2s;
            border-left: 4px solid var(--primary-color);
        }
        .exam-card:hover {
            transform: translateY(-5px);
        }
        .exam-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin: 1.5rem 0;
            padding: 1rem;
            background: #f8fafc;
            border-radius: 8px;
            font-size: 0.875rem;
        }
        .info-label {
            color: var(--text-muted);
            font-size: 0.75rem;
            text-transform: uppercase;
            font-weight: 700;
            display: block;
            margin-bottom: 0.25rem;
        }
        .info-value {
            font-weight: 600;
            color: var(--text-main);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.875rem; font-weight: 800; color: var(--text-main);">Available Exams</h1>
        <p style="color: var(--text-muted);">List of exams you haven't attempted yet.</p>
    </div>

    <asp:Repeater ID="rptExams" runat="server">
        <HeaderTemplate>
            <div class="exam-grid">
        </HeaderTemplate>
        <ItemTemplate>
            <div class="card exam-card">
                <div>
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 1rem;">
                        <span style="background: #eef2ff; color: var(--primary-color); padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.75rem; font-weight: 700;">
                            <%# Eval("course_code") %>
                        </span>
                        <span style='<%# "font-weight: 700; font-size: 0.75rem; color: " & If(Convert.ToDateTime(Eval("start_time")) <= DateTime.Now, "var(--success);", "#f59e0b;") %>'>
                            <span style='<%# "display: inline-block; width: 8px; height: 8px; border-radius: 50%; margin-right: 4px; background: " & If(Convert.ToDateTime(Eval("start_time")) <= DateTime.Now, "var(--success);", "#f59e0b;") %>'></span>
                            <%# If(Convert.ToDateTime(Eval("start_time")) <= DateTime.Now, "Active", "Upcoming") %>
                        </span>
                    </div>
                    
                    <h3 style="font-size: 1.25rem; font-weight: 700; margin-bottom: 0.5rem;"><%# Eval("title") %></h3>
                    <p style="font-size: 0.875rem; color: var(--text-muted); margin-bottom: 1.5rem;">Please read the instructions carefully before starting the exam.</p>
                    
                    <div class="exam-info">
                        <div>
                            <span class="info-label">Duration</span>
                            <span class="info-value"><%# Eval("duration_minutes") %> Minutes</span>
                        </div>
                        <div>
                            <span class="info-label">Questions</span>
                            <span class="info-value"><%# Eval("total_questions") %> MCQs</span>
                        </div>
                        <div>
                            <span class="info-label">Starts</span>
                            <span class="info-value"><%# Convert.ToDateTime(Eval("start_time")).ToString("MMM dd, HH:mm") %></span>
                        </div>
                        <div>
                            <span class="info-label">Ends</span>
                            <span class="info-value"><%# Convert.ToDateTime(Eval("end_time")).ToString("MMM dd, HH:mm") %></span>
                        </div>
                    </div>
                </div>

                <div style="margin-top: auto; pt: 1rem;">
                    <asp:HyperLink ID="lnkEnter" runat="server" 
                        NavigateUrl='<%# "ExamPortal.aspx?exam_id=" & Eval("exam_id") %>' 
                        CssClass='<%# If(Convert.ToDateTime(Eval("start_time")) <= DateTime.Now, "btn btn-primary", "btn btn-secondary disabled") %>' 
                        style='<%# "width: 100%; text-align: center; padding: 0.75rem;" & If(Convert.ToDateTime(Eval("start_time")) > DateTime.Now, "pointer-events: none; opacity: 0.5;", "") %>'>
                        <%# If(Convert.ToDateTime(Eval("start_time")) <= DateTime.Now, "Enter Exam Portal", "Not Yet Started") %>
                    </asp:HyperLink>
                </div>
            </div>
        </ItemTemplate>
        <FooterTemplate>
            </div>
        </FooterTemplate>
    </asp:Repeater>

    <asp:Panel ID="pnlNoExams" runat="server" Visible="false" style="text-align: center; padding: 5rem 2rem;">
        <div style="margin-bottom: 1.5rem; color: #fbbf24;">
            <svg width="64" height="64" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin: 0 auto;"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
        </div>
        <h2 style="font-weight: 800; color: var(--text-main); margin-bottom: 0.5rem;">All Caught Up!</h2>
        <p style="color: var(--text-muted); font-size: 1.125rem;">You have attempted all currently available exams.</p>
        <a href="StudentDashboard.aspx" class="btn" style="margin-top: 1.5rem; background: white; border: 1px solid #e5e7eb;">Back to Dashboard</a>
    </asp:Panel>

</asp:Content>
