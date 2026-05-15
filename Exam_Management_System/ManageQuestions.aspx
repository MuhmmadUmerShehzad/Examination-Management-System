<%@ Page Title="Manage Questions" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="ManageQuestions.aspx.vb" Inherits="ManageQuestions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .question-card { margin-bottom: 1.5rem; position: relative; }
        .option-item { display: flex; align-items: center; gap: 0.75rem; margin-top: 0.5rem; font-size: 0.875rem; }
        .correct-option { color: var(--success); font-weight: 700; }
        .marks-badge { position: absolute; top: 1.5rem; right: 1.5rem; background: #f1f5f9; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.75rem; font-weight: 600; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="display:flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
        <div>
            <h1 id="hExamTitle" runat="server">Manage Questions</h1>
            <p style="color: var(--text-muted);">Add and edit MCQ questions for this exam.</p>
        </div>
        <asp:HyperLink runat="server" ID="lnkBack" NavigateUrl="ManageExams.aspx" CssClass="btn" style="background: #f1f5f9;">Back to Exams</asp:HyperLink>
    </div>

    <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom: 1rem;"></asp:Label>

    <div style="display: grid; grid-template-columns: 1fr 350px; gap: 2rem;">
        <!-- Question List -->
        <div>
            <asp:Repeater ID="rptQuestions" runat="server">
                <ItemTemplate>
                    <div class="card question-card">
                        <div class="marks-badge"><%# Eval("marks") %> Marks</div>
                        <h4 style="margin-bottom: 1rem; padding-right: 4rem;">Q: <%# HttpUtility.HtmlEncode(Eval("question_text")) %></h4>
                        <div class="option-item <%# If(Eval("correct_option").ToString() = "a", "correct-option", "") %>">
                            <span>A)</span> <%# HttpUtility.HtmlEncode(Eval("option_a")) %>
                        </div>
                        <div class="option-item <%# If(Eval("correct_option").ToString() = "b", "correct-option", "") %>">
                            <span>B)</span> <%# HttpUtility.HtmlEncode(Eval("option_b")) %>
                        </div>
                        <div class="option-item <%# If(Eval("correct_option").ToString() = "c", "correct-option", "") %>">
                            <span>C)</span> <%# HttpUtility.HtmlEncode(Eval("option_c")) %>
                        </div>
                        <div class="option-item <%# If(Eval("correct_option").ToString() = "d", "correct-option", "") %>">
                            <span>D)</span> <%# HttpUtility.HtmlEncode(Eval("option_d")) %>
                        </div>
                        <div style="margin-top: 1.5rem; display: flex; gap: 0.5rem; border-top: 1px solid #f1f5f9; pt: 1rem;">
                            <asp:LinkButton runat="server" CommandName="Delete" CommandArgument='<%# Eval("question_id") %>' OnClientClick="return confirm('Delete this question?')" style="color: #ef4444; font-size: 0.75rem; text-decoration: none; font-weight: 600;">Delete Question</asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Add Question Form -->
        <div>
            <div class="card" style="position: sticky; top: 100px;">
                <h3 style="margin-bottom: 1.5rem;">Add Question</h3>
                <div class="form-group" style="margin-bottom: 1rem;">
                    <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Question Text</label>
                    <asp:TextBox ID="txtQuestion" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" style="width:100%;"></asp:TextBox>
                </div>
                <div class="form-group" style="margin-bottom: 0.5rem;">
                    <label style="font-size: 0.75rem; font-weight: 700; color: var(--text-muted);">OPTIONS</label>
                </div>
                <asp:TextBox ID="txtA" runat="server" CssClass="form-control" placeholder="Option A" style="width:100%; margin-bottom: 0.5rem;"></asp:TextBox>
                <asp:TextBox ID="txtB" runat="server" CssClass="form-control" placeholder="Option B" style="width:100%; margin-bottom: 0.5rem;"></asp:TextBox>
                <asp:TextBox ID="txtC" runat="server" CssClass="form-control" placeholder="Option C" style="width:100%; margin-bottom: 0.5rem;"></asp:TextBox>
                <asp:TextBox ID="txtD" runat="server" CssClass="form-control" placeholder="Option D" style="width:100%; margin-bottom: 1rem;"></asp:TextBox>
                
                <div class="form-group" style="margin-bottom: 1rem;">
                    <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Correct Option</label>
                    <asp:DropDownList ID="ddlCorrect" runat="server" CssClass="form-control" style="width:100%;">
                        <asp:ListItem Value="a">Option A</asp:ListItem>
                        <asp:ListItem Value="b">Option B</asp:ListItem>
                        <asp:ListItem Value="c">Option C</asp:ListItem>
                        <asp:ListItem Value="d">Option D</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group" style="margin-bottom: 1.5rem;">
                    <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Marks</label>
                    <asp:TextBox ID="txtMarks" runat="server" TextMode="Number" CssClass="form-control" style="width:100%;" Text="1"></asp:TextBox>
                </div>

                <asp:Button ID="btnAdd" runat="server" Text="Add to Exam" CssClass="btn btn-primary" OnClick="btnAdd_Click" style="width: 100%;" />
            </div>
        </div>
    </div>
</asp:Content>
