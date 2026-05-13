<%@ Page Title="Welcome" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .hero {
            padding: 8rem 0;
            text-align: center;
        }
        .hero h1 {
            font-size: 4rem;
            font-weight: 900;
            letter-spacing: -0.05em;
            margin-bottom: 1.5rem;
            line-height: 1;
        }
        .hero p {
            font-size: 1.25rem;
            color: var(--text-muted);
            max-width: 600px;
            margin: 0 auto 2.5rem;
        }
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2rem;
            margin-top: 4rem;
        }
        .feature-card {
            text-align: left;
            padding: 2.5rem;
        }
        .feature-icon {
            width: 48px;
            height: 48px;
            background: #eff6ff;
            color: var(--primary-color);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.5rem;
            font-size: 1.5rem;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="hero animate-fade-in">
        <h1>Assess Excellence <br/><span style="color: var(--primary-color)">Without Boundaries</span></h1>
        <p>The modern platform for secure, reliable, and insightful online examinations. Designed for educators and students alike.</p>
        <div style="display:flex; gap: 1rem; justify-content: center;">
            <a href="Register.aspx" class="btn btn-primary" style="padding: 1rem 2.5rem; font-size: 1.125rem;">Get Started Free</a>
            <a href="Login.aspx" class="btn" style="background: white; border: 1px solid #e2e8f0; padding: 1rem 2.5rem; font-size: 1.125rem;">Sign In</a>
        </div>
    </div>

    <div class="feature-grid">
        <div class="card feature-card">
            <div class="feature-icon">🛡️</div>
            <h3>Secure Testing</h3>
            <p style="color: var(--text-muted); margin-top: 1rem;">Advanced features to ensure academic integrity and secure examination environments.</p>
        </div>
        <div class="card feature-card">
            <div class="feature-icon">📊</div>
            <h3>Real-time Analytics</h3>
            <p style="color: var(--text-muted); margin-top: 1rem;">Instant grading and detailed performance insights for both students and teachers.</p>
        </div>
        <div class="card feature-card">
            <div class="feature-icon">⚡</div>
            <h3>Lightning Fast</h3>
            <p style="color: var(--text-muted); margin-top: 1rem;">Optimized performance ensuring zero lag during critical examination windows.</p>
        </div>
    </div>
</asp:Content>
