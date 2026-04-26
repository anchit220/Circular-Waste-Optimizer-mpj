<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.waste.model.*" %>
<%
    int score    = (Integer) request.getAttribute("score");
    double co2   = (Double)  request.getAttribute("co2");
    List<WasteItem> items = (List<WasteItem>) request.getAttribute("items");
    String grade = score >= 85 ? "A" : score >= 70 ? "B" : score >= 55 ? "C" : "D";
    String color = score >= 75 ? "#10b981" : score >= 55 ? "#d97706" : "#dc2626";
    double gCirc = 2 * Math.PI * 55;
    double gPct  = Math.min((co2 / 20.0) * 100, 100);
    double gOff  = gCirc - (gCirc * gPct / 100);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Results — Circular Waste Optimizer</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=DM+Sans:wght@400;500;600&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        /* ── DARK THEME (default) — identical to index.jsp ── */
        :root {
            --bg:                #08120c;
            --card:              rgba(13,31,21,0.65);
            --card-border:       rgba(16,185,129,0.22);
            --fg:                #e2f0d9;
            --fg-muted:          #85a87d;
            --accent:            #10b981;
            --accent-light:      rgba(16,185,129,0.15);
            --accent-glow:       rgba(16,185,129,0.25);
            --amber:             #d97706;
            --amber-light:       rgba(217,119,6,0.15);
            --blue:              #3b82f6;
            --blue-light:        rgba(59,130,246,0.15);
            --danger:            #dc2626;
            --danger-light:      rgba(220,38,38,0.12);
            --glass:             rgba(255,255,255,0.04);
            --topbar-bg:         rgba(10,20,15,0.85);
            --surface-soft:      rgba(0,0,0,0.20);
            --surface-softer:    rgba(0,0,0,0.15);
            --line-soft:         rgba(255,255,255,0.05);
            --card-shadow:       0 4px 24px rgba(0,0,0,0.35);
            --card-shadow-hover: 0 8px 36px rgba(0,0,0,0.45);
            --badge-green:       #6ee7b7;
            --badge-blue:        #60a5fa;
            --badge-amber:       #fbbf24;
            --badge-red:         #f87171;
            --radius:            14px;
            --radius-sm:         9px;
            --max-w:             1280px;
            --pad-x:             clamp(16px,4vw,56px);
        }

        /* ── LIGHT THEME — identical to index.jsp ── */
        body.theme-light {
            --bg:                #f3fbf6;
            --card:              rgba(255,255,255,0.82);
            --card-border:       rgba(5,150,105,0.22);
            --fg:                #073b2d;
            --fg-muted:          #4d6b5f;
            --accent:            #059669;
            --accent-light:      rgba(5,150,105,0.12);
            --accent-glow:       rgba(5,150,105,0.16);
            --amber:             #b45309;
            --amber-light:       rgba(217,119,6,0.10);
            --blue:              #2563eb;
            --blue-light:        rgba(59,130,246,0.10);
            --danger:            #b91c1c;
            --danger-light:      rgba(220,38,38,0.10);
            --glass:             rgba(255,255,255,0.60);
            --topbar-bg:         rgba(243,251,246,0.88);
            --surface-soft:      rgba(5,150,105,0.06);
            --surface-softer:    rgba(5,150,105,0.04);
            --line-soft:         rgba(5,150,105,0.09);
            --card-shadow:       0 4px 20px rgba(6,78,59,0.10);
            --card-shadow-hover: 0 10px 32px rgba(6,78,59,0.15);
            --badge-green:       #047857;
            --badge-blue:        #1d4ed8;
            --badge-amber:       #b45309;
            --badge-red:         #b91c1c;
        }

        * { box-sizing:border-box; margin:0; padding:0 }

        body {
            font-family:'DM Sans',sans-serif;
            background:var(--bg);
            color:var(--fg);
            font-size:clamp(15px, 0.8vw + 11px, 17px);
            line-height:1.65;
            min-height:100vh;
            transition:background .25s, color .25s;
        }

        body::before {
            content:'';
            position:fixed; inset:0;
            background:
                radial-gradient(ellipse 55% 38% at 8% 4%,  rgba(16,185,129,0.09) 0%, transparent 70%),
                radial-gradient(ellipse 45% 32% at 92% 92%, rgba(16,185,129,0.07) 0%, transparent 70%);
            pointer-events:none; z-index:0;
        }
        .app-wrapper { position:relative; z-index:1 }

        /* ── TOPBAR ── */
        .topbar {
            height:clamp(58px,5vw,68px);
            border-bottom:1px solid var(--card-border);
            backdrop-filter:blur(20px);
            background:var(--topbar-bg);
            position:sticky; top:0; z-index:100;
            transition:background .25s;
        }
        .topbar-inner {
            max-width:var(--max-w); margin:0 auto;
            padding:0 var(--pad-x);
            height:100%; display:flex;
            align-items:center; justify-content:space-between;
        }
        .topbar-brand { display:flex; align-items:center; gap:13px }
        .topbar-icon {
            width:38px; height:38px; border-radius:10px;
            background:var(--accent); color:#fff;
            display:flex; align-items:center; justify-content:center;
            font-size:17px; box-shadow:0 0 16px var(--accent-glow); flex-shrink:0;
        }
        .topbar h1 { font-family:'Space Grotesk',sans-serif; font-size:clamp(14px,1.2vw,17px); font-weight:700; letter-spacing:-.3px }
        .topbar h1 span { color:var(--accent) }
        .topbar small { font-size:clamp(10px,0.7vw,12px); color:var(--fg-muted); font-family:'DM Mono',monospace }
        .topbar-right { display:flex; align-items:center; gap:clamp(12px,1.5vw,22px) }
        .topbar-badge {
            background:var(--accent-light); border:1px solid var(--card-border);
            font-size:clamp(10px,0.65vw,12px); font-weight:600;
            padding:5px clamp(10px,1vw,16px); border-radius:20px; color:var(--accent); letter-spacing:.3px;
        }
        .theme-toggle {
            width:38px; height:38px; flex-shrink:0;
            display:inline-flex; align-items:center; justify-content:center;
            border-radius:50%; border:1px solid var(--card-border);
            background:var(--glass); color:var(--fg); cursor:pointer; transition:all .2s;
        }
        .theme-toggle:hover { transform:translateY(-1px); border-color:rgba(16,185,129,0.4); box-shadow:0 4px 14px var(--accent-glow) }
        .theme-toggle-icon { width:28px; height:28px; border-radius:50%; display:inline-flex; align-items:center; justify-content:center; background:var(--accent-light); color:var(--accent); font-size:13px }

        /* ── CONTAINER ── */
        .container { max-width:var(--max-w); margin:clamp(18px,2vw,28px) auto; padding:0 var(--pad-x) clamp(40px,4vw,60px) }

        /* ── CARDS ── */
        .card {
            background:var(--card); border:1px solid var(--card-border);
            border-radius:var(--radius); margin-bottom:clamp(14px,1.5vw,20px);
            overflow:hidden; backdrop-filter:blur(24px);
            box-shadow:var(--card-shadow); transition:border-color .25s, box-shadow .25s;
        }
        .card:hover { border-color:rgba(16,185,129,0.30); box-shadow:var(--card-shadow-hover) }
        .card-head {
            padding:clamp(11px,1vw,15px) clamp(16px,1.5vw,22px);
            border-bottom:1px solid var(--card-border);
            background:var(--surface-soft); font-weight:700;
            font-size:clamp(12px,0.85vw,14px);
            font-family:'Space Grotesk',sans-serif; color:var(--fg);
            display:flex; align-items:center; gap:10px;
        }
        .card-head-icon { width:26px; height:26px; background:var(--accent-light); border-radius:7px; display:flex; align-items:center; justify-content:center; font-size:12px }
        .card-body { padding:clamp(16px,1.5vw,24px) }

        /* ── SCORE GRID ── */
        .score-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:clamp(10px,1vw,14px); margin-bottom:clamp(14px,1.5vw,20px) }
        .score-box {
            background:rgba(255,255,255,0.04); border:1.5px solid var(--card-border);
            border-radius:var(--radius); padding:clamp(14px,1.3vw,20px) clamp(10px,1vw,16px);
            text-align:center; transition:border-color .2s, box-shadow .2s;
        }
        .score-box:hover { border-color:rgba(16,185,129,0.38); box-shadow:0 4px 14px var(--accent-glow) }
        .score-num { font-size:clamp(20px,2vw,32px); font-weight:700; color:var(--accent); line-height:1.1; font-family:'DM Mono',monospace }
        .score-lbl { font-size:clamp(9px,0.6vw,11px); font-weight:700; color:var(--fg-muted); margin-top:5px; text-transform:uppercase; letter-spacing:.5px }

        /* ── PROGRESS BAR ── */
        .bar-wrap { background:rgba(255,255,255,0.08); border-radius:20px; height:9px; overflow:hidden; margin:10px 0 6px }
        body.theme-light .bar-wrap { background:rgba(5,150,105,0.12) }
        .bar-fill { height:9px; border-radius:20px; width:0%; transition:width 1.2s cubic-bezier(.4,0,.2,1); box-shadow:0 0 8px var(--accent-glow) }
        .bar-legs { display:flex; justify-content:space-between; font-size:clamp(10px,0.65vw,12px); color:var(--fg-muted); font-weight:500 }
        .bar-label { display:flex; justify-content:space-between; font-size:clamp(11px,0.72vw,13px); color:var(--fg-muted); margin-bottom:4px; font-weight:500 }

        /* ── RESULTS GRID ── */
        .results-grid { display:grid; grid-template-columns:1fr 1fr; gap:clamp(14px,1.5vw,20px); margin-bottom:clamp(14px,1.5vw,20px) }

        /* ── GAUGE ── */
        .gauge-container { display:flex; align-items:center; justify-content:center; gap:clamp(16px,2vw,28px); padding:8px 0 }
        .gauge-svg { width:clamp(90px,8vw,120px); height:clamp(90px,8vw,120px); flex-shrink:0 }
        .gauge-bg { fill:none; stroke:rgba(255,255,255,0.06); stroke-width:10 }
        body.theme-light .gauge-bg { stroke:rgba(5,150,105,0.12) }
        .gauge-center-text  { font-family:'Space Grotesk',sans-serif; font-size:17px; font-weight:700; fill:var(--fg) }
        .gauge-center-label { font-size:9px; fill:var(--fg-muted); text-transform:uppercase; letter-spacing:1px }
        .gauge-details { display:flex; flex-direction:column; gap:clamp(10px,1vw,14px) }
        .gauge-detail-label { font-size:clamp(9px,0.6vw,11px); text-transform:uppercase; letter-spacing:1px; color:var(--fg-muted) }
        .gauge-detail-value { font-family:'Space Grotesk',sans-serif; font-size:clamp(14px,1.1vw,18px); font-weight:700; color:var(--accent) }
        .gauge-detail-value.warm { color:var(--amber) }

        /* ── TABLE ── */
        .table-wrap { overflow-x:auto }
        table { width:100%; border-collapse:collapse; font-size:clamp(12px,0.8vw,14px) }
        th {
            background:var(--surface-soft); padding:clamp(8px,0.8vw,11px) clamp(12px,1.2vw,16px);
            text-align:left; font-size:clamp(9px,0.6vw,11px); font-weight:700; color:var(--fg-muted);
            text-transform:uppercase; letter-spacing:.7px; border-bottom:1.5px solid var(--card-border);
        }
        td { padding:clamp(9px,0.9vw,12px) clamp(12px,1.2vw,16px); border-bottom:1px solid var(--line-soft); vertical-align:middle; color:var(--fg) }
        tr:last-child td { border-bottom:none }
        tbody tr:hover td { background:var(--accent-light) }

        /* ── BADGES ── */
        .badge { display:inline-flex; align-items:center; gap:4px; padding:3px 10px; border-radius:20px; font-size:clamp(10px,0.65vw,12px); font-weight:700; letter-spacing:.2px }
        .bg { background:var(--accent-light); color:var(--badge-green) }
        .bb { background:var(--blue-light);   color:var(--badge-blue)  }
        .ba { background:var(--amber-light);  color:var(--badge-amber) }
        .br { background:var(--danger-light); color:var(--badge-red)   }

        /* ── BUTTONS ── */
        .btn-back {
            display:inline-flex; align-items:center; gap:8px;
            padding:clamp(9px,0.8vw,11px) clamp(14px,1.3vw,20px);
            background:rgba(255,255,255,0.06); color:var(--fg-muted);
            border:1.5px solid var(--card-border);
            border-radius:var(--radius-sm); font-size:clamp(12px,0.8vw,14px);
            font-weight:700; font-family:'DM Sans',sans-serif;
            cursor:pointer; text-decoration:none;
            transition:all .15s; margin-right:10px; margin-bottom:24px;
        }
        .btn-back:hover { background:rgba(255,255,255,0.10); transform:translateY(-1px) }
        .btn-history {
            display:inline-flex; align-items:center; gap:8px;
            padding:clamp(9px,0.8vw,11px) clamp(14px,1.3vw,20px);
            background:var(--accent-light); color:var(--accent);
            border:1.5px solid var(--card-border);
            border-radius:var(--radius-sm); font-size:clamp(12px,0.8vw,14px);
            font-weight:700; font-family:'DM Sans',sans-serif;
            cursor:pointer; text-decoration:none;
            transition:all .15s; margin-bottom:24px;
        }
        .btn-history:hover { background:rgba(16,185,129,0.25); transform:translateY(-1px) }

        /* ── LIGHT MODE OVERRIDES ── */
        body.theme-light .card         { border-color:rgba(5,150,105,0.25); box-shadow:0 4px 18px rgba(6,78,59,0.08) }
        body.theme-light .score-box    { border-color:rgba(5,150,105,0.22); background:rgba(5,150,105,0.04) }
        body.theme-light th            { background:rgba(5,150,105,0.08); color:#2c5945 }
        body.theme-light .card-head    { background:rgba(5,150,105,0.07) }
        body.theme-light .gauge-detail-label,
        body.theme-light .bar-legs,
        body.theme-light .bar-label    { color:#3d6355 }
        body.theme-light .btn-back     { background:rgba(5,150,105,0.06); border-color:rgba(5,150,105,0.22) }

        /* ── SCROLLBAR ── */
        ::-webkit-scrollbar { width:5px }
        ::-webkit-scrollbar-track { background:transparent }
        ::-webkit-scrollbar-thumb { background:rgba(16,185,129,0.20); border-radius:10px }

        /* ── RESPONSIVE ── */
        @media(max-width:900px){
            .results-grid { grid-template-columns:1fr }
            .score-grid   { grid-template-columns:1fr 1fr }
        }
        @media(max-width:600px){
            .topbar-badge { display:none }
            .score-grid   { grid-template-columns:1fr }
        }
    </style>

    <script>
        function loadTheme(){
            try{var s=localStorage.getItem('waste-theme');if(s==='theme-dark'||s==='theme-light')return s;}catch(e){}
            return window.matchMedia&&window.matchMedia('(prefers-color-scheme: light)').matches?'theme-light':'theme-dark';
        }
        function applyTheme(t){
            document.body.className=t;
            try{localStorage.setItem('waste-theme',t);}catch(e){}
            var ic=document.getElementById('themeIcon');
            if(ic)ic.className=t==='theme-light'?'fa-solid fa-sun':'fa-solid fa-moon';
        }
        function toggleTheme(){
            applyTheme(document.body.classList.contains('theme-light')?'theme-dark':'theme-light');
        }
        window.addEventListener('DOMContentLoaded',function(){applyTheme(loadTheme());});
    </script>
</head>
<body class="theme-dark">

<div class="app-wrapper">

<!-- TOPBAR -->
<div class="topbar">
    <div class="topbar-inner">
        <div class="topbar-brand">
            <div class="topbar-icon"><i class="fa-solid fa-recycle"></i></div>
            <div>
                <h1>Circular<span>Waste</span> Optimizer</h1>
                <small>Java &middot; Servlet / JSP &middot; MySQL &middot; Tomcat 9</small>
            </div>
        </div>
        <div class="topbar-right">
            <button class="theme-toggle" onclick="toggleTheme()" type="button" title="Toggle light / dark mode">
                <span class="theme-toggle-icon"><i class="fa-solid fa-moon" id="themeIcon"></i></span>
            </button>
            <span class="topbar-badge">MIT-WPU Mini Project</span>
        </div>
    </div>
</div>

<div class="container">

    <!-- SCORE + GAUGE ROW -->
    <div class="results-grid">

        <!-- Score card -->
        <div class="card">
            <div class="card-head">
                <div class="card-head-icon"><i class="fa-solid fa-bullseye"></i></div>
                Circularity Score Results
            </div>
            <div class="card-body">
                <div class="score-grid">
                    <div class="score-box">
                        <div class="score-num" style="color:<%=color%>">
                            <%=score%><span style="font-size:clamp(14px,1.2vw,18px);">/100</span>
                        </div>
                        <div class="score-lbl">Circularity Score (<%=grade%>)</div>
                    </div>
                    <div class="score-box">
                        <div class="score-num" style="color:var(--blue)">
                            <%=String.format("%.2f",co2)%><span style="font-size:clamp(12px,0.9vw,15px);"> kg</span>
                        </div>
                        <div class="score-lbl">CO&#8322; Saved</div>
                    </div>
                    <div class="score-box">
                        <div class="score-num" style="color:var(--amber)"><%=items.size()%></div>
                        <div class="score-lbl">Items Processed</div>
                    </div>
                </div>
                <div class="bar-label">
                    <span>Score progress</span>
                    <span style="font-weight:700;color:var(--fg);font-family:'DM Mono',monospace;"><%=score%> / 100</span>
                </div>
                <div class="bar-wrap">
                    <div class="bar-fill" style="width:<%=score%>%;background:<%=color%>;"></div>
                </div>
                <div class="bar-legs"><span>0 &mdash; Poor</span><span>50 &mdash; Average</span><span>100 &mdash; Excellent</span></div>
            </div>
        </div>

        <!-- Gauge card -->
        <div class="card">
            <div class="card-head">
                <div class="card-head-icon"><i class="fa-solid fa-chart-pie"></i></div>
                Session CO&#8322; Analysis
            </div>
            <div class="card-body">
                <div class="gauge-container">
                    <svg class="gauge-svg" viewBox="0 0 120 120">
                        <defs>
                            <linearGradient id="gaugeGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                                <stop offset="0%" stop-color="#0d9668"/>
                                <stop offset="100%" stop-color="#6ee7b7"/>
                            </linearGradient>
                        </defs>
                        <circle class="gauge-bg" cx="60" cy="60" r="55"/>
                        <circle cx="60" cy="60" r="55" fill="none"
                            stroke="url(#gaugeGrad)" stroke-width="10" stroke-linecap="round"
                            stroke-dasharray="<%=String.format("%.2f",gCirc)%>"
                            stroke-dashoffset="<%=String.format("%.2f",gOff)%>"
                            style="transform:rotate(-90deg);transform-origin:center;filter:drop-shadow(0 0 8px rgba(16,185,129,0.3));"/>
                        <text class="gauge-center-text" x="60" y="57" text-anchor="middle"><%=String.format("%.2f",co2)%></text>
                        <text class="gauge-center-label" x="60" y="70" text-anchor="middle">kg CO&#8322;</text>
                    </svg>
                    <div class="gauge-details">
                        <div>
                            <div class="gauge-detail-label">Session saved to DB</div>
                            <div class="gauge-detail-value"><%=items.size()%> items</div>
                        </div>
                        <div>
                            <div class="gauge-detail-label">Grade</div>
                            <div class="gauge-detail-value warm"><%=grade%> &mdash; <%=score>=85?"Excellent":score>=70?"Good":score>=55?"Average":"Needs Work"%></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ITEM TABLE -->
    <div class="card">
        <div class="card-head">
            <div class="card-head-icon"><i class="fa-solid fa-lightbulb"></i></div>
            Item Recommendations
        </div>
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Item</th>
                        <th>Category</th>
                        <th>Weight (kg)</th>
                        <th>Recommended Action</th>
                        <th>CO&#8322; Saved (kg)</th>
                        <th>Score</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (WasteItem item : items) {
                        String cat = item.getCategory();
                        String ibc = "Organic".equals(cat) ? "bg"
                                   : "Metal".equals(cat)   ? "ba"
                                   : "E-Waste".equals(cat) ? "br"
                                   : "Textile".equals(cat) ? "ba"
                                   : "bb";
                    %>
                    <tr>
                        <td><strong><%=item.getName()%></strong></td>
                        <td><span class="badge <%=ibc%>"><%=cat%></span></td>
                        <td style="font-family:'DM Mono',monospace;"><%=item.getWeight()%></td>
                        <td><span class="badge <%=ibc%>"><%=item.getRecommendation()%></span></td>
                        <td style="font-family:'DM Mono',monospace;"><%=String.format("%.2f",item.getCO2())%></td>
                        <td><strong><%=item.getScore()%></strong> / 100</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- BACK BUTTONS -->
    <a class="btn-back" href="index.jsp">
        <i class="fa-solid fa-arrow-left"></i> Back to Log Waste
    </a>
    <a class="btn-history" href="SessionServlet">
        <i class="fa-solid fa-clock-rotate-left"></i> View Session History
    </a>

</div><%-- end container --%>
</div><%-- end app-wrapper --%>
</body>
</html>
