<%@ Page Title="Result Detail" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="ResultDetail.aspx.vb" Inherits="ResultDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .result-header {
            text-align: center;
            margin-bottom: 3rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid #f1f5f9;
        }
        .score-circle {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            box-shadow: 0 10px 25px -5px rgba(45, 62, 140, 0.4);
        }
        .score-value { font-size: 2.5rem; font-weight: 800; line-height: 1; }
        .score-label { font-size: 0.875rem; opacity: 0.8; font-weight: 600; margin-top: 0.25rem; }
        
        .detail-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            margin-bottom: 2rem;
        }
        .detail-item {
            padding: 1.5rem;
            background: #f8fafc;
            border-radius: 12px;
            border: 1px solid #eef2ff;
        }
        .detail-label {
            color: var(--text-muted);
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 0.5rem;
            display: block;
        }
        .detail-value {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--text-main);
        }
        .status-pill {
            display: inline-block;
            padding: 0.5rem 1.5rem;
            border-radius: 999px;
            font-weight: 700;
            font-size: 0.875rem;
        }
        .status-pass { background: #f0fdf4; color: #16a34a; }
        .status-fail { background: #fef2f2; color: #dc2626; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="max-width: 800px; margin: 0 auto;">
        <div style="margin-bottom: 2rem; display: flex; align-items: center; gap: 0.5rem;">
            <a href="StudentResults.aspx" style="color: var(--text-muted); text-decoration: none; display: flex; align-items: center; gap: 0.25rem; font-size: 0.875rem; font-weight: 500;">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M15 19l-7-7 7-7"/></svg>
                Back to Results
            </a>
        </div>

        <div class="card" style="padding: 3rem;">
            <div class="result-header">
                <div class="score-circle">
                    <div class="score-value"><asp:Literal ID="litScore" runat="server">0</asp:Literal></div>
                    <div class="score-label">Total Score</div>
                </div>
                <h1 style="font-size: 1.75rem; font-weight: 800; margin-bottom: 0.5rem;"><asp:Literal ID="litExamTitle" runat="server"></asp:Literal></h1>
                <p style="color: var(--text-muted);"><asp:Literal ID="litCourse" runat="server"></asp:Literal></p>
            </div>

            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Attempt Date</span>
                    <div class="detail-value"><asp:Literal ID="litDate" runat="server"></asp:Literal></div>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Percentage</span>
                    <div class="detail-value"><asp:Literal ID="litPercentage" runat="server"></asp:Literal>%</div>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Max Marks</span>
                    <div class="detail-value"><asp:Literal ID="litMaxMarks" runat="server"></asp:Literal></div>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Result Status</span>
                    <div style="margin-top: 0.5rem;">
                        <asp:Label ID="lblStatus" runat="server" CssClass="status-pill"></asp:Label>
                    </div>
                </div>
            </div>

            <div style="background: #eff6ff; padding: 1.5rem; border-radius: 12px; display: flex; align-items: flex-start; gap: 1rem;">
                <div style="color: var(--primary-color);">
                    <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                </div>
                <div>
                    <h4 style="font-weight: 700; color: var(--primary-color); margin-bottom: 0.25rem;">Performance Note</h4>
                    <p style="font-size: 0.875rem; color: #1e3a8a; line-height: 1.5;">
                        <asp:Literal ID="litNote" runat="server"></asp:Literal>
                    </p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
