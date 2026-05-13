<%@ Page Title="Manage Courses" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="ManageCourses.aspx.vb" Inherits="ManageCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
        .course-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        .course-card {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .course-code {
            font-size: 0.875rem;
            color: var(--primary-color);
            font-weight: 700;
            text-transform: uppercase;
        }
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            z-index: 2000;
            align-items: center;
            justify-content: center;
        }
        .modal-content {
            background: white;
            padding: 2rem;
            border-radius: var(--border-radius);
            width: 100%;
            max-width: 450px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="page-header">
        <h1>Manage Courses</h1>
        <button type="button" class="btn btn-primary" onclick="document.getElementById('addCourseModal').style.display='flex'">+ Add New Course</button>
    </div>

    <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom: 1rem;"></asp:Label>

    <div class="course-grid">
        <asp:Repeater ID="rptCourses" runat="server">
            <ItemTemplate>
                <div class="card course-card">
                    <div>
                        <div class="course-code"><%# Eval("course_code") %></div>
                        <h3 style="margin: 0.5rem 0;"><%# Eval("course_name") %></h3>
                        <p style="color: var(--text-muted); font-size: 0.875rem;">Teacher ID: <%# Eval("teacher_id") %></p>
                    </div>
                    <div style="margin-top: 1.5rem; display: flex; gap: 0.5rem;">
                        <asp:LinkButton runat="server" CssClass="btn" style="background: #f1f5f9; color: var(--text-main); font-size: 0.75rem;" CommandName="Edit" CommandArgument='<%# Eval("course_id") %>'>Edit</asp:LinkButton>
                        <asp:LinkButton runat="server" CssClass="btn" style="background: #fee2e2; color: #ef4444; font-size: 0.75rem;" CommandName="Delete" CommandArgument='<%# Eval("course_id") %>' OnClientClick="return confirm('Delete this course?')">Delete</asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Add Course Modal -->
    <div id="addCourseModal" class="modal">
        <div class="modal-content animate-fade-in">
            <h2 style="margin-bottom: 1.5rem;">Add New Course</h2>
            <div style="margin-bottom: 1rem;">
                <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Course Name</label>
                <asp:TextBox ID="txtCourseName" runat="server" CssClass="form-control" style="width: 100%;" placeholder="e.g. Advanced Mathematics"></asp:TextBox>
            </div>
            <div style="margin-bottom: 1.5rem;">
                <label style="display:block; margin-bottom: 0.5rem; font-weight: 500;">Course Code</label>
                <asp:TextBox ID="txtCourseCode" runat="server" CssClass="form-control" style="width: 100%;" placeholder="e.g. MATH401"></asp:TextBox>
            </div>
            <div style="display:flex; gap: 1rem; justify-content: flex-end;">
                <button type="button" class="btn" style="background: #f1f5f9;" onclick="document.getElementById('addCourseModal').style.display='none'">Cancel</button>
                <asp:Button ID="btnAddCourse" runat="server" Text="Save Course" CssClass="btn btn-primary" OnClick="btnAddCourse_Click" />
            </div>
        </div>
    </div>
</asp:Content>
