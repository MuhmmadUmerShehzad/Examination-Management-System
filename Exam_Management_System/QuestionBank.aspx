<%@ Page Title="Question Bank" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="QuestionBank.aspx.vb" Inherits="QuestionBank" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .question-card { 
            margin-bottom: 1.5rem; 
            position: relative; 
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .question-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }
        .option-item { 
            display: flex; 
            align-items: center; 
            gap: 0.75rem; 
            margin-top: 0.5rem; 
            font-size: 0.875rem; 
            padding: 0.5rem;
            border-radius: 6px;
        }
        .correct-option { 
            background-color: #f0fdf4;
            color: var(--success); 
            font-weight: 700; 
            border: 1px solid #dcfce7;
        }
        .marks-badge { 
            background: #f1f5f9; 
            padding: 0.25rem 0.75rem; 
            border-radius: 999px; 
            font-size: 0.75rem; 
            font-weight: 600; 
        }
        .exam-tag {
            font-size: 0.75rem;
            font-weight: 600;
            color: var(--primary-color);
            background: #eef2ff;
            padding: 0.25rem 0.75rem;
            border-radius: 999px;
            margin-right: 0.5rem;
        }
        .search-box {
            padding: 0.75rem 1rem;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            width: 100%;
            max-width: 400px;
            font-size: 0.875rem;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="display: flex; justify-content: space-between; align-items: flex-end; margin-bottom: 2rem;">
        <div>
            <h1 style="font-size: 1.875rem; font-weight: 800; color: var(--text-main); margin-bottom: 0.5rem;">Question Bank</h1>
            <p style="color: var(--text-muted);">A central repository of all exam questions.</p>
        </div>
        <div style="display: flex; gap: 1rem;">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-box" placeholder="Search questions..." AutoPostBack="true" OnTextChanged="btnSearch_Click"></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
        </div>
    </div>

    <div class="card" style="margin-bottom: 2rem; padding: 1.5rem;">
        <div style="display: flex; align-items: center; gap: 1rem;">
            <span style="font-weight: 600; font-size: 0.875rem;">Filter by Exam:</span>
            <asp:DropDownList ID="ddlExams" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlExams_SelectedIndexChanged" style="padding: 0.5rem; border-radius: 6px; border: 1px solid #e5e7eb; min-width: 200px;">
            </asp:DropDownList>
        </div>
    </div>

    <asp:Repeater ID="rptQuestions" runat="server">
        <ItemTemplate>
            <div class="card question-card">
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 1rem;">
                    <div style="display: flex; align-items: center;">
                        <span class="exam-tag"><%# Eval("exam_title") %></span>
                        <span class="marks-badge"><%# Eval("marks") %> Marks</span>
                    </div>
                    <a href='<%# "ManageQuestions.aspx?exam_id=" & Eval("exam_id") %>' class="action-link" style="margin-right: 0;">
                        Edit in Exam
                    </a>
                </div>
                
                <h4 style="font-size: 1.125rem; font-weight: 600; margin-bottom: 1.25rem; line-height: 1.4;">
                    <span style="color: var(--text-muted); font-weight: 400; margin-right: 0.5rem;">Q.</span>
                    <%# HttpUtility.HtmlEncode(Eval("question_text")) %>
                </h4>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="option-item <%# If(Eval("correct_option").ToString().ToLower() = "a", "correct-option", "") %>">
                        <span style="font-weight: 700; opacity: 0.6;">A.</span> <%# HttpUtility.HtmlEncode(Eval("option_a")) %>
                    </div>
                    <div class="option-item <%# If(Eval("correct_option").ToString().ToLower() = "b", "correct-option", "") %>">
                        <span style="font-weight: 700; opacity: 0.6;">B.</span> <%# HttpUtility.HtmlEncode(Eval("option_b")) %>
                    </div>
                    <div class="option-item <%# If(Eval("correct_option").ToString().ToLower() = "c", "correct-option", "") %>">
                        <span style="font-weight: 700; opacity: 0.6;">C.</span> <%# HttpUtility.HtmlEncode(Eval("option_c")) %>
                    </div>
                    <div class="option-item <%# If(Eval("correct_option").ToString().ToLower() = "d", "correct-option", "") %>">
                        <span style="font-weight: 700; opacity: 0.6;">D.</span> <%# HttpUtility.HtmlEncode(Eval("option_d")) %>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Panel ID="pnlNoResults" runat="server" Visible="false" style="text-align: center; padding: 4rem 2rem;">
        <div style="font-size: 3rem; margin-bottom: 1rem;">🔍</div>
        <h3 style="color: var(--text-main); margin-bottom: 0.5rem;">No questions found</h3>
        <p style="color: var(--text-muted);">Try adjusting your search or filters.</p>
    </asp:Panel>

</asp:Content>
