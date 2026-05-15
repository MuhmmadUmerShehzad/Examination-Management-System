<%@ Page Title="Exam Portal" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeFile="ExamPortal.aspx.vb" Inherits="ExamPortal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        /* Override Site.Master layout for exam */
        .dashboard-layout { min-height: auto; }
        .sidebar { display: none !important; }
        .content-area { padding: 0; background: #f3f4f6; }
        
        .exam-top-bar {
            background: var(--primary-color);
            color: white;
            padding: 0.75rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .timer-block {
            background: #ef4444;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            font-weight: 700;
            font-variant-numeric: tabular-nums;
        }

        .exam-container {
            display: grid;
            grid-template-columns: 1fr 300px;
            gap: 1.5rem;
            max-width: 1400px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .question-card {
            background: white;
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            min-height: 500px;
        }

        .question-meta {
            color: var(--text-muted);
            font-size: 0.875rem;
            margin-bottom: 1rem;
        }

        .question-text {
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 2.5rem;
            color: var(--text-main);
        }

        .option-item {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1.25rem 1.5rem;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            margin-bottom: 1rem;
            cursor: pointer;
            transition: all 0.2s;
        }

        .option-item:hover {
            background: #f9fafb;
            border-color: var(--primary-color);
        }

        .option-item.selected {
            background: #eff6ff;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 1px var(--primary-color);
        }

        .option-circle {
            width: 24px;
            height: 24px;
            border: 2px solid #d1d5db;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            font-weight: 700;
            color: #6b7280;
            flex-shrink: 0;
        }

        .option-item.selected .option-circle {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        .palette-card {
            background: white;
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            position: sticky;
            top: 100px;
        }

        .palette-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 0.75rem;
            margin: 1.5rem 0;
        }

        .palette-btn {
            aspect-ratio: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f3f4f6;
            border-radius: 8px;
            font-size: 0.875rem;
            font-weight: 600;
            color: #4b5563;
            cursor: pointer;
            border: none;
            transition: all 0.2s;
        }

        .palette-btn.current { background: var(--primary-color); color: white; }
        .palette-btn.answered { background: var(--secondary-color); color: white; }
        
        .legend {
            font-size: 0.75rem;
            color: var(--text-muted);
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
            margin-top: 1.5rem;
        }
        .legend-item { display: flex; align-items: center; gap: 0.5rem; }
        .legend-box { width: 16px; height: 16px; border-radius: 4px; }

        .exam-footer {
            background: white;
            border-top: 1px solid #e5e7eb;
            padding: 1.25rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            z-index: 1000;
        }
    </style>

    <script>
        let questions = [];
        let currentIndex = 0;
        let answers = {};
        let timeLeft = 0;

        function initExam(data, seconds) {
            questions = data;
            timeLeft = seconds;
            renderQuestion();
            startTimer();
        }

        function renderQuestion() {
            const q = questions[currentIndex];
            document.getElementById('qIndex').innerText = `Question ${currentIndex + 1} of ${questions.length}`;
            document.getElementById('qText').innerText = q.text;
            
            const container = document.getElementById('optionsContainer');
            container.innerHTML = '';
            
            ['a', 'b', 'c', 'd'].forEach(opt => {
                const item = document.createElement('div');
                item.className = 'option-item' + (answers[q.id] === opt ? ' selected' : '');
                item.onclick = () => selectOption(q.id, opt);
                
                // Safety: Create circle element
                const circle = document.createElement('div');
                circle.className = 'option-circle';
                circle.innerText = opt.toUpperCase();
                
                // Safety: Create text element for the option content
                const textSpan = document.createElement('span');
                textSpan.innerText = q['option_' + opt];
                
                item.appendChild(circle);
                item.appendChild(textSpan);
                container.appendChild(item);
            });

            updatePalette();
            updateNavButtons();
        }

        function selectOption(qId, opt) {
            answers[qId] = opt;
            document.getElementById('<%= hfAnswers.ClientID %>').value = JSON.stringify(answers);
            renderQuestion();
        }

        function updatePalette() {
            const grid = document.getElementById('paletteGrid');
            grid.innerHTML = '';
            questions.forEach((q, i) => {
                const btn = document.createElement('button');
                btn.className = 'palette-btn';
                if (i === currentIndex) btn.classList.add('current');
                else if (answers[q.id]) btn.classList.add('answered');
                btn.innerText = i + 1;
                btn.onclick = () => { currentIndex = i; renderQuestion(); };
                grid.appendChild(btn);
            });
        }

        function updateNavButtons() {
            document.getElementById('btnPrev').disabled = currentIndex === 0;
            document.getElementById('btnNext').style.display = currentIndex === questions.length - 1 ? 'none' : 'flex';
        }

        function navigate(dir) {
            currentIndex += dir;
            renderQuestion();
        }

        function startTimer() {
            const timerDisplay = document.getElementById('timerText');
            const interval = setInterval(() => {
                if (timeLeft <= 0) {
                    clearInterval(interval);
                    submitExam();
                    return;
                }
                timeLeft--;
                const h = Math.floor(timeLeft / 3600);
                const m = Math.floor((timeLeft % 3600) / 60);
                const s = timeLeft % 60;
                timerDisplay.innerText = `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`;
            }, 1000);
        }

        function submitExam() {
            if(confirm('Are you sure you want to submit your exam?')) {
                document.getElementById('<%= btnFinalSubmit.ClientID %>').click();
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <!-- Custom Exam Top Bar -->
    <div class="exam-top-bar">
        <div style="display: flex; align-items: center; gap: 0.75rem;">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 10v6M2 10l10-5 10 5-10 5z"/><path d="M6 12v5c3 3 9 3 12 0v-5"/></svg>
            <span id="examTitleLabel" runat="server" style="font-weight: 600; font-size: 1.125rem;">Exam Title</span>
        </div>
        <div class="timer-block">
            Time Remaining: <span id="timerText">00:00:00</span>
        </div>
    </div>

    <div class="exam-container">
        <!-- Main Question Area -->
        <div class="question-card">
            <div id="qIndex" class="question-meta">Question 1 of 10</div>
            <div id="qText" class="question-text">Loading question...</div>
            <div id="optionsContainer">
                <!-- Options populated by JS -->
            </div>
        </div>

        <!-- Right Palette Sidebar -->
        <aside class="palette-card">
            <h4 style="font-weight: 700; margin-bottom: 1rem;">Question Palette</h4>
            <div id="paletteGrid" class="palette-grid">
                <!-- Palette grid populated by JS -->
            </div>
            
            <div class="legend">
                <div class="legend-item"><div class="legend-box" style="background: var(--secondary-color);"></div> Answered</div>
                <div class="legend-item"><div class="legend-box" style="background: #f3f4f6;"></div> Unanswered</div>
                <div class="legend-item"><div class="legend-box" style="background: var(--primary-color);"></div> Current</div>
            </div>
        </aside>
    </div>

    <!-- Bottom Navigation Bar -->
    <div class="exam-footer">
        <button type="button" id="btnPrev" class="btn" style="background: #f3f4f6; color: #4b5563; display: flex; align-items: center; gap: 0.5rem;" onclick="navigate(-1)">
            <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M15 19l-7-7 7-7"/></svg>
            Previous
        </button>
        
        <button type="button" id="btnSubmitVisible" class="btn" style="background: #ef4444; color: white; padding: 0.75rem 2.5rem;" onclick="submitExam()">Submit Exam</button>
        <asp:Button ID="btnFinalSubmit" runat="server" style="display: none;" OnClick="btnSubmit_Click" />

        <button type="button" id="btnNext" class="btn" style="background: var(--primary-color); color: white; display: flex; align-items: center; gap: 0.5rem;" onclick="navigate(1)">
            Next
            <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M9 5l7 7-7 7"/></svg>
        </button>
    </div>

    <asp:HiddenField ID="hfAnswers" runat="server" />
</asp:Content>
