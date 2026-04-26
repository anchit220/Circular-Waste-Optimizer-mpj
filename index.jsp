<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Circular Economy Waste Optimizer</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=DM+Sans:wght@400;500;600&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        /* ═══════════════════════════════════════════
           DARK THEME (DEFAULT)
        ═══════════════════════════════════════════ */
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
            --tabs-bg:           rgba(10,20,15,0.90);
            --surface-soft:      rgba(0,0,0,0.20);
            --surface-softer:    rgba(0,0,0,0.15);
            --line-soft:         rgba(255,255,255,0.05);
            --card-shadow:       0 4px 24px rgba(0,0,0,0.35);
            --card-shadow-hover: 0 8px 36px rgba(0,0,0,0.45);
            --info-shadow-hover: 0 8px 24px rgba(0,0,0,0.30);
            --badge-green:       #6ee7b7;
            --badge-blue:        #60a5fa;
            --badge-amber:       #fbbf24;
            --badge-red:         #f87171;
            --radius:            14px;
            --radius-sm:         9px;
            /* layout */
            --max-w:             1280px;
            --pad-x:             clamp(16px, 4vw, 56px);
        }

        /* ═══════════════════════════════════════════
           LIGHT THEME
        ═══════════════════════════════════════════ */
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
            --tabs-bg:           rgba(243,251,246,0.93);
            --surface-soft:      rgba(5,150,105,0.06);
            --surface-softer:    rgba(5,150,105,0.04);
            --line-soft:         rgba(5,150,105,0.09);
            --card-shadow:       0 4px 20px rgba(6,78,59,0.10);
            --card-shadow-hover: 0 10px 32px rgba(6,78,59,0.15);
            --info-shadow-hover: 0 10px 28px rgba(6,78,59,0.14);
            --badge-green:       #047857;
            --badge-blue:        #1d4ed8;
            --badge-amber:       #b45309;
            --badge-red:         #b91c1c;
        }

        /* ═══ RESET ═══ */
        * { box-sizing:border-box; margin:0; padding:0 }

        body {
            font-family:'DM Sans',sans-serif;
            background:var(--bg);
            color:var(--fg);
            /* fluid base: 15px on mobile → 16px on 1280px → 17px on 1920px */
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

        /* ═══ TOPBAR ═══ */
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
        .topbar h1 {
            font-family:'Space Grotesk',sans-serif;
            font-size:clamp(14px,1.2vw,17px); font-weight:700; letter-spacing:-.3px;
        }
        .topbar h1 span { color:var(--accent) }
        .topbar small { font-size:clamp(10px,0.7vw,12px); color:var(--fg-muted); font-family:'DM Mono',monospace }
        .topbar-right { display:flex; align-items:center; gap:clamp(12px,1.5vw,22px) }
        .header-stat { text-align:right }
        .header-stat-label { font-size:clamp(9px,0.55vw,11px); text-transform:uppercase; letter-spacing:1.2px; color:var(--fg-muted); margin-bottom:1px }
        .header-stat-value { font-family:'Space Grotesk',sans-serif; font-size:clamp(15px,1.2vw,18px); font-weight:700; color:var(--accent) }
        .header-stat-value.warm { color:var(--amber) }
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
        .theme-toggle-icon {
            width:28px; height:28px; border-radius:50%;
            display:inline-flex; align-items:center; justify-content:center;
            background:var(--accent-light); color:var(--accent); font-size:13px;
        }

        /* ═══ HERO ═══ */
        .hero { text-align:center; padding:clamp(24px,3vw,40px) var(--pad-x) clamp(16px,2vw,24px) }
        .hero-badge {
            display:inline-flex; align-items:center; gap:8px;
            padding:5px 16px; border-radius:100px;
            background:var(--glass); border:1px solid var(--card-border);
            font-size:clamp(10px,0.65vw,12px); color:var(--accent); margin-bottom:12px;
        }
        .hero-title {
            font-family:'Space Grotesk',sans-serif;
            font-size:clamp(26px,3.5vw,46px); font-weight:700;
            letter-spacing:-1.5px; line-height:1.1; margin-bottom:10px;
        }
        .hero-title .highlight {
            background:linear-gradient(135deg,var(--accent),#6ee7b7);
            -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text;
        }
        .hero-sub { font-size:clamp(12px,0.85vw,14px); color:var(--fg-muted); max-width:480px; margin:0 auto }

        /* ═══ STATS ROW ═══ */
        .stats-row {
            display:grid; grid-template-columns:repeat(4,1fr);
            gap:clamp(10px,1.2vw,16px);
            max-width:var(--max-w); margin:0 auto;
            padding:0 var(--pad-x) clamp(14px,1.5vw,22px);
        }
        .stat-card {
            background:var(--card); border:1px solid var(--card-border);
            border-radius:var(--radius-sm); padding:clamp(12px,1.2vw,18px);
            backdrop-filter:blur(16px); transition:transform .25s, border-color .25s;
        }
        .stat-card:hover { transform:translateY(-2px); border-color:rgba(16,185,129,0.38) }
        .stat-icon { width:28px; height:28px; border-radius:7px; display:flex; align-items:center; justify-content:center; font-size:12px; margin-bottom:8px }
        .s1{background:var(--accent-light);color:var(--accent)}
        .s2{background:var(--amber-light); color:var(--amber)}
        .s3{background:var(--blue-light);  color:var(--blue)}
        .s4{background:var(--accent-light);color:var(--accent)}
        .stat-value { font-family:'Space Grotesk',sans-serif; font-size:clamp(18px,1.6vw,24px); font-weight:700; margin-bottom:2px }
        .stat-label { font-size:clamp(9px,0.6vw,11px); color:var(--fg-muted); text-transform:uppercase; letter-spacing:.7px }
        .stat-hint  { font-size:clamp(9px,0.55vw,10px); color:var(--fg-muted); opacity:.7; margin-top:4px; line-height:1.4 }

        /* Light mode card upgrades */
        body.theme-light .stat-card  { border-color:rgba(5,150,105,0.28); box-shadow:0 2px 12px rgba(6,78,59,0.07) }
        body.theme-light .card       { border-color:rgba(5,150,105,0.25); box-shadow:0 4px 18px rgba(6,78,59,0.08) }
        body.theme-light .info-card  { border-color:rgba(5,150,105,0.25) }
        body.theme-light .score-box  { border-color:rgba(5,150,105,0.22); background:rgba(5,150,105,0.04) }
        body.theme-light .hist-row   { border-color:rgba(5,150,105,0.22); background:rgba(5,150,105,0.03) }
        body.theme-light th          { background:rgba(5,150,105,0.08); color:#2c5945 }
        body.theme-light .card-head  { background:rgba(5,150,105,0.07) }
        body.theme-light .form-footer{ background:rgba(5,150,105,0.05) }
        body.theme-light .fg-muted,
        body.theme-light .stat-label,
        body.theme-light .gauge-detail-label,
        body.theme-light .bar-legs,
        body.theme-light .bar-label,
        body.theme-light .recycle-section h4,
        body.theme-light .info-desc  { color:#3d6355 }
        body.theme-light .alert-info { color:#1e40af }
        body.theme-light .alert-err  { color:#991b1b }
        body.theme-light .form-input,
        body.theme-light .form-select{ background:rgba(255,255,255,0.75) }
        body.theme-light .form-select option { background:#f3fbf6 }
        body.theme-light .toast.success { background:rgba(220,255,235,0.97) }
        body.theme-light .toast.error   { background:rgba(255,230,230,0.97); color:#b91c1c }

        /* ═══ TABS ═══ */
        .tabs { background:var(--tabs-bg); backdrop-filter:blur(12px); position:sticky; top:clamp(58px,5vw,68px); z-index:99; transition:background .25s }
        .tabs-inner { max-width:var(--max-w); margin:0 auto; padding:0 var(--pad-x); display:flex; overflow-x:auto }
        .tab {
            padding:clamp(10px,1vw,13px) clamp(14px,1.5vw,22px); cursor:pointer;
            font-size:clamp(12px,0.8vw,14px); font-weight:500; color:var(--fg-muted);
            border-bottom:2px solid transparent; white-space:nowrap; user-select:none;
            transition:all .18s ease;
        }
        .tab:hover { color:var(--fg); background:var(--accent-light) }
        .tab.active { color:var(--accent); border-bottom-color:var(--accent); font-weight:700; background:var(--accent-light) }
        body.theme-light .tab { color:#2c5945; font-weight:600 }
        body.theme-light .tab:hover  { color:#047857; background:rgba(5,150,105,0.13) }
        body.theme-light .tab.active { color:#047857; border-bottom-color:#059669; background:rgba(5,150,105,0.16) }

        /* ═══ CONTAINER / PANELS ═══ */
        .container { max-width:var(--max-w); margin:clamp(18px,2vw,28px) auto; padding:0 var(--pad-x) }
        .panel { display:none }
        .panel.active { display:block; animation:fadeUp .22s ease }
        @keyframes fadeUp { from{opacity:0;transform:translateY(7px)} to{opacity:1;transform:translateY(0)} }

        /* ═══ CARDS ═══ */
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
        .card-head-icon {
            width:26px; height:26px; background:var(--accent-light);
            border-radius:7px; display:flex; align-items:center; justify-content:center; font-size:12px;
        }
        .card-body { padding:clamp(16px,1.5vw,22px) }

        /* LOG GRID */
        .log-grid { display:grid; grid-template-columns:1fr 1fr; gap:clamp(14px,1.5vw,20px); align-items:start }
        .log-grid .full-width { grid-column:1/-1 }

        /* ═══ FORMS ═══ */
        .form-group { margin-bottom:clamp(10px,1vw,14px) }
        .form-label { display:block; font-size:clamp(9px,0.6vw,11px); font-weight:700; color:var(--fg-muted); text-transform:uppercase; letter-spacing:.7px; margin-bottom:5px }
        .form-input,.form-select {
            width:100%; padding:clamp(8px,0.7vw,11px) 12px;
            border:1.5px solid var(--card-border); border-radius:var(--radius-sm);
            font-size:clamp(13px,0.85vw,14px); font-family:'DM Sans',sans-serif;
            color:var(--fg); background:rgba(255,255,255,0.04); outline:none;
            transition:border-color .15s, box-shadow .15s;
        }
        .form-input:focus,.form-select:focus { border-color:var(--accent); box-shadow:0 0 0 3px var(--accent-glow) }
        .form-input::placeholder { color:rgba(122,158,114,0.5) }
        .form-select option { background:#0a1a0e; color:var(--fg) }
        .input-with-unit { position:relative }
        .input-unit { position:absolute; right:12px; top:50%; transform:translateY(-50%); font-size:11px; color:var(--fg-muted); pointer-events:none }
        .input-with-unit .form-input { padding-right:40px }

        /* ═══ BUTTONS ═══ */
        .btn {
            padding:clamp(9px,0.8vw,11px) clamp(14px,1.3vw,20px);
            border:none; border-radius:var(--radius-sm);
            font-size:clamp(12px,0.8vw,14px); font-weight:700; font-family:'DM Sans',sans-serif;
            cursor:pointer; transition:all .15s;
            display:inline-flex; align-items:center; justify-content:center; gap:7px;
        }
        .btn-green { background:var(--accent); color:#fff; width:100%; box-shadow:0 2px 12px var(--accent-glow) }
        .btn-green:hover { background:#0d9668; transform:translateY(-1px) }
        .btn-primary {
            width:100%; padding:clamp(11px,1vw,14px); border:none; border-radius:var(--radius-sm);
            background:var(--accent); color:#fff;
            font-family:'Space Grotesk',sans-serif; font-size:clamp(13px,0.9vw,15px); font-weight:700;
            cursor:pointer; transition:all .25s; box-shadow:0 4px 18px var(--accent-glow);
        }
        .btn-primary:hover { background:#0d9668; transform:translateY(-2px); box-shadow:0 6px 24px var(--accent-glow) }
        .btn-primary:disabled { background:rgba(150,150,150,0.20); color:var(--fg-muted); cursor:not-allowed; box-shadow:none; transform:none }
        .btn-back { background:rgba(255,255,255,0.06); color:var(--fg-muted); border:1.5px solid var(--card-border) }
        .btn-back:hover { background:rgba(255,255,255,0.10); transform:translateY(-1px) }
        .btn-remove {
            padding:4px 10px; font-size:11px; font-weight:700;
            background:var(--danger-light); color:var(--danger);
            border:1.5px solid rgba(220,38,38,0.25); border-radius:6px;
            cursor:pointer; transition:all .15s; font-family:'DM Sans',sans-serif;
        }
        .btn-remove:hover { background:rgba(220,38,38,0.22) }

        /* ═══ TABLE ═══ */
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

        /* ═══ BADGES ═══ */
        .badge { display:inline-flex; align-items:center; gap:4px; padding:3px 10px; border-radius:20px; font-size:clamp(10px,0.65vw,12px); font-weight:700; letter-spacing:.2px }
        .bg { background:var(--accent-light); color:var(--badge-green) }
        .bb { background:var(--blue-light);   color:var(--badge-blue)  }
        .ba { background:var(--amber-light);  color:var(--badge-amber) }
        .br { background:var(--danger-light); color:var(--badge-red)   }

        /* ═══ SCORE GRID ═══ */
        .score-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:clamp(10px,1vw,14px); margin-bottom:clamp(14px,1.5vw,20px) }
        .score-box {
            background:rgba(255,255,255,0.04); border:1.5px solid var(--card-border);
            border-radius:var(--radius); padding:clamp(14px,1.3vw,20px) clamp(10px,1vw,16px);
            text-align:center; transition:border-color .2s, box-shadow .2s;
        }
        .score-box:hover { border-color:rgba(16,185,129,0.38); box-shadow:0 4px 14px var(--accent-glow) }
        .score-num { font-size:clamp(20px,2vw,30px); font-weight:700; color:var(--accent); line-height:1.1; font-family:'DM Mono',monospace }
        .score-lbl { font-size:clamp(9px,0.6vw,11px); font-weight:700; color:var(--fg-muted); margin-top:5px; text-transform:uppercase; letter-spacing:.5px }

        /* ═══ PROGRESS BAR ═══ */
        .bar-wrap { background:rgba(255,255,255,0.08); border-radius:20px; height:9px; overflow:hidden; margin:10px 0 6px }
        body.theme-light .bar-wrap { background:rgba(5,150,105,0.12) }
        .bar-fill { height:9px; border-radius:20px; background:var(--accent); width:0%; transition:width 1.2s cubic-bezier(.4,0,.2,1); box-shadow:0 0 8px var(--accent-glow) }
        .bar-legs  { display:flex; justify-content:space-between; font-size:clamp(10px,0.65vw,12px); color:var(--fg-muted); font-weight:500 }
        .bar-label { display:flex; justify-content:space-between; font-size:clamp(11px,0.72vw,13px); color:var(--fg-muted); margin-bottom:4px; font-weight:500 }

        /* ═══ GAUGE ═══ */
        .gauge-container { display:flex; align-items:center; justify-content:center; gap:clamp(16px,2vw,28px); padding:8px 0 }
        .gauge-svg { width:clamp(90px,8vw,120px); height:clamp(90px,8vw,120px); flex-shrink:0 }
        .gauge-bg { fill:none; stroke:rgba(255,255,255,0.06); stroke-width:10 }
        body.theme-light .gauge-bg { stroke:rgba(5,150,105,0.12) }
        .gauge-center-text  { font-family:'Space Grotesk',sans-serif; font-size:17px; font-weight:700; fill:var(--fg) }
        .gauge-center-label { font-size:9px; fill:var(--fg-muted); text-transform:uppercase; letter-spacing:1px }
        .gauge-details { display:flex; flex-direction:column; gap:clamp(10px,1vw,14px) }
        .gauge-detail-label { font-size:clamp(9px,0.6vw,11px); text-transform:uppercase; letter-spacing:1px; color:var(--fg-muted) }
        .gauge-detail-value { font-family:'Space Grotesk',sans-serif; font-size:clamp(14px,1.1vw,17px); font-weight:700; color:var(--accent) }
        .gauge-detail-value.warm { color:var(--amber) }

        /* ═══ RECYCLE BAR ═══ */
        .recycle-section h4 { font-size:clamp(9px,0.6vw,11px); font-weight:700; text-transform:uppercase; letter-spacing:1px; color:var(--fg-muted); margin-bottom:7px }
        .recycle-bar-wrapper { height:8px; background:rgba(255,255,255,0.06); border-radius:100px; overflow:hidden }
        body.theme-light .recycle-bar-wrapper { background:rgba(5,150,105,0.10) }
        .recycle-bar-fill { height:100%; border-radius:100px; width:0%; transition:width 1.2s cubic-bezier(.4,0,.2,1) }
        .recycle-bar-fill.high   { background:var(--accent) }
        .recycle-bar-fill.medium { background:var(--amber)  }
        .recycle-bar-fill.low    { background:var(--danger) }
        .recycle-labels  { display:flex; justify-content:space-between; margin-top:7px; align-items:center }
        .recycle-percent { font-family:'Space Grotesk',sans-serif; font-size:clamp(17px,1.5vw,22px); font-weight:700 }
        .recycle-badge   { display:inline-flex; align-items:center; gap:5px; padding:3px 10px; border-radius:100px; font-size:clamp(10px,0.65vw,12px); font-weight:600 }
        .recycle-badge.high   { background:var(--accent-light); color:var(--accent) }
        .recycle-badge.medium { background:var(--amber-light);  color:var(--amber)  }
        .recycle-badge.low    { background:var(--danger-light); color:var(--danger) }

        /* ═══ RESULTS GRID ═══ */
        .results-grid { display:grid; grid-template-columns:1fr 1fr; gap:clamp(14px,1.5vw,20px); margin-bottom:clamp(14px,1.5vw,20px) }

        /* ═══ EMPTY STATE ═══ */
        .empty { text-align:center; padding:clamp(30px,4vw,54px) 20px; color:var(--fg-muted) }
        .empty-icon { font-size:28px; margin-bottom:10px; opacity:.4 }
        .empty strong { display:block; color:var(--fg-muted); margin-bottom:3px }
        .empty p { font-size:clamp(11px,0.75vw,13px) }

        /* ═══ ALERTS ═══ */
        .alert { padding:clamp(9px,0.8vw,13px) clamp(14px,1.2vw,18px); border-radius:var(--radius-sm); font-size:clamp(12px,0.8vw,14px); margin-bottom:clamp(12px,1.2vw,18px); display:flex; align-items:flex-start; gap:10px; border:1px solid }
        .alert-info { background:var(--blue-light); color:#93c5fd; border-color:rgba(59,130,246,0.2) }
        .alert-err  { background:var(--danger-light); color:#fca5a5; border-color:rgba(220,38,38,0.2) }

        /* ═══ HISTORY ═══ */
        .hist-row {
            display:flex; align-items:center; justify-content:space-between;
            padding:clamp(11px,1vw,15px) clamp(14px,1.3vw,19px);
            border:1.5px solid var(--card-border); border-radius:var(--radius);
            margin-bottom:10px; background:rgba(255,255,255,0.03);
            cursor:pointer; transition:all .18s ease;
        }
        .hist-row:hover { border-color:var(--accent); box-shadow:0 4px 18px var(--accent-glow); transform:translateY(-1px) }
        .hist-title { font-weight:700; font-size:clamp(12px,0.85vw,14px); color:var(--fg); font-family:'Space Grotesk',sans-serif }
        .hist-meta  { font-size:clamp(10px,0.65vw,12px); color:var(--fg-muted); margin-top:3px; font-family:'DM Mono',monospace }
        .hist-score { font-size:clamp(20px,1.8vw,26px); font-weight:700; font-family:'DM Mono',monospace; line-height:1 }
        .session-detail {
            display:none; margin:-10px 0 16px 0;
            border:1.5px solid rgba(16,185,129,0.22); border-top:none;
            border-radius:0 0 var(--radius) var(--radius);
            background:rgba(16,185,129,0.05); padding:clamp(14px,1.5vw,20px);
            backdrop-filter:blur(12px); animation:fadeUp .2s ease;
        }
        .arrow { font-size:12px; color:var(--fg-muted); transition:transform .2s,color .2s; display:inline-block }

        /* ═══ MISC ═══ */
        .count-pill { background:var(--accent-light); color:var(--accent); font-size:11px; font-weight:700; padding:2px 10px; border-radius:20px; margin-left:4px; font-family:'DM Mono',monospace }
        .form-footer { padding:clamp(12px,1.2vw,16px) clamp(16px,1.5vw,22px); border-top:1px solid var(--card-border); background:var(--surface-softer) }

        /* ═══ INFO GRID (About) ═══ */
        .info-grid { display:grid; grid-template-columns:1fr 1fr; gap:clamp(12px,1.2vw,16px); margin-bottom:clamp(14px,1.5vw,20px) }
        .info-card {
            background:var(--card); border:1.5px solid var(--card-border);
            border-radius:var(--radius); padding:clamp(14px,1.4vw,20px);
            transition:border-color .18s,transform .18s; backdrop-filter:blur(12px);
        }
        .info-card:hover { border-color:rgba(16,185,129,0.32); transform:translateY(-2px); box-shadow:var(--info-shadow-hover) }
        .info-icon  { font-size:clamp(18px,1.5vw,22px); margin-bottom:8px; display:block; color:var(--accent) }
        .info-title { font-size:clamp(12px,0.85vw,14px); font-weight:700; margin-bottom:4px; color:var(--fg); font-family:'Space Grotesk',sans-serif }
        .info-desc  { font-size:clamp(11px,0.75vw,13px); color:var(--fg-muted); line-height:1.6 }

        /* ═══ TOAST ═══ */
        .toast-container { position:fixed; top:80px; right:20px; z-index:999; display:flex; flex-direction:column; gap:8px }
        .toast { padding:11px 16px; border-radius:var(--radius-sm); backdrop-filter:blur(20px); border:1px solid var(--card-border); font-size:clamp(12px,0.8vw,14px); display:flex; align-items:center; gap:9px; animation:toastIn .35s ease, toastOut .3s ease 2.7s forwards; min-width:220px }
        .toast.success { background:rgba(5,50,25,0.95); color:var(--accent) }
        .toast.error   { background:rgba(50,5,5,0.95); color:#fca5a5 }
        @keyframes toastIn  { from{opacity:0;transform:translateX(40px)} to{opacity:1;transform:translateX(0)} }
        @keyframes toastOut { from{opacity:1;transform:translateX(0)} to{opacity:0;transform:translateX(40px)} }

        /* ═══ SCROLLBAR ═══ */
        ::-webkit-scrollbar { width:5px }
        ::-webkit-scrollbar-track { background:transparent }
        ::-webkit-scrollbar-thumb { background:rgba(16,185,129,0.20); border-radius:10px }

        /* ═══ RESPONSIVE ═══ */
        @media(max-width:900px){
            .log-grid{grid-template-columns:1fr}
            .results-grid{grid-template-columns:1fr}
            .score-grid{grid-template-columns:1fr 1fr}
            .info-grid{grid-template-columns:1fr}
            .stats-row{grid-template-columns:repeat(2,1fr)}
        }
        @media(max-width:600px){
            .topbar-badge,.header-stat{display:none}
            .score-grid{grid-template-columns:1fr}
            .stats-row{grid-template-columns:1fr 1fr}
        }
    </style>

    <%-- ═══ Server-side variables ═══ --%>
    <%
        String _err = (String) request.getAttribute("error");
        String _msg = request.getParameter("msg");
        Integer lastScore = (Integer) session.getAttribute("lastScore");
        Double  lastCo2   = (Double)  session.getAttribute("lastCo2");
        @SuppressWarnings("unchecked")
        java.util.List<com.waste.model.WasteItem> lastItems =
            (java.util.List<com.waste.model.WasteItem>) session.getAttribute("lastItems");
        @SuppressWarnings("unchecked")
        List<Map<String,Object>> sessions =
            (List<Map<String,Object>>) request.getAttribute("sessions");
    %>

    <script>
    var RECS = {
        'Organic': { action:'Compost',              badge:'bg', co2:0.5,  score:90, recycle:85, energy:1.2 },
        'Plastic': { action:'Recycle',              badge:'bb', co2:1.2,  score:70, recycle:75, energy:3.1 },
        'Metal'  : { action:'Metal Recycling',      badge:'ba', co2:2.1,  score:85, recycle:98, energy:7.0 },
        'Paper'  : { action:'Paper Recycling',      badge:'bb', co2:0.8,  score:75, recycle:90, energy:2.4 },
        'E-Waste': { action:'Responsible Disposal', badge:'br', co2:3.5,  score:75, recycle:60, energy:8.5 },
        'Glass'   : { action:'Glass Recycling',     badge:'bb', co2:1.5,  score:80, recycle:80, energy:4.2 },
        'Textile' : { action:'Donate / Upcycle',    badge:'ba', co2:0.9,  score:78, recycle:70, energy:2.8 }
    };
    var EMOJIS = { 'Organic':'🌿','Plastic':'🧴','Metal':'⚙️','Paper':'📄','E-Waste':'💻','Glass':'🪟','Textile':'👕' };
    var items = [], totalCo2 = 0, totalWeight = 0, totalItems = 0;

    /* ── THEME ── */
    function loadTheme() {
        try { var s=localStorage.getItem('waste-theme'); if(s==='theme-dark'||s==='theme-light')return s; } catch(e){}
        return window.matchMedia&&window.matchMedia('(prefers-color-scheme: light)').matches?'theme-light':'theme-dark';
    }
    function applyTheme(t) {
        document.body.className=t;
        try{localStorage.setItem('waste-theme',t);}catch(e){}
        var ic=document.getElementById('themeIcon');
        if(ic) ic.className=t==='theme-light'?'fa-solid fa-sun':'fa-solid fa-moon';
    }
    function toggleTheme(){
        applyTheme(document.body.classList.contains('theme-light')?'theme-dark':'theme-light');
    }

    /* ── TABS ── */
    function showTab(id){
        document.querySelectorAll('.panel').forEach(function(p){p.classList.remove('active')});
        document.querySelectorAll('.tab').forEach(function(t){t.classList.remove('active')});
        document.getElementById('panel-'+id).classList.add('active');
        var el=document.getElementById('tab-'+id); if(el)el.classList.add('active');
    }

    /* ── ADD ITEM ── */
    function addItem(){
        var name=document.getElementById('f-name').value.trim();
        var cat =document.getElementById('f-cat').value;
        var wt  =parseFloat(document.getElementById('f-wt').value);
        if(!name){showToast('Please enter an item name.','error');document.getElementById('f-name').focus();return;}
        if(!cat) {showToast('Please select a category.','error');document.getElementById('f-cat').focus();return;}
        if(!wt||wt<=0){showToast('Please enter a valid weight > 0.','error');document.getElementById('f-wt').focus();return;}
        items.push({name:name,cat:cat,wt:wt});
        appendHidden('name',name); appendHidden('category',cat); appendHidden('weight',String(wt));
        document.getElementById('f-name').value='';
        document.getElementById('f-cat').value='';
        document.getElementById('f-wt').value='';
        document.getElementById('f-name').focus();
        var r=RECS[cat]||{co2:1,score:60,recycle:60,energy:1};
        totalCo2+=r.co2*wt; totalWeight+=wt; totalItems++;
        updateStats(); redrawTable(); updateLiveImpact(cat,wt,r);
        showToast(name+' added successfully!');
    }
    function appendHidden(fname,val){
        var el=document.createElement('input');
        el.type='hidden'; el.name=fname; el.value=val;
        document.getElementById('waste-form').appendChild(el);
    }

    /* ── REMOVE ITEM ── */
    function removeItem(idx){
        var rm=items[idx], r=RECS[rm.cat]||{co2:1};
        totalCo2-=r.co2*rm.wt; totalWeight-=rm.wt; totalItems--;
        if(totalCo2<0)totalCo2=0; if(totalWeight<0)totalWeight=0; if(totalItems<0)totalItems=0;
        items.splice(idx,1);
        var form=document.getElementById('waste-form');
        form.querySelectorAll('input[type=hidden]').forEach(function(h){h.remove()});
        items.forEach(function(it){appendHidden('name',it.name);appendHidden('category',it.cat);appendHidden('weight',String(it.wt));});
        updateStats(); redrawTable();
    }

    /* ── REDRAW TABLE ── */
    function redrawTable(){
        var tbody=document.getElementById('items-tbody');
        var btn=document.getElementById('calc-btn');
        var pill=document.getElementById('item-count');
        pill.textContent=items.length;
        if(items.length===0){
            tbody.innerHTML='<tr><td colspan="5"><div class="empty"><div class="empty-icon"><i class="fa-solid fa-trash-can"></i></div><strong>No items yet</strong><p>Add waste items using the form on the left</p></div></td></tr>';
            btn.disabled=true; return;
        }
        btn.disabled=false;
        var html='';
        items.forEach(function(it,i){
            var r=RECS[it.cat]||{action:'Dispose',badge:'bb'}, em=EMOJIS[it.cat]||'📦';
            html+='<tr><td><span style="font-size:15px;margin-right:6px;">'+em+'</span><strong>'+safe(it.name)+'</strong></td>'+
                  '<td><span class="badge '+r.badge+'">'+it.cat+'</span></td>'+
                  '<td style="font-family:\'DM Mono\',monospace;">'+it.wt.toFixed(2)+' kg</td>'+
                  '<td><span class="badge '+r.badge+'">'+r.action+'</span></td>'+
                  '<td><button class="btn-remove" onclick="removeItem('+i+')"><i class="fa-solid fa-xmark"></i> Remove</button></td></tr>';
        });
        tbody.innerHTML=html;
    }

    /* ── LIVE IMPACT ── */
    function updateLiveImpact(cat,wt,r){
        var co2val=r.co2*wt, circ=2*Math.PI*55, pct=Math.min((co2val/20)*100,100);
        var gf=document.getElementById('gaugeFill');
        gf.style.strokeDasharray=circ; gf.style.strokeDashoffset=circ;
        requestAnimationFrame(function(){
            gf.style.transition='stroke-dashoffset 1.5s cubic-bezier(.4,0,.2,1)';
            gf.style.strokeDashoffset=circ-(circ*pct/100);
        });
        animateValue(document.getElementById('gaugeText'),0,co2val,900);
        document.getElementById('rateValue').textContent=r.co2+' kg/kg';
        document.getElementById('energyValue').textContent=(r.energy*wt).toFixed(2)+' kWh';
        var rb=document.getElementById('recycleBar');
        rb.className='recycle-bar-fill '+(r.recycle>=85?'high':r.recycle>=65?'medium':'low');
        rb.style.width='0%';
        requestAnimationFrame(function(){rb.style.width=r.recycle+'%'});
        var pctEl=document.getElementById('recyclePercent');
        pctEl.textContent=r.recycle+'%';
        pctEl.style.color=r.recycle>=85?'var(--accent)':r.recycle>=65?'var(--amber)':'var(--danger)';
        var badge=document.getElementById('recycleBadge');
        if(r.recycle>=85){badge.className='recycle-badge high';badge.innerHTML='<i class="fa-solid fa-circle-check"></i> Excellent';}
        else if(r.recycle>=65){badge.className='recycle-badge medium';badge.innerHTML='<i class="fa-solid fa-circle-minus"></i> Moderate';}
        else{badge.className='recycle-badge low';badge.innerHTML='<i class="fa-solid fa-circle-exclamation"></i> Low';}
    }

    /* ── STATS ── */
    function updateStats(){
        document.getElementById('headerCo2').textContent=totalCo2.toFixed(2)+' kg';
        document.getElementById('headerItems').textContent=totalItems;
        document.getElementById('statCo2').textContent=totalCo2.toFixed(2);
        document.getElementById('statWeight').textContent=totalWeight.toFixed(2);
        document.getElementById('statItems').textContent=totalItems;
        document.getElementById('statTrees').textContent=(totalCo2/22).toFixed(1);
    }

    /* ── HISTORY ACCORDION ── */
    function toggleSession(sid){
        var detail=document.getElementById('session-detail-'+sid);
        var arrow=document.getElementById('arrow-'+sid);
        var row=document.getElementById('hist-row-'+sid);
        if(detail.style.display==='none'||detail.style.display===''){
            detail.style.display='block'; arrow.style.transform='rotate(90deg)'; arrow.style.color='var(--accent)';
            row.style.borderBottomLeftRadius='0'; row.style.borderBottomRightRadius='0'; row.style.borderColor='var(--accent)';
        } else {
            detail.style.display='none'; arrow.style.transform='rotate(0deg)'; arrow.style.color='var(--fg-muted)';
            row.style.borderBottomLeftRadius='14px'; row.style.borderBottomRightRadius='14px'; row.style.borderColor='var(--card-border)';
        }
    }

    /* ── HELPERS ── */
    function animateValue(el,start,end,dur){
        var t0=performance.now();
        function upd(t){var p=Math.min((t-t0)/dur,1),e=1-Math.pow(1-p,3); el.textContent=(start+(end-start)*e).toFixed(2); if(p<1)requestAnimationFrame(upd);}
        requestAnimationFrame(upd);
    }
    function safe(s){return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');}
    function showToast(msg,type){
        type=type||'success';
        var c=document.getElementById('toastContainer'), t=document.createElement('div');
        t.className='toast '+type;
        t.innerHTML='<i class="fa-solid '+(type==='success'?'fa-circle-check':'fa-circle-exclamation')+'"></i> '+msg;
        c.appendChild(t); setTimeout(function(){if(t.parentNode)t.remove();},3200);
    }

    /* ── DOM READY ── */
    window.addEventListener('DOMContentLoaded',function(){
        applyTheme(loadTheme());
        document.getElementById('f-wt').addEventListener('keydown',function(e){if(e.key==='Enter')addItem();});
        var errVal='<%=(_err!=null?_err.replace("'","\\'"):"")%>';
        if(errVal){var ed=document.createElement('div');ed.className='alert alert-err';ed.innerHTML='<i class="fa-solid fa-triangle-exclamation"></i><span>'+errVal+'</span>';document.querySelector('.container').prepend(ed);}
        var msgVal='<%=(_msg!=null?_msg:"")%>';
        if(msgVal==='added')showTab('log');
        <% if(sessions!=null){%>showTab('history');<% } %>
        <% if(lastScore!=null&&sessions==null){%>showTab('results');<% } %>
    });
    </script>
</head>
<body class="theme-dark">

<div class="toast-container" id="toastContainer"></div>
<div class="app-wrapper">

<!-- ═══ TOPBAR ═══ -->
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
            <div class="header-stat">
                <div class="header-stat-label">CO&#8322; Saved</div>
                <div class="header-stat-value" id="headerCo2">0.00 kg</div>
            </div>
            <div class="header-stat">
                <div class="header-stat-label">Items</div>
                <div class="header-stat-value warm" id="headerItems">0</div>
            </div>
            <button class="theme-toggle" onclick="toggleTheme()" type="button" aria-label="Toggle light and dark mode" title="Toggle light / dark mode">
                <span class="theme-toggle-icon"><i class="fa-solid fa-moon" id="themeIcon"></i></span>
            </button>
            <span class="topbar-badge">MIT-WPU Mini Project</span>
        </div>
    </div>
</div>

<!-- ═══ HERO ═══ -->
<div class="hero">
    <div class="hero-badge"><i class="fa-solid fa-circle" style="font-size:6px;"></i> Sustainable Waste Intelligence</div>
    <h1 class="hero-title">Optimize Your<br><span class="highlight">Circular Waste</span></h1>
    <p class="hero-sub">Track environmental impact of every waste item. Real-time CO&#8322; savings and circularity scores — saved to MySQL.</p>
</div>

<!-- ═══ STATS ROW ═══ -->
<div class="stats-row">
    <div class="stat-card">
        <div class="stat-icon s1"><i class="fa-solid fa-leaf"></i></div>
        <div class="stat-value" id="statCo2">0.00</div>
        <div class="stat-label">CO&#8322; Saved (kg)</div>
    </div>
    <div class="stat-card">
        <div class="stat-icon s2"><i class="fa-solid fa-weight-hanging"></i></div>
        <div class="stat-value" id="statWeight" style="color:var(--amber);">0.00</div>
        <div class="stat-label">Total Weight (kg)</div>
    </div>
    <div class="stat-card">
        <div class="stat-icon s3"><i class="fa-solid fa-arrows-rotate"></i></div>
        <div class="stat-value" id="statItems" style="color:var(--blue);">0</div>
        <div class="stat-label">Items This Session</div>
    </div>
    <div class="stat-card">
        <div class="stat-icon s4"><i class="fa-solid fa-tree"></i></div>
        <div class="stat-value" id="statTrees">0.0</div>
        <div class="stat-label">Trees / Year Equiv.</div>
        <div class="stat-hint">&approx; 22 kg CO&#8322; absorbed per tree per year</div>
    </div>
</div>

<!-- ═══ TABS ═══ -->
<div class="tabs">
    <div class="tabs-inner">
        <div class="tab active" id="tab-log"        onclick="showTab('log')"><i class="fa-solid fa-box-open"></i> Log Waste</div>
        <div class="tab"        id="tab-results"    onclick="showTab('results')"><i class="fa-solid fa-chart-pie"></i> Results</div>
        <div class="tab"        id="tab-history"    onclick="window.location.href='SessionServlet'"><i class="fa-solid fa-clock-rotate-left"></i> History</div>
        <div class="tab"        id="tab-categories" onclick="showTab('categories')"><i class="fa-solid fa-recycle"></i> Categories</div>
        <div class="tab"        id="tab-about"      onclick="showTab('about')"><i class="fa-solid fa-circle-info"></i> About</div>
    </div>
</div>

<!-- ═══ CONTAINER ═══ -->
<div class="container">

<!-- ════ PANEL 1 — LOG WASTE ════ -->
<div class="panel active" id="panel-log">
    <div class="alert alert-info" style="margin-top:6px;">
        <i class="fa-solid fa-lightbulb"></i>
        <span>Add waste items below. The <strong>Live Impact</strong> panel updates on each add. Click <strong>Calculate &amp; Save</strong> to store to MySQL.</span>
    </div>
    <div class="log-grid">

        <!-- Add Item Form -->
        <div class="card">
            <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-plus"></i></div> Add Waste Item</div>
            <div class="card-body">
                <div class="form-group">
                    <label class="form-label">Item Name *</label>
                    <input type="text" class="form-input" id="f-name" placeholder="e.g. Plastic bottle, Newspaper…" />
                </div>
                <div class="form-group">
                    <label class="form-label">Category *</label>
                    <select class="form-select" id="f-cat">
                        <option value="">— Select category —</option>
                        <option value="Organic">🌿 Organic</option>
                        <option value="Plastic">🧴 Plastic</option>
                        <option value="Metal">⚙️ Metal</option>
                        <option value="Paper">📄 Paper</option>
                        <option value="E-Waste">💻 E-Waste</option>
                        <option value="Glass">🪟 Glass</option>
                        <option value="Textile">👕 Textile / Fabric</option>
                    </select>
                </div>
                <div class="form-group">
                    <label class="form-label">Weight *</label>
                    <div class="input-with-unit">
                        <input type="number" class="form-input" id="f-wt" placeholder="0.50" min="0.01" step="0.01" />
                        <span class="input-unit">kg</span>
                    </div>
                </div>
                <button class="btn btn-green" onclick="addItem()"><i class="fa-solid fa-plus"></i> Add Item</button>
            </div>
        </div>

        <!-- Live Impact -->
        <div class="card">
            <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-chart-line"></i></div> Live Impact &mdash; Last Item Added</div>
            <div class="card-body">
                <div class="gauge-container">
                    <svg class="gauge-svg" viewBox="0 0 120 120">
                        <defs><linearGradient id="gaugeGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                            <stop offset="0%" stop-color="#0d9668"/><stop offset="100%" stop-color="#6ee7b7"/>
                        </linearGradient></defs>
                        <circle class="gauge-bg" cx="60" cy="60" r="55"/>
                        <circle id="gaugeFill" cx="60" cy="60" r="55" fill="none"
                            stroke="url(#gaugeGrad)" stroke-width="10" stroke-linecap="round"
                            stroke-dasharray="346" stroke-dashoffset="346"
                            style="transform:rotate(-90deg);transform-origin:center;"/>
                        <text class="gauge-center-text" x="60" y="57" text-anchor="middle" id="gaugeText">0.00</text>
                        <text class="gauge-center-label" x="60" y="70" text-anchor="middle">kg CO&#8322;</text>
                    </svg>
                    <div class="gauge-details">
                        <div><div class="gauge-detail-label">Per kg Rate</div><div class="gauge-detail-value" id="rateValue">&mdash;</div></div>
                        <div><div class="gauge-detail-label">Energy Saved</div><div class="gauge-detail-value warm" id="energyValue">&mdash;</div></div>
                    </div>
                </div>
                <div class="recycle-section" style="margin-top:14px;">
                    <h4>Recyclability</h4>
                    <div class="recycle-bar-wrapper"><div class="recycle-bar-fill" id="recycleBar"></div></div>
                    <div class="recycle-labels">
                        <span class="recycle-percent" id="recyclePercent" style="color:var(--fg-muted);">&mdash;</span>
                        <span class="recycle-badge" id="recycleBadge" style="color:var(--fg-muted);">Add an item</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Session Items Table -->
        <div class="card full-width">
            <div class="card-head">
                <div class="card-head-icon"><i class="fa-solid fa-list"></i></div> Session Items
                <span class="count-pill" id="item-count">0</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Item Name</th><th>Category</th><th>Weight</th><th>Recommended Action</th><th></th></tr></thead>
                    <tbody id="items-tbody">
                        <tr><td colspan="5"><div class="empty">
                            <div class="empty-icon"><i class="fa-solid fa-trash-can"></i></div>
                            <strong>No items yet</strong><p>Add waste items using the form on the left</p>
                        </div></td></tr>
                    </tbody>
                </table>
            </div>
            <div class="form-footer">
                <form id="waste-form" method="post" action="CalculateServlet">
                    <button type="submit" id="calc-btn" class="btn-primary" disabled>
                        <i class="fa-solid fa-bolt"></i> Calculate Circularity Score &amp; Save to Database
                    </button>
                </form>
            </div>
        </div>
    </div>
</div><%-- end panel-log --%>


<!-- ════ PANEL 2 — RESULTS ════ -->
<div class="panel" id="panel-results">
    <%
        double gCirc = 2 * Math.PI * 55;
        String scoreColor = "#10b981";
        int    scoreVal   = 0;
        if (lastScore != null) {
            scoreVal   = lastScore;
            scoreColor = lastScore >= 75 ? "#10b981" : lastScore >= 55 ? "#d97706" : "#dc2626";
        }
        double gOff = gCirc;
        if (lastCo2 != null) {
            double gPct = Math.min((lastCo2 / 20.0) * 100, 100);
            gOff = gCirc - (gCirc * gPct / 100);
        }
    %>
    <div class="results-grid">
        <div class="card">
            <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-bullseye"></i></div> Session Score</div>
            <div class="card-body">
                <div class="score-grid">
                    <div class="score-box">
                        <div class="score-num"><%=lastScore!=null?lastScore+"/100":"&mdash;"%></div>
                        <div class="score-lbl">Circularity Score</div>
                    </div>
                    <div class="score-box">
                        <div class="score-num" style="color:var(--blue);"><%=lastCo2!=null?String.format("%.2f",lastCo2)+"kg":"&mdash;"%></div>
                        <div class="score-lbl">CO&#8322; Saved</div>
                    </div>
                    <div class="score-box">
                        <div class="score-num" style="color:var(--amber);"><%=lastItems!=null?lastItems.size():"&mdash;"%></div>
                        <div class="score-lbl">Items</div>
                    </div>
                </div>
                <div class="bar-label"><span>Score progress</span><span style="font-weight:700;color:var(--fg);font-family:'DM Mono',monospace;"><%=lastScore!=null?lastScore+" / 100":"&mdash;"%></span></div>
                <div class="bar-wrap"><div class="bar-fill" style="width:<%=scoreVal%>%;background:<%=scoreColor%>;"></div></div>
                <div class="bar-legs"><span>0 &mdash; Poor</span><span>50 &mdash; Average</span><span>100 &mdash; Excellent</span></div>
            </div>
        </div>
        <div class="card">
            <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-chart-pie"></i></div> Session CO&#8322; Analysis</div>
            <div class="card-body">
                <%if(lastCo2!=null&&lastItems!=null){%>
                <div class="gauge-container">
                    <svg class="gauge-svg" viewBox="0 0 120 120">
                        <defs><linearGradient id="gaugeGrad2" x1="0%" y1="0%" x2="100%" y2="100%">
                            <stop offset="0%" stop-color="#0d9668"/><stop offset="100%" stop-color="#6ee7b7"/>
                        </linearGradient></defs>
                        <circle class="gauge-bg" cx="60" cy="60" r="55"/>
                        <circle cx="60" cy="60" r="55" fill="none" stroke="url(#gaugeGrad2)" stroke-width="10" stroke-linecap="round"
                            stroke-dasharray="<%=String.format("%.2f",gCirc)%>" stroke-dashoffset="<%=String.format("%.2f",gOff)%>"
                            style="transform:rotate(-90deg);transform-origin:center;"/>
                        <text class="gauge-center-text" x="60" y="57" text-anchor="middle"><%=String.format("%.2f",lastCo2)%></text>
                        <text class="gauge-center-label" x="60" y="70" text-anchor="middle">kg CO&#8322;</text>
                    </svg>
                    <div class="gauge-details">
                        <div><div class="gauge-detail-label">Total Items</div><div class="gauge-detail-value"><%=lastItems.size()%></div></div>
                        <div><div class="gauge-detail-label">Avg Score</div><div class="gauge-detail-value warm"><%=lastScore%> / 100</div></div>
                    </div>
                </div>
                <%}else{%>
                <div class="empty" style="padding:40px 20px;"><div class="empty-icon"><i class="fa-solid fa-chart-pie"></i></div><strong>No session yet</strong><p>Submit from Log Waste tab</p></div>
                <%}%>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-lightbulb"></i></div> Item-wise Recommendations</div>
        <div class="table-wrap">
            <table>
                <thead><tr><th>Item</th><th>Category</th><th>Weight</th><th>Recommended Action</th><th>CO&#8322; Saved</th><th>Score</th></tr></thead>
                <tbody>
                    <%if(lastItems!=null&&!lastItems.isEmpty()){
                        for(com.waste.model.WasteItem item:lastItems){
                            String cat=item.getCategory();
                            String ibc = "Organic".equals(cat) ? "bg" : "Metal".equals(cat) ? "ba" : "E-Waste".equals(cat) ? "br" : "Textile".equals(cat) ? "ba" : "bb";
                    %>
                    <tr>
                        <td><strong><%=item.getName()%></strong></td>
                        <td><span class="badge <%=ibc%>"><%=cat%></span></td>
                        <td style="font-family:'DM Mono',monospace;"><%=item.getWeight()%> kg</td>
                        <td><span class="badge <%=ibc%>"><%=item.getRecommendation()%></span></td>
                        <td style="font-family:'DM Mono',monospace;"><%=String.format("%.2f",item.getCO2())%> kg</td>
                        <td><strong><%=item.getScore()%></strong> / 100</td>
                    </tr>
                    <%}}else{%>
                    <tr><td colspan="6"><div class="empty"><div class="empty-icon"><i class="fa-solid fa-chart-pie"></i></div><strong>No results yet</strong><p>Submit a session from the Log Waste tab</p></div></td></tr>
                    <%}%>
                </tbody>
            </table>
        </div>
    </div>
    <button class="btn btn-back" onclick="showTab('log')" style="margin-bottom:24px;"><i class="fa-solid fa-arrow-left"></i> Back to Log Waste</button>
</div><%-- end panel-results --%>


<!-- ════ PANEL 3 — HISTORY ════ -->
<div class="panel" id="panel-history">
    <div class="card">
        <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-clock-rotate-left"></i></div> Session History (MySQL)</div>
        <div class="card-body">
            <%if(sessions==null||sessions.isEmpty()){%>
            <div class="empty">
                <div class="empty-icon"><i class="fa-solid fa-clock-rotate-left"></i></div>
                <strong>No sessions recorded yet</strong>
                <p><a href="SessionServlet" style="color:var(--accent);font-weight:600;text-decoration:none;">Load from database <i class="fa-solid fa-arrow-right" style="font-size:10px;"></i></a></p>
            </div>
            <%}else{
                for(Map<String,Object> s:sessions){
                    int sc=((Number)s.get("circularity_score")).intValue();
                    double co2v=((Number)s.get("co2_saved")).doubleValue();
                    String col=sc>=75?"#10b981":sc>=55?"#d97706":"#dc2626";
                    int sid=((Number)s.get("session_id")).intValue();
                    @SuppressWarnings("unchecked")
                    List<Map<String,Object>> sitems=(List<Map<String,Object>>)s.get("items");
                    String grade=sc>=85?"A":sc>=70?"B":sc>=55?"C":"D";
            %>
            <div class="hist-row" id="hist-row-<%=sid%>" onclick="toggleSession(<%=sid%>)">
                <div>
                    <div class="hist-title">Session #<%=sid%></div>
                    <div class="hist-meta"><%=s.get("session_date")%> &nbsp;&middot;&nbsp; <%=s.get("total_items")%> items &nbsp;&middot;&nbsp; CO&#8322; <%=String.format("%.2f",co2v)%> kg</div>
                </div>
                <div style="display:flex;align-items:center;gap:14px;">
                    <div style="text-align:right;">
                        <div class="hist-score" style="color:<%=col%>"><%=sc%></div>
                        <div style="font-size:clamp(9px,0.6vw,11px);color:var(--fg-muted);font-weight:600;">/ 100 &nbsp; Grade <%=grade%></div>
                    </div>
                    <span class="arrow" id="arrow-<%=sid%>">&#9654;</span>
                </div>
            </div>
            <div class="session-detail" id="session-detail-<%=sid%>">
                <div class="score-grid" style="margin-bottom:12px;">
                    <div class="score-box"><div class="score-num" style="color:<%=col%>"><%=sc%><span style="font-size:14px;">/100</span></div><div class="score-lbl">Score (<%=grade%>)</div></div>
                    <div class="score-box"><div class="score-num" style="color:var(--blue);font-size:clamp(16px,1.4vw,20px);"><%=String.format("%.2f",co2v)%> kg</div><div class="score-lbl">CO&#8322; Saved</div></div>
                    <div class="score-box"><div class="score-num" style="color:var(--amber);"><%=s.get("total_items")%></div><div class="score-lbl">Items</div></div>
                </div>
                <div class="bar-label" style="margin-bottom:3px;"><span>Score progress</span><span style="font-weight:700;font-family:'DM Mono',monospace;"><%=sc%> / 100</span></div>
                <div class="bar-wrap" style="margin-bottom:5px;"><div class="bar-fill" style="width:<%=sc%>%;background:<%=col%>;"></div></div>
                <div class="bar-legs" style="margin-bottom:14px;"><span>0 &mdash; Poor</span><span>50 &mdash; Average</span><span>100 &mdash; Excellent</span></div>
                <div class="table-wrap" style="border-radius:var(--radius-sm);overflow:hidden;border:1px solid rgba(16,185,129,0.18);">
                    <table>
                        <thead><tr><th>Item</th><th>Category</th><th>Weight</th><th>Action</th><th>CO&#8322; Saved</th><th>Score</th></tr></thead>
                        <tbody>
                        <%if(sitems!=null&&!sitems.isEmpty()){
                            for(Map<String,Object> it:sitems){
                                String c2=(String)it.get("category");
                                double w2=((Number)it.get("weight")).doubleValue();
                                double ic2 = "Organic".equals(c2)?0.5*w2:"Plastic".equals(c2)?1.2*w2:"Metal".equals(c2)?2.1*w2:"Paper".equals(c2)?0.8*w2:"Glass".equals(c2)?1.5*w2:"Textile".equals(c2)?0.9*w2:"E-Waste".equals(c2)?3.5*w2:0;
                                int is2 = "Organic".equals(c2)?90:"Metal".equals(c2)?85:"Paper".equals(c2)?75:"Glass".equals(c2)?80:"Textile".equals(c2)?78:"E-Waste".equals(c2)?75:70;
                                String ib2 = "Organic".equals(c2) ? "bg" : "Metal".equals(c2) ? "ba" : "E-Waste".equals(c2) ? "br" : "Textile".equals(c2) ? "ba" : "bb";
                        %>
                        <tr>
                            <td><strong><%=it.get("item_name")%></strong></td>
                            <td><span class="badge <%=ib2%>"><%=c2%></span></td>
                            <td style="font-family:'DM Mono',monospace;"><%=w2%> kg</td>
                            <td><%=it.get("recommended_action")%></td>
                            <td style="font-family:'DM Mono',monospace;"><%=String.format("%.2f",ic2)%> kg</td>
                            <td><strong><%=is2%></strong>/100</td>
                        </tr>
                        <%}}else{%>
                        <tr><td colspan="6" style="text-align:center;color:var(--fg-muted);padding:14px;">No items found.</td></tr>
                        <%}%>
                        </tbody>
                    </table>
                </div>
            </div>
            <%}}%>
        </div>
    </div>
</div><%-- end panel-history --%>


<!-- ════ PANEL 4 — CATEGORIES ════ -->
<div class="panel" id="panel-categories">
    <div class="card">
        <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-recycle"></i></div> Waste Category Reference</div>
        <div class="table-wrap">
            <table>
                <thead><tr><th>Category</th><th>Examples</th><th>Recommended Action</th><th>CO&#8322; Factor / kg</th><th>Recyclability</th><th>Score</th></tr></thead>
                <tbody>
                    <tr><td><span class="badge bg">🌿 Organic</span></td><td style="color:var(--fg-muted);">Food scraps, garden waste, leaves</td><td>Compost</td><td style="font-family:'DM Mono',monospace;">0.50 kg</td><td style="color:var(--accent);font-weight:700;">85%</td><td><strong style="color:var(--accent);">90/100</strong></td></tr>
                    <tr><td><span class="badge bb">🧴 Plastic</span></td><td style="color:var(--fg-muted);">Bottles, bags, containers</td><td>Recycle</td><td style="font-family:'DM Mono',monospace;">1.20 kg</td><td style="color:var(--amber);font-weight:700;">75%</td><td><strong style="color:var(--amber);">70/100</strong></td></tr>
                    <tr><td><span class="badge ba">⚙️ Metal</span></td><td style="color:var(--fg-muted);">Cans, wires, scrap metal</td><td>Metal Recycling</td><td style="font-family:'DM Mono',monospace;">2.10 kg</td><td style="color:var(--accent);font-weight:700;">98%</td><td><strong style="color:var(--accent);">85/100</strong></td></tr>
                    <tr><td><span class="badge bb">📄 Paper</span></td><td style="color:var(--fg-muted);">Newspaper, cardboard, office paper</td><td>Paper Recycling</td><td style="font-family:'DM Mono',monospace;">0.80 kg</td><td style="color:var(--accent);font-weight:700;">90%</td><td><strong style="color:var(--accent);">75/100</strong></td></tr>
                    <tr><td><span class="badge br">💻 E-Waste</span></td><td style="color:var(--fg-muted);">Phones, batteries, PCBs, monitors</td><td>Responsible Disposal</td><td style="font-family:'DM Mono',monospace;">3.50 kg</td><td style="color:var(--danger);font-weight:700;">60%</td><td><strong style="color:var(--accent);">75/100</strong></td></tr>
                    <tr><td><span class="badge bb">🪟 Glass</span></td><td style="color:var(--fg-muted);">Bottles, jars, window glass</td><td>Glass Recycling</td><td style="font-family:'DM Mono',monospace;">1.50 kg</td><td style="color:var(--accent);font-weight:700;">80%</td><td><strong style="color:var(--accent);">80/100</strong></td></tr>
                    <tr><td><span class="badge ba">👕 Textile</span></td><td style="color:var(--fg-muted);">Clothes, fabric, rags, curtains</td><td>Donate / Upcycle</td><td style="font-family:'DM Mono',monospace;">0.90 kg</td><td style="color:var(--amber);font-weight:700;">70%</td><td><strong style="color:var(--amber);">78/100</strong></td></tr>
                </tbody>
            </table>
        </div>
    </div>
</div><%-- end panel-categories --%>


<!-- ════ PANEL 5 — ABOUT ════ -->
<div class="panel" id="panel-about">
    <div class="info-grid">
        <div class="info-card"><span class="info-icon"><i class="fa-solid fa-mug-hot"></i></span><div class="info-title">Backend</div><div class="info-desc">Java JDK 11+, Apache Tomcat 9, Servlets &amp; JSP, MySQL 8.0 via JDBC.</div></div>
        <div class="info-card"><span class="info-icon"><i class="fa-solid fa-dna"></i></span><div class="info-title">OOP Hierarchy</div><div class="info-desc">Abstract WasteItem &rarr; OrganicWaste, PlasticWaste, MetalWaste, PaperWaste, EWaste.</div></div>
        <div class="info-card"><span class="info-icon"><i class="fa-solid fa-bolt"></i></span><div class="info-title">Multithreading</div><div class="info-desc">CircularityScorer + CO2Calculator run concurrently using Thread / Runnable with join().</div></div>
        <div class="info-card"><span class="info-icon"><i class="fa-solid fa-database"></i></span><div class="info-title">Persistence</div><div class="info-desc">Sessions &amp; items written to MySQL via JDBC. CSV export via FileWriter + BufferedWriter.</div></div>
        <div class="info-card"><span class="info-icon"><i class="fa-solid fa-shield-halved"></i></span><div class="info-title">Exception Handling</div><div class="info-desc">Custom InvalidWasteException, specific catch blocks for SQLException &amp; NumberFormatException.</div></div>
        <div class="info-card"><span class="info-icon"><i class="fa-solid fa-flask"></i></span><div class="info-title">Collections &amp; Generics</div><div class="info-desc">ArrayList&lt;WasteItem&gt; for item lists. HashMap&lt;String,String&gt; for recommendation mappings.</div></div>
    </div>
    <div class="card">
        <div class="card-head"><div class="card-head-icon"><i class="fa-solid fa-wand-magic-sparkles"></i></div> Further Work</div>
        <div class="card-body">
            <ul style="padding-left:18px;font-size:clamp(12px,0.85vw,14px);color:var(--fg-muted);line-height:2.4;">
                <li>Municipal waste facility API integration for location-based recycling suggestions</li>
                <li>ML image recognition to auto-classify waste from a photo</li>
                <li>Android / Java mobile app for on-the-go waste logging</li>
                <li>Gamification &mdash; leaderboard and badges for high circularity scores</li>
                <li>Bulk CSV / Excel import for industrial use cases</li>
                <li>Carbon credit tracking module for sustainability reporting</li>
            </ul>
        </div>
    </div>
</div><%-- end panel-about --%>

</div><%-- end container --%>
</div><%-- end app-wrapper --%>
</body>
</html>
