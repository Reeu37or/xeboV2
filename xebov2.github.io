<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>xeboV2 — Roblox Executor</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=Space+Mono:ital,wght@0,400;0,700;1,400&family=Bebas+Neue&display=swap" rel="stylesheet">
<style>
/* ============================================================
   XEBOV2 — FULL SITE CSS
   ============================================================ */

:root {
  --black: #000000;
  --white: #ffffff;
  --grey-900: #0a0a0a;
  --grey-800: #111111;
  --grey-700: #1a1a1a;
  --grey-600: #222222;
  --grey-500: #333333;
  --grey-400: #555555;
  --grey-300: #888888;
  --grey-200: #bbbbbb;
  --grey-100: #e0e0e0;
  --accent: #ffffff;
  --font-display: 'Bebas Neue', sans-serif;
  --font-ui: 'Syne', sans-serif;
  --font-mono: 'Space Mono', monospace;
  --transition-fast: 0.15s cubic-bezier(0.4,0,0.2,1);
  --transition-med: 0.35s cubic-bezier(0.4,0,0.2,1);
  --transition-slow: 0.65s cubic-bezier(0.4,0,0.2,1);
  --transition-spring: 0.5s cubic-bezier(0.34,1.56,0.64,1);
}

*, *::before, *::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html {
  scroll-behavior: smooth;
  overflow-x: hidden;
}

body {
  background: var(--black);
  color: var(--white);
  font-family: var(--font-ui);
  overflow-x: hidden;
  cursor: none;
}

/* ============================================================
   CUSTOM CURSOR
   ============================================================ */

.cursor-dot {
  width: 8px;
  height: 8px;
  background: var(--white);
  border-radius: 50%;
  position: fixed;
  top: 0; left: 0;
  pointer-events: none;
  z-index: 99999;
  transform: translate(-50%, -50%);
  transition: width var(--transition-fast), height var(--transition-fast), background var(--transition-fast);
  mix-blend-mode: difference;
}

.cursor-ring {
  width: 36px;
  height: 36px;
  border: 1.5px solid rgba(255,255,255,0.6);
  border-radius: 50%;
  position: fixed;
  top: 0; left: 0;
  pointer-events: none;
  z-index: 99998;
  transform: translate(-50%, -50%);
  transition: width var(--transition-med), height var(--transition-med), border-color var(--transition-med);
  mix-blend-mode: difference;
}

.cursor-dot.hover { width: 12px; height: 12px; background: var(--white); }
.cursor-ring.hover { width: 56px; height: 56px; border-color: rgba(255,255,255,1); }

/* ============================================================
   NOISE OVERLAY
   ============================================================ */

body::before {
  content: '';
  position: fixed;
  inset: 0;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 512 512' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='1'/%3E%3C/svg%3E");
  opacity: 0.03;
  pointer-events: none;
  z-index: 9997;
}

/* ============================================================
   LOADER
   ============================================================ */

#loader {
  position: fixed;
  inset: 0;
  background: var(--black);
  z-index: 10000;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 32px;
  transition: opacity 0.8s ease, visibility 0.8s ease;
}

#loader.hide {
  opacity: 0;
  visibility: hidden;
  pointer-events: none;
}

.loader-logo {
  font-family: var(--font-display);
  font-size: clamp(60px, 12vw, 120px);
  letter-spacing: 0.12em;
  color: var(--white);
  animation: loader-pulse 1.2s ease-in-out infinite alternate;
}

@keyframes loader-pulse {
  from { opacity: 0.2; transform: scale(0.97); }
  to { opacity: 1; transform: scale(1); }
}

.loader-bar-wrap {
  width: 280px;
  height: 2px;
  background: var(--grey-700);
  border-radius: 2px;
  overflow: hidden;
}

.loader-bar {
  height: 100%;
  background: var(--white);
  width: 0%;
  border-radius: 2px;
  animation: loader-fill 2s cubic-bezier(0.4,0,0.2,1) forwards;
}

@keyframes loader-fill {
  0% { width: 0%; }
  40% { width: 45%; }
  70% { width: 72%; }
  100% { width: 100%; }
}

.loader-text {
  font-family: var(--font-mono);
  font-size: 11px;
  color: var(--grey-400);
  letter-spacing: 0.2em;
  text-transform: uppercase;
  animation: loader-blink 0.8s step-end infinite;
}

@keyframes loader-blink {
  50% { opacity: 0; }
}

/* ============================================================
   NAVBAR
   ============================================================ */

#navbar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 1000;
  padding: 20px 48px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: transparent;
  transition: background var(--transition-med), padding var(--transition-med), backdrop-filter var(--transition-med);
}

#navbar.scrolled {
  background: rgba(0,0,0,0.85);
  backdrop-filter: blur(24px);
  -webkit-backdrop-filter: blur(24px);
  padding: 14px 48px;
  border-bottom: 1px solid rgba(255,255,255,0.06);
}

.nav-logo {
  font-family: var(--font-display);
  font-size: 28px;
  letter-spacing: 0.15em;
  color: var(--white);
  text-decoration: none;
  position: relative;
  transition: color var(--transition-fast);
}

.nav-logo::after {
  content: 'V2';
  font-size: 11px;
  font-family: var(--font-mono);
  color: var(--grey-400);
  position: absolute;
  top: -2px;
  right: -22px;
  letter-spacing: 0.05em;
}

.nav-links {
  display: flex;
  align-items: center;
  gap: 40px;
  list-style: none;
}

.nav-links a {
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--grey-300);
  text-decoration: none;
  position: relative;
  transition: color var(--transition-fast);
}

.nav-links a::after {
  content: '';
  position: absolute;
  bottom: -4px;
  left: 0;
  width: 0;
  height: 1px;
  background: var(--white);
  transition: width var(--transition-med);
}

.nav-links a:hover { color: var(--white); }
.nav-links a:hover::after { width: 100%; }

.nav-cta {
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--black) !important;
  background: var(--white);
  padding: 10px 24px;
  border-radius: 2px;
  text-decoration: none;
  transition: background var(--transition-fast), color var(--transition-fast), transform var(--transition-spring) !important;
}

.nav-cta:hover {
  background: var(--grey-200) !important;
  transform: scale(1.04) !important;
}

.nav-cta::after { display: none !important; }

.hamburger {
  display: none;
  flex-direction: column;
  gap: 5px;
  cursor: pointer;
  padding: 6px;
}

.hamburger span {
  display: block;
  width: 24px;
  height: 1.5px;
  background: var(--white);
  transition: transform var(--transition-med), opacity var(--transition-med);
}

/* ============================================================
   HERO SECTION
   ============================================================ */

#hero {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: flex-start;
  padding: 0 48px;
  position: relative;
  overflow: hidden;
}

.hero-grid-bg {
  position: absolute;
  inset: 0;
  background-image:
    linear-gradient(rgba(255,255,255,0.03) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255,255,255,0.03) 1px, transparent 1px);
  background-size: 80px 80px;
  animation: grid-drift 20s linear infinite;
}

@keyframes grid-drift {
  from { transform: translate(0,0); }
  to { transform: translate(80px, 80px); }
}

.hero-glow {
  position: absolute;
  width: 600px;
  height: 600px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(255,255,255,0.05) 0%, transparent 70%);
  top: -100px;
  right: -100px;
  pointer-events: none;
  animation: glow-float 8s ease-in-out infinite alternate;
}

@keyframes glow-float {
  from { transform: translate(0,0) scale(1); }
  to { transform: translate(-40px, 40px) scale(1.1); }
}

.hero-eyebrow {
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.3em;
  text-transform: uppercase;
  color: var(--grey-400);
  margin-bottom: 24px;
  opacity: 0;
  transform: translateY(20px);
  animation: fade-up 0.8s ease forwards 0.3s;
  display: flex;
  align-items: center;
  gap: 12px;
}

.hero-eyebrow::before {
  content: '';
  display: block;
  width: 32px;
  height: 1px;
  background: var(--grey-600);
}

.hero-title {
  font-family: var(--font-display);
  font-size: clamp(80px, 15vw, 200px);
  line-height: 0.9;
  letter-spacing: 0.04em;
  color: var(--white);
  position: relative;
  opacity: 0;
  transform: translateY(40px);
  animation: fade-up 0.9s ease forwards 0.5s;
  user-select: none;
}

.hero-title-sub {
  display: block;
  font-family: var(--font-display);
  font-size: clamp(40px, 7vw, 90px);
  color: transparent;
  -webkit-text-stroke: 1px rgba(255,255,255,0.25);
  letter-spacing: 0.08em;
  margin-top: 8px;
}

.hero-desc {
  max-width: 520px;
  font-size: 15px;
  line-height: 1.75;
  color: var(--grey-300);
  margin-top: 32px;
  opacity: 0;
  transform: translateY(20px);
  animation: fade-up 0.8s ease forwards 0.7s;
}

.hero-actions {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-top: 48px;
  opacity: 0;
  transform: translateY(20px);
  animation: fade-up 0.8s ease forwards 0.9s;
  flex-wrap: wrap;
}

.btn-primary {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  background: var(--white);
  color: var(--black);
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  padding: 18px 40px;
  border-radius: 2px;
  text-decoration: none;
  border: none;
  cursor: none;
  position: relative;
  overflow: hidden;
  transition: transform var(--transition-spring), box-shadow var(--transition-med);
}

.btn-primary::before {
  content: '';
  position: absolute;
  inset: 0;
  background: var(--grey-200);
  transform: translateX(-105%);
  transition: transform var(--transition-med);
}

.btn-primary:hover::before { transform: translateX(0); }
.btn-primary:hover {
  transform: translateY(-3px);
  box-shadow: 0 20px 60px rgba(255,255,255,0.15);
}

.btn-primary span { position: relative; z-index: 1; }

.btn-secondary {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  background: transparent;
  color: var(--grey-300);
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  padding: 18px 40px;
  border-radius: 2px;
  text-decoration: none;
  border: 1px solid var(--grey-700);
  cursor: none;
  transition: color var(--transition-fast), border-color var(--transition-fast), transform var(--transition-spring);
}

.btn-secondary:hover {
  color: var(--white);
  border-color: var(--grey-400);
  transform: translateY(-3px);
}

.hero-scroll-hint {
  position: absolute;
  bottom: 40px;
  left: 48px;
  display: flex;
  align-items: center;
  gap: 12px;
  opacity: 0;
  animation: fade-up 0.8s ease forwards 1.2s;
}

.scroll-line {
  width: 40px;
  height: 1px;
  background: var(--grey-600);
  position: relative;
  overflow: hidden;
}

.scroll-line::after {
  content: '';
  position: absolute;
  top: 0; left: -100%;
  width: 100%;
  height: 100%;
  background: var(--white);
  animation: scroll-sweep 2s ease-in-out infinite;
}

@keyframes scroll-sweep {
  0% { left: -100%; }
  50%, 100% { left: 100%; }
}

.scroll-hint-text {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--grey-500);
}

.hero-version-badge {
  position: absolute;
  top: 100px;
  right: 48px;
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 8px;
  opacity: 0;
  animation: fade-in 1s ease forwards 1.1s;
}

.version-label {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.25em;
  text-transform: uppercase;
  color: var(--grey-500);
}

.version-number {
  font-family: var(--font-display);
  font-size: 64px;
  color: transparent;
  -webkit-text-stroke: 1px rgba(255,255,255,0.12);
  letter-spacing: 0.05em;
  line-height: 1;
}

@keyframes fade-up {
  to { opacity: 1; transform: translateY(0); }
}

@keyframes fade-in {
  to { opacity: 1; }
}

/* ============================================================
   SECTION COMMONS
   ============================================================ */

section {
  padding: 120px 48px;
  position: relative;
}

.section-label {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.3em;
  text-transform: uppercase;
  color: var(--grey-500);
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 24px;
}

.section-label::before {
  content: '';
  display: block;
  width: 24px;
  height: 1px;
  background: var(--grey-600);
}

.section-title {
  font-family: var(--font-display);
  font-size: clamp(40px, 6vw, 80px);
  letter-spacing: 0.05em;
  line-height: 1;
  color: var(--white);
  margin-bottom: 16px;
}

.section-sub {
  font-size: 15px;
  color: var(--grey-300);
  line-height: 1.75;
  max-width: 560px;
}

/* Reveal animations */
.reveal {
  opacity: 0;
  transform: translateY(40px);
  transition: opacity 0.8s ease, transform 0.8s ease;
}

.reveal.visible {
  opacity: 1;
  transform: translateY(0);
}

.reveal-delay-1 { transition-delay: 0.1s; }
.reveal-delay-2 { transition-delay: 0.2s; }
.reveal-delay-3 { transition-delay: 0.3s; }
.reveal-delay-4 { transition-delay: 0.4s; }
.reveal-delay-5 { transition-delay: 0.5s; }
.reveal-delay-6 { transition-delay: 0.6s; }

/* ============================================================
   STATS BAR
   ============================================================ */

#stats {
  padding: 48px;
  border-top: 1px solid var(--grey-800);
  border-bottom: 1px solid var(--grey-800);
  background: var(--grey-900);
}

.stats-inner {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 0;
}

.stat-item {
  padding: 32px 40px;
  border-right: 1px solid var(--grey-800);
  transition: background var(--transition-med);
}

.stat-item:last-child { border-right: none; }
.stat-item:hover { background: rgba(255,255,255,0.02); }

.stat-number {
  font-family: var(--font-display);
  font-size: clamp(36px, 4vw, 56px);
  color: var(--white);
  line-height: 1;
  letter-spacing: 0.02em;
  margin-bottom: 8px;
}

.stat-label {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--grey-400);
}

.counter {
  display: inline-block;
}

/* ============================================================
   FEATURES SECTION
   ============================================================ */

#features {
  background: var(--black);
}

.features-header {
  max-width: 640px;
  margin-bottom: 80px;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1px;
  background: var(--grey-800);
  border: 1px solid var(--grey-800);
}

.feature-card {
  background: var(--black);
  padding: 48px 40px;
  position: relative;
  overflow: hidden;
  transition: background var(--transition-med);
  cursor: none;
}

.feature-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at var(--mx,50%) var(--my,50%), rgba(255,255,255,0.04) 0%, transparent 60%);
  opacity: 0;
  transition: opacity var(--transition-med);
}

.feature-card:hover::before { opacity: 1; }
.feature-card:hover { background: var(--grey-900); }

.feature-icon {
  width: 48px;
  height: 48px;
  margin-bottom: 28px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.feature-icon svg {
  width: 32px;
  height: 32px;
  stroke: var(--grey-300);
  fill: none;
  stroke-width: 1.5;
  stroke-linecap: round;
  stroke-linejoin: round;
  transition: stroke var(--transition-fast);
}

.feature-card:hover .feature-icon svg { stroke: var(--white); }

.feature-title {
  font-family: var(--font-ui);
  font-weight: 700;
  font-size: 17px;
  color: var(--white);
  margin-bottom: 12px;
  letter-spacing: -0.01em;
}

.feature-desc {
  font-size: 13px;
  line-height: 1.8;
  color: var(--grey-400);
}

.feature-num {
  position: absolute;
  top: 20px;
  right: 24px;
  font-family: var(--font-display);
  font-size: 80px;
  color: transparent;
  -webkit-text-stroke: 1px rgba(255,255,255,0.05);
  line-height: 1;
  pointer-events: none;
  user-select: none;
}

/* ============================================================
   DEMO / SCRIPT MENU SECTION
   ============================================================ */

#demo {
  background: var(--grey-900);
  border-top: 1px solid var(--grey-800);
  border-bottom: 1px solid var(--grey-800);
}

.demo-inner {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 80px;
  align-items: start;
}

.demo-info { }

.demo-menu-frame {
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  border-radius: 4px;
  overflow: hidden;
  box-shadow: 0 40px 100px rgba(0,0,0,0.6);
}

.demo-menu-bar {
  background: var(--grey-700);
  padding: 10px 16px;
  display: flex;
  align-items: center;
  gap: 8px;
  border-bottom: 1px solid var(--grey-600);
}

.dmb-dot {
  width: 10px;
  height: 10px;
  border-radius: 50%;
}

.dmb-dot.red { background: #ff5f57; }
.dmb-dot.yellow { background: #ffbd2e; }
.dmb-dot.green { background: #28c941; }

.dmb-title {
  font-family: var(--font-mono);
  font-size: 11px;
  color: var(--grey-400);
  letter-spacing: 0.1em;
  margin-left: 8px;
}

.demo-menu-body {
  display: flex;
  height: 440px;
}

.demo-sidebar {
  width: 160px;
  background: var(--grey-800);
  border-right: 1px solid var(--grey-700);
  padding: 16px 0;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.demo-nav-item {
  padding: 10px 16px;
  font-family: var(--font-mono);
  font-size: 11px;
  color: var(--grey-400);
  letter-spacing: 0.05em;
  cursor: none;
  display: flex;
  align-items: center;
  gap: 10px;
  transition: background var(--transition-fast), color var(--transition-fast);
  border-left: 2px solid transparent;
  user-select: none;
}

.demo-nav-item svg {
  width: 14px;
  height: 14px;
  stroke: currentColor;
  fill: none;
  stroke-width: 1.5;
  flex-shrink: 0;
}

.demo-nav-item.active, .demo-nav-item:hover {
  background: rgba(255,255,255,0.05);
  color: var(--white);
  border-left-color: var(--white);
}

.demo-content-area {
  flex: 1;
  background: var(--grey-900);
  padding: 20px;
  overflow-y: auto;
  scrollbar-width: thin;
  scrollbar-color: var(--grey-700) transparent;
}

.demo-content-area::-webkit-scrollbar { width: 4px; }
.demo-content-area::-webkit-scrollbar-track { background: transparent; }
.demo-content-area::-webkit-scrollbar-thumb { background: var(--grey-700); border-radius: 4px; }

.demo-panel {
  display: none;
  animation: panel-fade 0.3s ease;
}

.demo-panel.active { display: block; }

@keyframes panel-fade {
  from { opacity: 0; transform: translateX(8px); }
  to { opacity: 1; transform: translateX(0); }
}

.demo-panel-title {
  font-family: var(--font-ui);
  font-weight: 700;
  font-size: 13px;
  color: var(--white);
  letter-spacing: 0.05em;
  margin-bottom: 16px;
  text-transform: uppercase;
}

.script-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 8px;
}

.script-btn {
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  border-radius: 3px;
  padding: 12px 14px;
  font-family: var(--font-mono);
  font-size: 10px;
  color: var(--grey-300);
  cursor: none;
  transition: all var(--transition-fast);
  text-align: left;
  display: flex;
  align-items: center;
  gap: 8px;
  letter-spacing: 0.05em;
}

.script-btn svg {
  width: 13px;
  height: 13px;
  stroke: currentColor;
  fill: none;
  stroke-width: 1.5;
  flex-shrink: 0;
}

.script-btn:hover {
  background: rgba(255,255,255,0.07);
  color: var(--white);
  border-color: var(--grey-500);
  transform: translateY(-1px);
}

.script-btn.active-btn {
  background: rgba(255,255,255,0.1);
  color: var(--white);
  border-color: rgba(255,255,255,0.3);
}

.demo-execute-bar {
  display: flex;
  gap: 8px;
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px solid var(--grey-700);
}

.execute-input {
  flex: 1;
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  border-radius: 3px;
  padding: 8px 12px;
  font-family: var(--font-mono);
  font-size: 10px;
  color: var(--white);
  outline: none;
  transition: border-color var(--transition-fast);
}

.execute-input:focus { border-color: var(--grey-500); }
.execute-input::placeholder { color: var(--grey-600); }

.execute-btn {
  background: var(--white);
  color: var(--black);
  border: none;
  border-radius: 3px;
  padding: 8px 16px;
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.1em;
  cursor: none;
  transition: background var(--transition-fast), transform var(--transition-spring);
}

.execute-btn:hover {
  background: var(--grey-200);
  transform: scale(1.04);
}

.console-log {
  background: var(--black);
  border: 1px solid var(--grey-800);
  border-radius: 3px;
  padding: 10px 12px;
  font-family: var(--font-mono);
  font-size: 10px;
  color: var(--grey-400);
  max-height: 80px;
  overflow-y: auto;
  margin-top: 8px;
  scrollbar-width: thin;
  scrollbar-color: var(--grey-700) transparent;
  line-height: 1.6;
}

.console-line { margin: 1px 0; }
.console-line.success { color: #7fff7f; }
.console-line.error { color: #ff7f7f; }
.console-line.info { color: var(--grey-300); }

/* Settings / toggle rows */
.setting-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 0;
  border-bottom: 1px solid rgba(255,255,255,0.04);
}

.setting-row:last-child { border-bottom: none; }

.setting-label {
  font-family: var(--font-mono);
  font-size: 11px;
  color: var(--grey-300);
  letter-spacing: 0.05em;
}

.toggle {
  width: 36px;
  height: 20px;
  background: var(--grey-700);
  border-radius: 10px;
  position: relative;
  cursor: none;
  transition: background var(--transition-fast);
}

.toggle::after {
  content: '';
  position: absolute;
  width: 14px;
  height: 14px;
  background: var(--grey-400);
  border-radius: 50%;
  top: 3px;
  left: 3px;
  transition: transform var(--transition-med), background var(--transition-fast);
}

.toggle.on {
  background: rgba(255,255,255,0.15);
}

.toggle.on::after {
  transform: translateX(16px);
  background: var(--white);
}

.esp-box {
  display: inline-block;
  border: 1px solid;
  border-radius: 2px;
  padding: 2px 6px;
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.05em;
}

.esp-box.red-box { border-color: #ff5f57; color: #ff5f57; }
.esp-box.white-box { border-color: var(--grey-300); color: var(--grey-300); }

/* ============================================================
   DOWNLOAD SECTION
   ============================================================ */

#download {
  background: var(--black);
  overflow: hidden;
  position: relative;
}

.download-bg-text {
  position: absolute;
  bottom: -20px;
  left: -20px;
  font-family: var(--font-display);
  font-size: clamp(120px, 20vw, 280px);
  color: transparent;
  -webkit-text-stroke: 1px rgba(255,255,255,0.04);
  letter-spacing: 0.05em;
  pointer-events: none;
  user-select: none;
  white-space: nowrap;
}

.download-inner {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 80px;
  align-items: center;
  position: relative;
  z-index: 1;
}

.download-title {
  font-family: var(--font-display);
  font-size: clamp(60px, 8vw, 110px);
  line-height: 0.9;
  letter-spacing: 0.04em;
  color: var(--white);
  margin-bottom: 24px;
}

.download-desc {
  font-size: 15px;
  color: var(--grey-300);
  line-height: 1.75;
  margin-bottom: 48px;
}

.download-card {
  background: var(--grey-900);
  border: 1px solid var(--grey-800);
  border-radius: 4px;
  padding: 40px;
  position: relative;
  overflow: hidden;
  transition: border-color var(--transition-med), box-shadow var(--transition-med);
}

.download-card::before {
  content: '';
  position: absolute;
  top: 0; left: 0; right: 0;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transform: translateX(-100%);
  transition: transform 0.8s ease;
}

.download-card:hover::before { transform: translateX(100%); }
.download-card:hover {
  border-color: var(--grey-600);
  box-shadow: 0 32px 80px rgba(0,0,0,0.5);
}

.download-card-title {
  font-family: var(--font-ui);
  font-weight: 700;
  font-size: 22px;
  color: var(--white);
  margin-bottom: 8px;
  letter-spacing: -0.01em;
}

.download-card-ver {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.2em;
  color: var(--grey-500);
  text-transform: uppercase;
  margin-bottom: 28px;
}

.download-specs {
  list-style: none;
  margin-bottom: 32px;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.download-specs li {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 13px;
  color: var(--grey-300);
}

.download-specs li svg {
  width: 16px;
  height: 16px;
  stroke: var(--grey-500);
  fill: none;
  stroke-width: 2;
  flex-shrink: 0;
}

.btn-download {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 14px;
  width: 100%;
  padding: 18px;
  background: var(--white);
  color: var(--black);
  font-family: var(--font-mono);
  font-size: 12px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  border: none;
  border-radius: 2px;
  cursor: none;
  position: relative;
  overflow: hidden;
  transition: transform var(--transition-spring), box-shadow var(--transition-med);
}

.btn-download::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(90deg, transparent, rgba(0,0,0,0.08), transparent);
  transform: translateX(-100%);
  transition: transform 0.6s ease;
}

.btn-download:hover::before { transform: translateX(100%); }
.btn-download:hover {
  transform: translateY(-3px);
  box-shadow: 0 20px 60px rgba(255,255,255,0.2);
}

.btn-download svg {
  width: 18px;
  height: 18px;
  stroke: var(--black);
  fill: none;
  stroke-width: 2;
}

.download-note {
  margin-top: 16px;
  font-family: var(--font-mono);
  font-size: 10px;
  color: var(--grey-600);
  text-align: center;
  letter-spacing: 0.1em;
}

/* ============================================================
   GALLERY SECTION
   ============================================================ */

#gallery {
  background: var(--grey-900);
  border-top: 1px solid var(--grey-800);
}

.gallery-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 48px;
  flex-wrap: wrap;
  gap: 20px;
}

.gallery-upload-btn {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  background: transparent;
  border: 1px solid var(--grey-700);
  color: var(--grey-300);
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.15em;
  text-transform: uppercase;
  padding: 12px 24px;
  border-radius: 2px;
  cursor: none;
  transition: all var(--transition-fast);
}

.gallery-upload-btn svg {
  width: 16px;
  height: 16px;
  stroke: currentColor;
  fill: none;
  stroke-width: 1.5;
}

.gallery-upload-btn:hover {
  color: var(--white);
  border-color: var(--grey-400);
  background: rgba(255,255,255,0.04);
}

#gallery-input { display: none; }

.gallery-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 16px;
  min-height: 200px;
}

.gallery-item {
  position: relative;
  aspect-ratio: 16/10;
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  border-radius: 3px;
  overflow: hidden;
  cursor: none;
  animation: gallery-appear 0.5s ease forwards;
}

@keyframes gallery-appear {
  from { opacity: 0; transform: scale(0.96) translateY(10px); }
  to { opacity: 1; transform: scale(1) translateY(0); }
}

.gallery-item img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
  transition: transform var(--transition-slow);
}

.gallery-item:hover img { transform: scale(1.06); }

.gallery-item-overlay {
  position: absolute;
  inset: 0;
  background: rgba(0,0,0,0.5);
  opacity: 0;
  transition: opacity var(--transition-med);
  display: flex;
  align-items: center;
  justify-content: center;
}

.gallery-item:hover .gallery-item-overlay { opacity: 1; }

.gallery-overlay-icon {
  width: 48px;
  height: 48px;
  border: 1.5px solid rgba(255,255,255,0.5);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform var(--transition-spring);
}

.gallery-item:hover .gallery-overlay-icon { transform: scale(1.1); }

.gallery-overlay-icon svg {
  width: 20px;
  height: 20px;
  stroke: var(--white);
  fill: none;
  stroke-width: 1.5;
}

.gallery-refresh-status {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-top: 24px;
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.15em;
  color: var(--grey-600);
  text-transform: uppercase;
}

.refresh-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: var(--grey-500);
  animation: refresh-pulse 3s ease infinite;
}

@keyframes refresh-pulse {
  0%, 100% { background: var(--grey-500); transform: scale(1); }
  50% { background: var(--white); transform: scale(1.3); }
}

.gallery-empty-state {
  grid-column: 1/-1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 80px 40px;
  border: 1px dashed var(--grey-700);
  border-radius: 3px;
  text-align: center;
  gap: 16px;
}

.gallery-empty-icon {
  width: 56px;
  height: 56px;
  border: 1px solid var(--grey-700);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.gallery-empty-icon svg {
  width: 24px;
  height: 24px;
  stroke: var(--grey-500);
  fill: none;
  stroke-width: 1.5;
}

.gallery-empty-title {
  font-family: var(--font-ui);
  font-weight: 700;
  font-size: 16px;
  color: var(--grey-400);
}

.gallery-empty-sub {
  font-size: 13px;
  color: var(--grey-600);
  max-width: 300px;
}

/* Lightbox */
#lightbox {
  position: fixed;
  inset: 0;
  background: rgba(0,0,0,0.95);
  z-index: 9000;
  display: flex;
  align-items: center;
  justify-content: center;
  opacity: 0;
  visibility: hidden;
  transition: opacity var(--transition-med), visibility var(--transition-med);
  backdrop-filter: blur(8px);
}

#lightbox.open {
  opacity: 1;
  visibility: visible;
}

.lightbox-img {
  max-width: 90vw;
  max-height: 85vh;
  object-fit: contain;
  border-radius: 2px;
  transform: scale(0.92);
  transition: transform var(--transition-spring);
}

#lightbox.open .lightbox-img { transform: scale(1); }

.lightbox-close {
  position: absolute;
  top: 32px;
  right: 32px;
  width: 44px;
  height: 44px;
  border: 1px solid var(--grey-700);
  border-radius: 50%;
  background: transparent;
  cursor: none;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: border-color var(--transition-fast), background var(--transition-fast), transform var(--transition-spring);
}

.lightbox-close:hover {
  border-color: var(--white);
  background: rgba(255,255,255,0.05);
  transform: rotate(90deg);
}

.lightbox-close svg {
  width: 18px;
  height: 18px;
  stroke: var(--white);
  fill: none;
  stroke-width: 1.5;
}

/* ============================================================
   HOW IT WORKS SECTION
   ============================================================ */

#how {
  background: var(--black);
  overflow: hidden;
}

.how-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 0;
  margin-top: 72px;
  position: relative;
}

.how-grid::before {
  content: '';
  position: absolute;
  top: 28px;
  left: 12.5%;
  right: 12.5%;
  height: 1px;
  background: var(--grey-800);
  z-index: 0;
}

.how-step {
  padding: 0 32px 0 0;
  position: relative;
  z-index: 1;
}

.how-step-num {
  width: 56px;
  height: 56px;
  border: 1px solid var(--grey-700);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: var(--font-display);
  font-size: 24px;
  color: var(--white);
  margin-bottom: 28px;
  background: var(--black);
  transition: border-color var(--transition-med), background var(--transition-med);
}

.how-step:hover .how-step-num {
  border-color: var(--white);
  background: var(--grey-900);
}

.how-step-title {
  font-family: var(--font-ui);
  font-weight: 700;
  font-size: 16px;
  color: var(--white);
  margin-bottom: 10px;
}

.how-step-desc {
  font-size: 13px;
  color: var(--grey-400);
  line-height: 1.75;
}

/* ============================================================
   MARQUEE
   ============================================================ */

.marquee-wrap {
  overflow: hidden;
  padding: 28px 0;
  border-top: 1px solid var(--grey-800);
  border-bottom: 1px solid var(--grey-800);
  background: var(--grey-900);
}

.marquee-track {
  display: flex;
  gap: 48px;
  white-space: nowrap;
  animation: marquee-scroll 25s linear infinite;
  width: max-content;
}

.marquee-track:hover { animation-play-state: paused; }

@keyframes marquee-scroll {
  from { transform: translateX(0); }
  to { transform: translateX(-50%); }
}

.marquee-item {
  font-family: var(--font-display);
  font-size: 18px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--grey-600);
  display: flex;
  align-items: center;
  gap: 48px;
  flex-shrink: 0;
  transition: color var(--transition-fast);
}

.marquee-item:hover { color: var(--grey-300); }

.marquee-dot {
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background: var(--grey-700);
  flex-shrink: 0;
}

/* ============================================================
   ABOUT / INFO SECTION
   ============================================================ */

#about {
  background: var(--black);
}

.about-inner {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 100px;
  align-items: center;
}

.about-visual {
  position: relative;
  aspect-ratio: 1;
  max-width: 480px;
}

.about-logo-big {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
}

.logo-ring {
  position: absolute;
  border-radius: 50%;
  border: 1px solid;
  animation: ring-spin linear infinite;
}

.logo-ring:nth-child(1) {
  width: 96%;
  height: 96%;
  border-color: rgba(255,255,255,0.06);
  animation-duration: 30s;
}

.logo-ring:nth-child(2) {
  width: 78%;
  height: 78%;
  border-color: rgba(255,255,255,0.08);
  animation-duration: 20s;
  animation-direction: reverse;
}

.logo-ring:nth-child(3) {
  width: 60%;
  height: 60%;
  border-color: rgba(255,255,255,0.1);
  animation-duration: 15s;
}

.logo-ring:nth-child(1)::before,
.logo-ring:nth-child(2)::before,
.logo-ring:nth-child(3)::before {
  content: '';
  position: absolute;
  width: 6px;
  height: 6px;
  background: var(--white);
  border-radius: 50%;
  top: -3px;
  left: calc(50% - 3px);
}

@keyframes ring-spin {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}

.logo-center {
  position: relative;
  z-index: 2;
  text-align: center;
}

.logo-center-text {
  font-family: var(--font-display);
  font-size: 72px;
  color: var(--white);
  letter-spacing: 0.1em;
  line-height: 1;
  text-shadow: 0 0 80px rgba(255,255,255,0.15);
}

.logo-center-sub {
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.3em;
  color: var(--grey-500);
  text-transform: uppercase;
}

.about-facts {
  display: flex;
  flex-direction: column;
  gap: 32px;
  margin-top: 48px;
}

.about-fact {
  padding-left: 24px;
  border-left: 1px solid var(--grey-700);
  transition: border-color var(--transition-fast);
}

.about-fact:hover { border-color: var(--grey-400); }

.about-fact-title {
  font-weight: 700;
  font-size: 15px;
  color: var(--white);
  margin-bottom: 6px;
}

.about-fact-text {
  font-size: 13px;
  color: var(--grey-400);
  line-height: 1.75;
}

/* ============================================================
   FOOTER
   ============================================================ */

#footer {
  padding: 80px 48px 40px;
  background: var(--grey-900);
  border-top: 1px solid var(--grey-800);
}

.footer-top {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr 1fr;
  gap: 60px;
  margin-bottom: 64px;
}

.footer-brand-logo {
  font-family: var(--font-display);
  font-size: 40px;
  letter-spacing: 0.1em;
  color: var(--white);
  margin-bottom: 16px;
}

.footer-brand-desc {
  font-size: 13px;
  color: var(--grey-400);
  line-height: 1.75;
  max-width: 260px;
}

.footer-col-title {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.25em;
  text-transform: uppercase;
  color: var(--grey-500);
  margin-bottom: 20px;
}

.footer-links {
  list-style: none;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.footer-links a {
  font-size: 13px;
  color: var(--grey-400);
  text-decoration: none;
  transition: color var(--transition-fast);
  display: flex;
  align-items: center;
  gap: 8px;
}

.footer-links a:hover { color: var(--white); }

.footer-bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 32px;
  border-top: 1px solid var(--grey-800);
  flex-wrap: wrap;
  gap: 16px;
}

.footer-copy {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.15em;
  color: var(--grey-600);
}

.footer-socials {
  display: flex;
  gap: 16px;
}

.footer-social-link {
  width: 36px;
  height: 36px;
  border: 1px solid var(--grey-700);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: border-color var(--transition-fast), background var(--transition-fast), transform var(--transition-spring);
}

.footer-social-link:hover {
  border-color: var(--grey-400);
  background: rgba(255,255,255,0.04);
  transform: translateY(-3px);
}

.footer-social-link svg {
  width: 16px;
  height: 16px;
  stroke: var(--grey-400);
  fill: none;
  stroke-width: 1.5;
  transition: stroke var(--transition-fast);
}

.footer-social-link:hover svg { stroke: var(--white); }

/* ============================================================
   NOTIFICATION TOAST
   ============================================================ */

#toast {
  position: fixed;
  bottom: 32px;
  right: 32px;
  z-index: 9500;
  display: flex;
  flex-direction: column;
  gap: 10px;
  pointer-events: none;
}

.toast-item {
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  border-radius: 3px;
  padding: 14px 20px;
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.1em;
  color: var(--grey-200);
  display: flex;
  align-items: center;
  gap: 12px;
  transform: translateX(120%);
  transition: transform var(--transition-spring);
  pointer-events: auto;
  box-shadow: 0 8px 32px rgba(0,0,0,0.4);
}

.toast-item.show { transform: translateX(0); }

.toast-item svg {
  width: 16px;
  height: 16px;
  stroke: var(--white);
  fill: none;
  stroke-width: 2;
  flex-shrink: 0;
}

/* ============================================================
   PARALLAX LINES BG
   ============================================================ */

.parallax-lines {
  position: absolute;
  inset: 0;
  pointer-events: none;
  overflow: hidden;
}

.parallax-line {
  position: absolute;
  width: 1px;
  height: 100%;
  background: linear-gradient(to bottom, transparent, rgba(255,255,255,0.04) 30%, rgba(255,255,255,0.04) 70%, transparent);
}

/* ============================================================
   MOBILE MENU
   ============================================================ */

.mobile-menu {
  position: fixed;
  inset: 0;
  background: var(--black);
  z-index: 999;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 32px;
  transform: translateY(-100%);
  transition: transform var(--transition-slow);
}

.mobile-menu.open { transform: translateY(0); }

.mobile-menu a {
  font-family: var(--font-display);
  font-size: clamp(40px, 8vw, 64px);
  letter-spacing: 0.1em;
  color: var(--grey-600);
  text-decoration: none;
  transition: color var(--transition-fast);
}

.mobile-menu a:hover { color: var(--white); }

/* ============================================================
   SCROLL PROGRESS BAR
   ============================================================ */

#scroll-progress {
  position: fixed;
  top: 0;
  left: 0;
  width: 0%;
  height: 2px;
  background: var(--white);
  z-index: 9999;
  transition: width 0.1s linear;
}

/* ============================================================
   RESPONSIVE
   ============================================================ */

@media (max-width: 1100px) {
  .features-grid { grid-template-columns: repeat(2, 1fr); }
  .how-grid { grid-template-columns: repeat(2, 1fr); gap: 48px; }
  .how-grid::before { display: none; }
  .footer-top { grid-template-columns: 1fr 1fr; gap: 40px; }
}

@media (max-width: 900px) {
  section { padding: 80px 32px; }
  #navbar { padding: 18px 32px; }
  #navbar.scrolled { padding: 12px 32px; }
  #hero { padding: 0 32px; }
  .demo-inner { grid-template-columns: 1fr; gap: 48px; }
  .download-inner { grid-template-columns: 1fr; gap: 48px; }
  .about-inner { grid-template-columns: 1fr; gap: 48px; }
  .stats-inner { grid-template-columns: repeat(2, 1fr); }
  .stat-item:nth-child(2) { border-right: none; }
  .stat-item:nth-child(1),
  .stat-item:nth-child(2) { border-bottom: 1px solid var(--grey-800); }
  .nav-links { display: none; }
  .hamburger { display: flex; }
  .hero-version-badge { display: none; }
}

@media (max-width: 600px) {
  .features-grid { grid-template-columns: 1fr; }
  .how-grid { grid-template-columns: 1fr; }
  .stats-inner { grid-template-columns: 1fr; }
  .stat-item { border-right: none; border-bottom: 1px solid var(--grey-800); }
  .stat-item:last-child { border-bottom: none; }
  #footer { padding: 60px 24px 32px; }
  .footer-top { grid-template-columns: 1fr; gap: 32px; }
  section { padding: 64px 24px; }
  #navbar { padding: 16px 24px; }
  #hero { padding: 0 24px; }
  .script-grid { grid-template-columns: 1fr; }
  .demo-menu-body { flex-direction: column; height: auto; }
  .demo-sidebar { width: 100%; border-right: none; border-bottom: 1px solid var(--grey-700); flex-direction: row; flex-wrap: wrap; padding: 8px; }
  .demo-nav-item { border-left: none; border-bottom: 2px solid transparent; }
  .demo-nav-item.active, .demo-nav-item:hover { border-left: none; border-bottom-color: var(--white); }
}

/* ============================================================
   FAQ SECTION
   ============================================================ */

#faq {
  background: var(--black);
  border-top: 1px solid var(--grey-800);
}

.faq-inner {
  display: grid;
  grid-template-columns: 1fr 2fr;
  gap: 100px;
  align-items: start;
}

.faq-sidebar {
  position: sticky;
  top: 100px;
}

.faq-sidebar-title {
  font-family: var(--font-display);
  font-size: clamp(40px, 5vw, 64px);
  color: var(--white);
  letter-spacing: 0.04em;
  line-height: 1;
  margin-bottom: 24px;
}

.faq-sidebar-sub {
  font-size: 13px;
  color: var(--grey-400);
  line-height: 1.75;
  margin-bottom: 32px;
}

.faq-contact-link {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--grey-300);
  text-decoration: none;
  border-bottom: 1px solid var(--grey-700);
  padding-bottom: 4px;
  transition: color var(--transition-fast), border-color var(--transition-fast);
}

.faq-contact-link:hover { color: var(--white); border-color: var(--white); }

.faq-list {
  display: flex;
  flex-direction: column;
  gap: 0;
}

.faq-item {
  border-bottom: 1px solid var(--grey-800);
  overflow: hidden;
}

.faq-question {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 28px 0;
  cursor: none;
  gap: 24px;
  transition: color var(--transition-fast);
  user-select: none;
}

.faq-question:hover { color: var(--grey-200); }

.faq-q-text {
  font-weight: 600;
  font-size: 16px;
  color: var(--white);
  line-height: 1.4;
}

.faq-icon {
  width: 32px;
  height: 32px;
  border: 1px solid var(--grey-700);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  transition: border-color var(--transition-fast), transform var(--transition-med), background var(--transition-fast);
}

.faq-icon svg {
  width: 14px;
  height: 14px;
  stroke: var(--grey-400);
  fill: none;
  stroke-width: 2;
  transition: stroke var(--transition-fast), transform var(--transition-med);
}

.faq-item.open .faq-icon {
  border-color: var(--grey-400);
  background: rgba(255,255,255,0.05);
  transform: rotate(45deg);
}

.faq-item.open .faq-icon svg { stroke: var(--white); }

.faq-answer {
  max-height: 0;
  overflow: hidden;
  transition: max-height 0.45s cubic-bezier(0.4,0,0.2,1), padding 0.35s ease;
}

.faq-answer-inner {
  padding-bottom: 28px;
  font-size: 14px;
  color: var(--grey-400);
  line-height: 1.8;
}

.faq-item.open .faq-answer { max-height: 400px; }

/* ============================================================
   CHANGELOG / UPDATES SECTION
   ============================================================ */

#changelog {
  background: var(--grey-900);
  border-top: 1px solid var(--grey-800);
}

.changelog-inner {
  display: grid;
  grid-template-columns: 1fr 2fr;
  gap: 100px;
  align-items: start;
}

.changelog-sidebar {
  position: sticky;
  top: 100px;
}

.changelog-title {
  font-family: var(--font-display);
  font-size: clamp(36px, 4vw, 56px);
  color: var(--white);
  letter-spacing: 0.04em;
  line-height: 1;
  margin-bottom: 16px;
}

.changelog-sub {
  font-size: 13px;
  color: var(--grey-400);
  line-height: 1.75;
}

.changelog-list {
  display: flex;
  flex-direction: column;
  gap: 0;
  position: relative;
}

.changelog-list::before {
  content: '';
  position: absolute;
  left: 0;
  top: 8px;
  bottom: 8px;
  width: 1px;
  background: var(--grey-800);
}

.changelog-entry {
  padding: 0 0 48px 40px;
  position: relative;
}

.changelog-entry:last-child { padding-bottom: 0; }

.changelog-dot {
  position: absolute;
  left: -5px;
  top: 8px;
  width: 11px;
  height: 11px;
  border-radius: 50%;
  background: var(--black);
  border: 1.5px solid var(--grey-600);
  transition: border-color var(--transition-fast), background var(--transition-fast);
}

.changelog-entry:hover .changelog-dot {
  border-color: var(--white);
  background: var(--white);
}

.changelog-entry-header {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
  flex-wrap: wrap;
}

.changelog-version {
  font-family: var(--font-display);
  font-size: 22px;
  color: var(--white);
  letter-spacing: 0.06em;
}

.changelog-date {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.15em;
  color: var(--grey-500);
  text-transform: uppercase;
}

.changelog-badge {
  font-family: var(--font-mono);
  font-size: 9px;
  letter-spacing: 0.15em;
  text-transform: uppercase;
  padding: 3px 8px;
  border-radius: 2px;
  border: 1px solid;
}

.badge-latest { border-color: rgba(255,255,255,0.3); color: var(--white); background: rgba(255,255,255,0.07); }
.badge-stable { border-color: var(--grey-700); color: var(--grey-400); }

.changelog-items {
  list-style: none;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.changelog-items li {
  font-size: 13px;
  color: var(--grey-300);
  display: flex;
  align-items: flex-start;
  gap: 10px;
  line-height: 1.6;
}

.changelog-items li::before {
  content: '';
  display: block;
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background: var(--grey-600);
  margin-top: 8px;
  flex-shrink: 0;
}

.changelog-items li.new::before { background: #7fff7f; }
.changelog-items li.fix::before { background: #ffbf7f; }
.changelog-items li.remove::before { background: #ff7f7f; }

/* ============================================================
   TESTIMONIALS
   ============================================================ */

#testimonials {
  background: var(--black);
  border-top: 1px solid var(--grey-800);
  overflow: hidden;
}

.testimonials-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1px;
  background: var(--grey-800);
  border: 1px solid var(--grey-800);
  margin-top: 72px;
}

.testimonial-card {
  background: var(--black);
  padding: 40px;
  transition: background var(--transition-med);
}

.testimonial-card:hover { background: var(--grey-900); }

.testimonial-quote {
  font-size: 14px;
  color: var(--grey-300);
  line-height: 1.8;
  margin-bottom: 28px;
  position: relative;
}

.testimonial-quote::before {
  content: '"';
  font-family: var(--font-display);
  font-size: 64px;
  color: var(--grey-800);
  position: absolute;
  top: -20px;
  left: -8px;
  line-height: 1;
  pointer-events: none;
}

.testimonial-author {
  display: flex;
  align-items: center;
  gap: 14px;
}

.testimonial-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  font-family: var(--font-display);
  font-size: 16px;
  color: var(--grey-400);
}

.testimonial-name {
  font-weight: 700;
  font-size: 14px;
  color: var(--white);
}

.testimonial-role {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.1em;
  color: var(--grey-500);
  margin-top: 2px;
}

.testimonial-stars {
  display: flex;
  gap: 3px;
  margin-bottom: 16px;
}

.testimonial-stars svg {
  width: 13px;
  height: 13px;
  fill: var(--grey-300);
  stroke: none;
}

/* ============================================================
   SPECS / REQUIREMENTS SECTION
   ============================================================ */

#requirements {
  background: var(--grey-900);
  border-top: 1px solid var(--grey-800);
}

.requirements-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1px;
  background: var(--grey-800);
  border: 1px solid var(--grey-800);
  margin-top: 64px;
}

.requirement-block {
  background: var(--grey-900);
  padding: 48px 40px;
  transition: background var(--transition-med);
}

.requirement-block:hover { background: var(--grey-800); }

.req-block-title {
  font-family: var(--font-ui);
  font-weight: 700;
  font-size: 15px;
  color: var(--white);
  letter-spacing: -0.01em;
  margin-bottom: 28px;
  display: flex;
  align-items: center;
  gap: 12px;
}

.req-block-title svg {
  width: 20px;
  height: 20px;
  stroke: var(--grey-400);
  fill: none;
  stroke-width: 1.5;
}

.req-list {
  list-style: none;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.req-list li {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
  padding-bottom: 14px;
  border-bottom: 1px solid rgba(255,255,255,0.04);
}

.req-list li:last-child { border-bottom: none; padding-bottom: 0; }

.req-key {
  font-size: 13px;
  color: var(--grey-400);
}

.req-val {
  font-family: var(--font-mono);
  font-size: 11px;
  letter-spacing: 0.05em;
  color: var(--grey-200);
  text-align: right;
}

.req-val.good { color: #7fff7f; }

/* ============================================================
   NEWSLETTER / CTA BANNER
   ============================================================ */

#cta-banner {
  background: var(--white);
  padding: 80px 48px;
  position: relative;
  overflow: hidden;
}

.cta-banner-bg {
  position: absolute;
  inset: 0;
  background-image:
    linear-gradient(rgba(0,0,0,0.05) 1px, transparent 1px),
    linear-gradient(90deg, rgba(0,0,0,0.05) 1px, transparent 1px);
  background-size: 40px 40px;
  pointer-events: none;
}

.cta-banner-inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 48px;
  flex-wrap: wrap;
  position: relative;
  z-index: 1;
}

.cta-banner-text .section-label {
  color: rgba(0,0,0,0.4);
}

.cta-banner-text .section-label::before {
  background: rgba(0,0,0,0.2);
}

.cta-banner-title {
  font-family: var(--font-display);
  font-size: clamp(36px, 5vw, 64px);
  color: var(--black);
  letter-spacing: 0.04em;
  line-height: 1;
  margin-top: 12px;
}

.cta-banner-sub {
  font-size: 14px;
  color: rgba(0,0,0,0.5);
  margin-top: 12px;
  max-width: 400px;
}

.cta-discord-btn {
  display: inline-flex;
  align-items: center;
  gap: 14px;
  background: var(--black);
  color: var(--white);
  font-family: var(--font-mono);
  font-size: 12px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  padding: 20px 40px;
  border-radius: 2px;
  text-decoration: none;
  cursor: none;
  transition: background var(--transition-fast), transform var(--transition-spring), box-shadow var(--transition-med);
  white-space: nowrap;
}

.cta-discord-btn:hover {
  background: var(--grey-800);
  transform: translateY(-3px);
  box-shadow: 0 20px 60px rgba(0,0,0,0.2);
}

.cta-discord-btn svg {
  width: 20px;
  height: 20px;
  stroke: var(--white);
  fill: none;
  stroke-width: 1.5;
}

/* ============================================================
   EXTRA ANIMATIONS & KEYFRAMES
   ============================================================ */

@keyframes float-y {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-12px); }
}

@keyframes scale-in {
  from { transform: scale(0.85); opacity: 0; }
  to { transform: scale(1); opacity: 1; }
}

@keyframes slide-right {
  from { transform: translateX(-24px); opacity: 0; }
  to { transform: translateX(0); opacity: 1; }
}

@keyframes slide-left {
  from { transform: translateX(24px); opacity: 0; }
  to { transform: translateX(0); opacity: 1; }
}

@keyframes spin-slow {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}

@keyframes shimmer {
  0% { background-position: -200% center; }
  100% { background-position: 200% center; }
}

.shimmer-text {
  background: linear-gradient(90deg, var(--grey-600) 25%, var(--white) 50%, var(--grey-600) 75%);
  background-size: 200% auto;
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  animation: shimmer 3s linear infinite;
}

/* ============================================================
   MOBILE RESPONSIVE ADDITIONS
   ============================================================ */

@media (max-width: 900px) {
  .faq-inner { grid-template-columns: 1fr; gap: 40px; }
  .faq-sidebar { position: static; }
  .changelog-inner { grid-template-columns: 1fr; gap: 40px; }
  .changelog-sidebar { position: static; }
  .testimonials-grid { grid-template-columns: 1fr; }
  .requirements-grid { grid-template-columns: 1fr; }
  .cta-banner-inner { flex-direction: column; align-items: flex-start; }
}

@media (max-width: 600px) {
  .faq-inner { gap: 24px; }
  .changelog-inner { gap: 24px; }
  #cta-banner { padding: 60px 24px; }
}

/* ============================================================
   SCROLLBAR CUSTOM TRACK
   ============================================================ */

.custom-scrollbar {
  scrollbar-width: thin;
  scrollbar-color: var(--grey-700) var(--black);
}

.custom-scrollbar::-webkit-scrollbar { width: 5px; }
.custom-scrollbar::-webkit-scrollbar-track { background: var(--black); }
.custom-scrollbar::-webkit-scrollbar-thumb { background: var(--grey-700); border-radius: 3px; }

/* ============================================================
   MICRO INTERACTIONS
   ============================================================ */

.btn-primary,
.btn-secondary,
.btn-download,
.btn-primary span,
.nav-cta,
.feature-card,
.download-card,
.testimonial-card,
.requirement-block,
.faq-item,
.changelog-entry,
.how-step {
  will-change: transform;
}

/* ============================================================
   INVIEW STAGGER HELPERS
   ============================================================ */

.stagger-1 { transition-delay: 0.05s; }
.stagger-2 { transition-delay: 0.1s; }
.stagger-3 { transition-delay: 0.15s; }
.stagger-4 { transition-delay: 0.2s; }
.stagger-5 { transition-delay: 0.25s; }
.stagger-6 { transition-delay: 0.3s; }
.stagger-7 { transition-delay: 0.35s; }
.stagger-8 { transition-delay: 0.4s; }

/* ============================================================
   FOCUS STYLES FOR ACCESSIBILITY
   ============================================================ */

:focus-visible {
  outline: 1.5px solid rgba(255,255,255,0.4);
  outline-offset: 3px;
  border-radius: 2px;
}

/* ============================================================
   OVERFLOW CONTROL
   ============================================================ */

.overflow-hidden { overflow: hidden; }
.overflow-x-hidden { overflow-x: hidden; }

/* ============================================================
   GRID UTILITIES
   ============================================================ */

.grid-2 { display: grid; grid-template-columns: repeat(2, 1fr); gap: 24px; }
.grid-3 { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }
.grid-4 { display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px; }

@media (max-width: 900px) {
  .grid-3 { grid-template-columns: repeat(2, 1fr); }
  .grid-4 { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 600px) {
  .grid-2, .grid-3, .grid-4 { grid-template-columns: 1fr; }
}

/* ============================================================
   TEXT UTILITIES
   ============================================================ */

.text-mono { font-family: var(--font-mono); }
.text-display { font-family: var(--font-display); }
.text-white { color: var(--white); }
.text-grey { color: var(--grey-400); }
.text-sm { font-size: 12px; }
.text-xs { font-size: 11px; }
.text-upper { text-transform: uppercase; letter-spacing: 0.15em; }

/* ============================================================
   BORDER UTILITIES
   ============================================================ */

.border-top { border-top: 1px solid var(--grey-800); }
.border-bottom { border-bottom: 1px solid var(--grey-800); }

/* ============================================================
   SPACING UTILITIES
   ============================================================ */

.mt-8  { margin-top: 8px; }
.mt-16 { margin-top: 16px; }
.mt-24 { margin-top: 24px; }
.mt-32 { margin-top: 32px; }
.mt-48 { margin-top: 48px; }
.mt-64 { margin-top: 64px; }
.mb-8  { margin-bottom: 8px; }
.mb-16 { margin-bottom: 16px; }
.mb-24 { margin-bottom: 24px; }
.mb-32 { margin-bottom: 32px; }
.pt-32 { padding-top: 32px; }
.pb-32 { padding-bottom: 32px; }

/* ============================================================
   PRINT STYLES
   ============================================================ */

@media print {
  #navbar, #loader, .cursor-dot, .cursor-ring, #scroll-progress, #toast { display: none !important; }
  body { background: white; color: black; }
}

/* ============================================================
   HIGH CONTRAST MODE
   ============================================================ */

@media (prefers-contrast: high) {
  :root {
    --grey-400: #aaaaaa;
    --grey-300: #cccccc;
  }
}

/* ============================================================
   REDUCED MOTION
   ============================================================ */

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}

/* ============================================================
   EXTENDED COMPONENT LIBRARY
   ============================================================ */

/* Card variants */
.card-flat {
  background: var(--grey-900);
  border: 1px solid var(--grey-800);
  border-radius: 4px;
  padding: 32px;
}

.card-bordered {
  background: transparent;
  border: 1px solid var(--grey-700);
  border-radius: 4px;
  padding: 32px;
  transition: border-color var(--transition-fast), background var(--transition-med);
}

.card-bordered:hover {
  border-color: var(--grey-400);
  background: rgba(255,255,255,0.02);
}

.card-elevated {
  background: var(--grey-900);
  border: 1px solid var(--grey-800);
  border-radius: 4px;
  padding: 32px;
  box-shadow: 0 8px 32px rgba(0,0,0,0.3);
  transition: box-shadow var(--transition-med), transform var(--transition-spring);
}

.card-elevated:hover {
  box-shadow: 0 24px 60px rgba(0,0,0,0.5);
  transform: translateY(-4px);
}

/* Pill badge variants */
.pill {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 4px 12px;
  border-radius: 999px;
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
}

.pill-outline {
  border: 1px solid var(--grey-700);
  color: var(--grey-300);
  background: transparent;
}

.pill-filled {
  background: var(--white);
  color: var(--black);
}

.pill-dark {
  background: var(--grey-700);
  color: var(--grey-200);
}

/* Icon button */
.icon-btn {
  width: 44px;
  height: 44px;
  border: 1px solid var(--grey-700);
  border-radius: 50%;
  background: transparent;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: none;
  transition: border-color var(--transition-fast), background var(--transition-fast), transform var(--transition-spring);
}

.icon-btn svg {
  width: 18px;
  height: 18px;
  stroke: var(--grey-400);
  fill: none;
  stroke-width: 1.5;
  transition: stroke var(--transition-fast);
}

.icon-btn:hover {
  border-color: var(--white);
  background: rgba(255,255,255,0.05);
  transform: scale(1.08);
}

.icon-btn:hover svg { stroke: var(--white); }

/* Input fields */
.input-field {
  width: 100%;
  background: var(--grey-900);
  border: 1px solid var(--grey-700);
  border-radius: 3px;
  padding: 14px 18px;
  font-family: var(--font-mono);
  font-size: 12px;
  color: var(--white);
  outline: none;
  transition: border-color var(--transition-fast), box-shadow var(--transition-fast);
  letter-spacing: 0.05em;
}

.input-field:focus {
  border-color: var(--grey-400);
  box-shadow: 0 0 0 3px rgba(255,255,255,0.04);
}

.input-field::placeholder {
  color: var(--grey-600);
}

/* Divider with label */
.divider-label {
  display: flex;
  align-items: center;
  gap: 16px;
  color: var(--grey-600);
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
}

.divider-label::before,
.divider-label::after {
  content: '';
  flex: 1;
  height: 1px;
  background: var(--grey-800);
}

/* Progress bar */
.progress-wrap {
  width: 100%;
  height: 4px;
  background: var(--grey-800);
  border-radius: 4px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
  background: var(--white);
  border-radius: 4px;
  transition: width 1s ease;
}

/* Tooltip */
.tooltip-wrap {
  position: relative;
  display: inline-flex;
}

.tooltip {
  position: absolute;
  bottom: calc(100% + 8px);
  left: 50%;
  transform: translateX(-50%);
  background: var(--grey-700);
  border: 1px solid var(--grey-600);
  border-radius: 3px;
  padding: 6px 12px;
  font-family: var(--font-mono);
  font-size: 10px;
  color: var(--grey-200);
  white-space: nowrap;
  pointer-events: none;
  opacity: 0;
  transition: opacity var(--transition-fast), transform var(--transition-fast);
  transform: translateX(-50%) translateY(4px);
  z-index: 100;
  letter-spacing: 0.05em;
}

.tooltip-wrap:hover .tooltip {
  opacity: 1;
  transform: translateX(-50%) translateY(0);
}

/* Code inline */
code {
  font-family: var(--font-mono);
  font-size: 12px;
  background: var(--grey-800);
  border: 1px solid var(--grey-700);
  border-radius: 3px;
  padding: 2px 6px;
  color: var(--grey-200);
}

/* Horizontal scroll container */
.h-scroll {
  overflow-x: auto;
  scrollbar-width: thin;
  scrollbar-color: var(--grey-700) transparent;
  -webkit-overflow-scrolling: touch;
}

.h-scroll::-webkit-scrollbar { height: 4px; }
.h-scroll::-webkit-scrollbar-track { background: transparent; }
.h-scroll::-webkit-scrollbar-thumb { background: var(--grey-700); border-radius: 4px; }

/* ============================================================
   ANIMATIONS LIBRARY (extended)
   ============================================================ */

/* Typewriter cursor */
.typewriter-cursor {
  display: inline-block;
  width: 2px;
  height: 1em;
  background: var(--white);
  vertical-align: middle;
  margin-left: 3px;
  animation: cursor-blink 1s step-end infinite;
}

@keyframes cursor-blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0; }
}

/* Skeleton loader */
.skeleton {
  background: linear-gradient(90deg, var(--grey-800) 25%, var(--grey-700) 50%, var(--grey-800) 75%);
  background-size: 200% 100%;
  animation: skeleton-loading 1.5s ease infinite;
  border-radius: 3px;
}

@keyframes skeleton-loading {
  0% { background-position: 200% center; }
  100% { background-position: -200% center; }
}

/* Glow pulse button */
.btn-glow {
  position: relative;
}

.btn-glow::after {
  content: '';
  position: absolute;
  inset: -3px;
  border-radius: 4px;
  background: rgba(255,255,255,0.12);
  filter: blur(8px);
  opacity: 0;
  transition: opacity var(--transition-med);
  z-index: -1;
}

.btn-glow:hover::after { opacity: 1; }

/* Ripple effect */
.ripple {
  position: relative;
  overflow: hidden;
}

.ripple-effect {
  position: absolute;
  border-radius: 50%;
  background: rgba(255,255,255,0.1);
  transform: scale(0);
  animation: ripple-anim 0.6s linear;
  pointer-events: none;
}

@keyframes ripple-anim {
  to { transform: scale(4); opacity: 0; }
}

/* Stagger list */
.stagger-list > * {
  opacity: 0;
  transform: translateY(16px);
  transition: opacity 0.4s ease, transform 0.4s ease;
}

.stagger-list.visible > *:nth-child(1) { opacity: 1; transform: none; transition-delay: 0s; }
.stagger-list.visible > *:nth-child(2) { opacity: 1; transform: none; transition-delay: 0.07s; }
.stagger-list.visible > *:nth-child(3) { opacity: 1; transform: none; transition-delay: 0.14s; }
.stagger-list.visible > *:nth-child(4) { opacity: 1; transform: none; transition-delay: 0.21s; }
.stagger-list.visible > *:nth-child(5) { opacity: 1; transform: none; transition-delay: 0.28s; }
.stagger-list.visible > *:nth-child(6) { opacity: 1; transform: none; transition-delay: 0.35s; }
.stagger-list.visible > *:nth-child(7) { opacity: 1; transform: none; transition-delay: 0.42s; }
.stagger-list.visible > *:nth-child(8) { opacity: 1; transform: none; transition-delay: 0.49s; }

/* ============================================================
   BACKGROUND DECORATION ELEMENTS
   ============================================================ */

.bg-cross {
  position: absolute;
  width: 20px;
  height: 20px;
  pointer-events: none;
}

.bg-cross::before,
.bg-cross::after {
  content: '';
  position: absolute;
  background: rgba(255,255,255,0.08);
}

.bg-cross::before {
  width: 1px;
  height: 100%;
  left: 50%;
  top: 0;
}

.bg-cross::after {
  height: 1px;
  width: 100%;
  top: 50%;
  left: 0;
}

/* Corner bracket decoration */
.corner-bracket {
  position: absolute;
  width: 20px;
  height: 20px;
  pointer-events: none;
}

.corner-bracket::before,
.corner-bracket::after {
  content: '';
  position: absolute;
  background: rgba(255,255,255,0.2);
}

.corner-bracket.tl::before { top: 0; left: 0; width: 100%; height: 1.5px; }
.corner-bracket.tl::after  { top: 0; left: 0; width: 1.5px; height: 100%; }
.corner-bracket.tr::before { top: 0; right: 0; width: 100%; height: 1.5px; }
.corner-bracket.tr::after  { top: 0; right: 0; width: 1.5px; height: 100%; }
.corner-bracket.bl::before { bottom: 0; left: 0; width: 100%; height: 1.5px; }
.corner-bracket.bl::after  { bottom: 0; left: 0; width: 1.5px; height: 100%; }
.corner-bracket.br::before { bottom: 0; right: 0; width: 100%; height: 1.5px; }
.corner-bracket.br::after  { bottom: 0; right: 0; width: 1.5px; height: 100%; }

/* ============================================================
   HORIZONTAL RULE DECORATIVE
   ============================================================ */

hr.styled {
  border: none;
  border-top: 1px solid var(--grey-800);
  margin: 0;
  position: relative;
}

hr.styled::before {
  content: '';
  position: absolute;
  top: -1px;
  left: 50%;
  transform: translateX(-50%);
  width: 64px;
  height: 1px;
  background: var(--grey-500);
}

/* ============================================================
   TABLE STYLES
   ============================================================ */

.data-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
}

.data-table th {
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--grey-500);
  padding: 12px 16px;
  text-align: left;
  border-bottom: 1px solid var(--grey-800);
  font-weight: 400;
}

.data-table td {
  padding: 14px 16px;
  color: var(--grey-300);
  border-bottom: 1px solid rgba(255,255,255,0.04);
  transition: background var(--transition-fast);
}

.data-table tr:hover td { background: rgba(255,255,255,0.02); }
.data-table tr:last-child td { border-bottom: none; }

/* ============================================================
   BREADCRUMBS
   ============================================================ */

.breadcrumbs {
  display: flex;
  align-items: center;
  gap: 8px;
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.1em;
  color: var(--grey-500);
}

.breadcrumbs a {
  color: var(--grey-400);
  text-decoration: none;
  transition: color var(--transition-fast);
}

.breadcrumbs a:hover { color: var(--white); }

.breadcrumbs-sep {
  color: var(--grey-700);
  font-size: 8px;
}

/* ============================================================
   AVATAR GROUP
   ============================================================ */

.avatar-group {
  display: flex;
  align-items: center;
}

.avatar-group .avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  border: 2px solid var(--black);
  background: var(--grey-700);
  margin-left: -8px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: var(--font-display);
  font-size: 13px;
  color: var(--grey-300);
  transition: transform var(--transition-spring);
}

.avatar-group .avatar:first-child { margin-left: 0; }
.avatar-group .avatar:hover { transform: translateY(-4px) scale(1.1); z-index: 10; }

.avatar-count {
  margin-left: 12px;
  font-family: var(--font-mono);
  font-size: 11px;
  color: var(--grey-400);
  letter-spacing: 0.05em;
}

/* ============================================================
   NOTIFICATION BADGE
   ============================================================ */

.notif-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 18px;
  height: 18px;
  border-radius: 50%;
  background: var(--white);
  color: var(--black);
  font-family: var(--font-mono);
  font-size: 9px;
  font-weight: bold;
  letter-spacing: 0;
  flex-shrink: 0;
}

/* ============================================================
   STATUS INDICATOR
   ============================================================ */

.status-indicator {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  font-family: var(--font-mono);
  font-size: 10px;
  letter-spacing: 0.15em;
  text-transform: uppercase;
}

.status-dot-wrap {
  position: relative;
  width: 8px;
  height: 8px;
}

.status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  position: absolute;
  inset: 0;
}

.status-dot-ping {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  position: absolute;
  inset: 0;
  animation: status-ping 2s ease-out infinite;
}

@keyframes status-ping {
  0% { transform: scale(1); opacity: 0.8; }
  75%, 100% { transform: scale(2.2); opacity: 0; }
}

.status-online .status-dot,
.status-online .status-dot-ping { background: #7fff7f; }

.status-offline .status-dot,
.status-offline .status-dot-ping { background: #ff7f7f; }

.status-warning .status-dot,
.status-warning .status-dot-ping { background: #ffbf7f; }

/* ============================================================
   LIST DECORATIVE STYLES
   ============================================================ */

.list-arrow {
  list-style: none;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.list-arrow li {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  font-size: 14px;
  color: var(--grey-300);
  line-height: 1.6;
}

.list-arrow li::before {
  content: '';
  display: block;
  width: 16px;
  height: 16px;
  flex-shrink: 0;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23555' stroke-width='2'%3E%3Cpolyline points='9 18 15 12 9 6'/%3E%3C/svg%3E");
  background-size: contain;
  background-repeat: no-repeat;
  margin-top: 2px;
}

/* ============================================================
   PAGE SECTION TRANSITIONS
   ============================================================ */

.section-fade-enter {
  opacity: 0;
  transform: translateY(32px);
}

.section-fade-enter-active {
  opacity: 1;
  transform: translateY(0);
  transition: opacity 0.6s ease, transform 0.6s ease;
}

/* ============================================================
   Z-INDEX SCALE
   ============================================================ */

.z-0    { z-index: 0; }
.z-10   { z-index: 10; }
.z-20   { z-index: 20; }
.z-30   { z-index: 30; }
.z-40   { z-index: 40; }
.z-50   { z-index: 50; }
.z-auto { z-index: auto; }

/* ============================================================
   FLEX / LAYOUT UTILITIES EXTENDED
   ============================================================ */

.flex         { display: flex; }
.inline-flex  { display: inline-flex; }
.flex-col     { flex-direction: column; }
.flex-row     { flex-direction: row; }
.flex-wrap    { flex-wrap: wrap; }
.items-center { align-items: center; }
.items-start  { align-items: flex-start; }
.items-end    { align-items: flex-end; }
.justify-between { justify-content: space-between; }
.justify-center  { justify-content: center; }
.justify-end     { justify-content: flex-end; }
.gap-4   { gap: 4px; }
.gap-8   { gap: 8px; }
.gap-12  { gap: 12px; }
.gap-16  { gap: 16px; }
.gap-24  { gap: 24px; }
.gap-32  { gap: 32px; }
.gap-48  { gap: 48px; }
.gap-64  { gap: 64px; }
.flex-1  { flex: 1; }
.flex-shrink-0 { flex-shrink: 0; }

/* ============================================================
   POSITION UTILITIES
   ============================================================ */

.relative { position: relative; }
.absolute { position: absolute; }
.fixed    { position: fixed; }
.sticky   { position: sticky; }

.inset-0  { inset: 0; }
.top-0    { top: 0; }
.bottom-0 { bottom: 0; }
.left-0   { left: 0; }
.right-0  { right: 0; }

/* ============================================================
   WIDTH / HEIGHT UTILITIES
   ============================================================ */

.w-full  { width: 100%; }
.h-full  { height: 100%; }
.w-auto  { width: auto; }
.h-auto  { height: auto; }
.min-h-screen { min-height: 100vh; }
.max-w-sm  { max-width: 360px; }
.max-w-md  { max-width: 540px; }
.max-w-lg  { max-width: 720px; }
.max-w-xl  { max-width: 900px; }
.max-w-2xl { max-width: 1100px; }
.mx-auto   { margin-left: auto; margin-right: auto; }

/* ============================================================
   OPACITY UTILITIES
   ============================================================ */

.opacity-0   { opacity: 0; }
.opacity-25  { opacity: 0.25; }
.opacity-50  { opacity: 0.5; }
.opacity-75  { opacity: 0.75; }
.opacity-100 { opacity: 1; }

/* ============================================================
   POINTER UTILITIES
   ============================================================ */

.pointer-events-none { pointer-events: none; }
.pointer-events-auto { pointer-events: auto; }
.select-none { user-select: none; }

/* ============================================================
   BORDER RADIUS UTILITIES
   ============================================================ */

.rounded     { border-radius: 4px; }
.rounded-sm  { border-radius: 2px; }
.rounded-lg  { border-radius: 8px; }
.rounded-full { border-radius: 9999px; }

/* ============================================================
   OVERFLOW UTILITIES
   ============================================================ */

.overflow-auto   { overflow: auto; }
.overflow-hidden { overflow: hidden; }
.overflow-visible { overflow: visible; }

/* ============================================================
   THEME ACCENT VARIATIONS (for future use)
   ============================================================ */

/* If the user wants to customize accent color,
   these variables can be changed here */

:root {
  --accent-blue:   #3b82f6;
  --accent-green:  #22c55e;
  --accent-red:    #ef4444;
  --accent-yellow: #eab308;
  --accent-purple: #a855f7;
}

.text-blue   { color: var(--accent-blue); }
.text-green  { color: var(--accent-green); }
.text-red    { color: var(--accent-red); }
.text-yellow { color: var(--accent-yellow); }
.text-purple { color: var(--accent-purple); }

.bg-blue   { background: var(--accent-blue); }
.bg-green  { background: var(--accent-green); }
.bg-red    { background: var(--accent-red); }
.bg-yellow { background: var(--accent-yellow); }
.bg-purple { background: var(--accent-purple); }

/* ============================================================
   RESPONSIVE VISIBILITY
   ============================================================ */

@media (max-width: 600px) {
  .hide-mobile { display: none !important; }
}

@media (min-width: 601px) {
  .show-mobile-only { display: none !important; }
}

@media (max-width: 900px) {
  .hide-tablet { display: none !important; }
}

@media (min-width: 901px) {
  .show-tablet-only { display: none !important; }
}

/* ============================================================
   SHADOW UTILITIES
   ============================================================ */

.shadow-sm { box-shadow: 0 2px 8px rgba(0,0,0,0.3); }
.shadow    { box-shadow: 0 8px 24px rgba(0,0,0,0.4); }
.shadow-lg { box-shadow: 0 24px 64px rgba(0,0,0,0.5); }
.shadow-xl { box-shadow: 0 40px 100px rgba(0,0,0,0.6); }

/* White glow shadow */
.shadow-white-sm { box-shadow: 0 0 16px rgba(255,255,255,0.05); }
.shadow-white    { box-shadow: 0 0 32px rgba(255,255,255,0.08); }
.shadow-white-lg { box-shadow: 0 0 64px rgba(255,255,255,0.12); }

/* ============================================================
   INSET SHADOW
   ============================================================ */

.inset-shadow { box-shadow: inset 0 1px 0 rgba(255,255,255,0.05), inset 0 -1px 0 rgba(0,0,0,0.3); }

/* ============================================================
   TRANSITION UTILITIES
   ============================================================ */

.transition-none  { transition: none; }
.transition-fast  { transition: all var(--transition-fast); }
.transition-med   { transition: all var(--transition-med); }
.transition-slow  { transition: all var(--transition-slow); }

/* ============================================================
   GRADIENT TEXT
   ============================================================ */

.gradient-text {
  background: linear-gradient(135deg, var(--white) 0%, var(--grey-400) 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

.gradient-text-fade {
  background: linear-gradient(90deg, var(--white) 0%, var(--grey-600) 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

/* ============================================================
   GLASS EFFECT VARIANT
   ============================================================ */

.glass {
  background: rgba(255,255,255,0.04);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border: 1px solid rgba(255,255,255,0.08);
}

.glass-dark {
  background: rgba(0,0,0,0.6);
  backdrop-filter: blur(24px);
  -webkit-backdrop-filter: blur(24px);
  border: 1px solid rgba(255,255,255,0.06);
}

/* ============================================================
   FOCUS RING CUSTOM
   ============================================================ */

.focus-ring:focus {
  outline: none;
  box-shadow: 0 0 0 3px rgba(255,255,255,0.2);
}

/* ============================================================
   NOISE TEXTURE CLASS
   ============================================================ */

.noise-overlay {
  position: relative;
}

.noise-overlay::after {
  content: '';
  position: absolute;
  inset: 0;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='1'/%3E%3C/svg%3E");
  opacity: 0.025;
  pointer-events: none;
  mix-blend-mode: overlay;
}

/* ============================================================
   ASPECT RATIOS
   ============================================================ */

.aspect-square     { aspect-ratio: 1 / 1; }
.aspect-video      { aspect-ratio: 16 / 9; }
.aspect-photo      { aspect-ratio: 4 / 3; }
.aspect-portrait   { aspect-ratio: 3 / 4; }
.aspect-wide       { aspect-ratio: 21 / 9; }

/* ============================================================
   OBJECT FIT
   ============================================================ */

.object-cover   { object-fit: cover; }
.object-contain { object-fit: contain; }
.object-fill    { object-fit: fill; }

.object-center { object-position: center; }
.object-top    { object-position: top; }
.object-bottom { object-position: bottom; }

/* ============================================================
   BACKDROP FILTERS
   ============================================================ */

.blur-sm { backdrop-filter: blur(4px); -webkit-backdrop-filter: blur(4px); }
.blur    { backdrop-filter: blur(12px); -webkit-backdrop-filter: blur(12px); }
.blur-lg { backdrop-filter: blur(24px); -webkit-backdrop-filter: blur(24px); }
.blur-xl { backdrop-filter: blur(40px); -webkit-backdrop-filter: blur(40px); }

/* ============================================================
   OUTLINE UTILITIES
   ============================================================ */

.outline-none  { outline: none; }
.outline-white { outline: 1px solid rgba(255,255,255,0.2); }
.outline-grey  { outline: 1px solid var(--grey-700); }

/* ============================================================
   TEXT DECORATION
   ============================================================ */

.underline          { text-decoration: underline; }
.underline-none     { text-decoration: none; }
.line-through       { text-decoration: line-through; }
.underline-offset-2 { text-underline-offset: 2px; }
.underline-offset-4 { text-underline-offset: 4px; }

/* ============================================================
   WHITESPACE
   ============================================================ */

.whitespace-nowrap  { white-space: nowrap; }
.whitespace-pre     { white-space: pre; }
.whitespace-normal  { white-space: normal; }

/* ============================================================
   WORD BREAK
   ============================================================ */

.break-all    { word-break: break-all; }
.break-words  { word-break: break-word; }
.truncate     { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }

/* ============================================================
   LETTER SPACING
   ============================================================ */

.tracking-tight  { letter-spacing: -0.04em; }
.tracking-normal { letter-spacing: 0; }
.tracking-wide   { letter-spacing: 0.08em; }
.tracking-wider  { letter-spacing: 0.16em; }
.tracking-widest { letter-spacing: 0.3em; }

/* ============================================================
   LINE HEIGHT
   ============================================================ */

.leading-none   { line-height: 1; }
.leading-tight  { line-height: 1.25; }
.leading-snug   { line-height: 1.4; }
.leading-normal { line-height: 1.6; }
.leading-relaxed { line-height: 1.75; }
.leading-loose  { line-height: 2; }

/* ============================================================
   FONT WEIGHT
   ============================================================ */

.font-thin      { font-weight: 100; }
.font-light     { font-weight: 300; }
.font-normal    { font-weight: 400; }
.font-medium    { font-weight: 500; }
.font-semibold  { font-weight: 600; }
.font-bold      { font-weight: 700; }
.font-extrabold { font-weight: 800; }
.font-black     { font-weight: 900; }

/* ============================================================
   FONT SIZE SCALE
   ============================================================ */

.text-2xs { font-size: 9px; }
.text-xs  { font-size: 11px; }
.text-sm  { font-size: 12px; }
.text-base { font-size: 14px; }
.text-md  { font-size: 16px; }
.text-lg  { font-size: 18px; }
.text-xl  { font-size: 22px; }
.text-2xl { font-size: 28px; }
.text-3xl { font-size: 36px; }
.text-4xl { font-size: 48px; }
.text-5xl { font-size: 64px; }
.text-6xl { font-size: 80px; }

/* ============================================================
   DISPLAY
   ============================================================ */

.block        { display: block; }
.inline-block { display: inline-block; }
.inline       { display: inline; }
.hidden       { display: none; }
.grid         { display: grid; }

/* ============================================================
   PADDING EXTENDED
   ============================================================ */

.p-0  { padding: 0; }
.p-4  { padding: 4px; }
.p-8  { padding: 8px; }
.p-12 { padding: 12px; }
.p-16 { padding: 16px; }
.p-24 { padding: 24px; }
.p-32 { padding: 32px; }
.p-40 { padding: 40px; }
.p-48 { padding: 48px; }

.px-4  { padding-left: 4px; padding-right: 4px; }
.px-8  { padding-left: 8px; padding-right: 8px; }
.px-12 { padding-left: 12px; padding-right: 12px; }
.px-16 { padding-left: 16px; padding-right: 16px; }
.px-24 { padding-left: 24px; padding-right: 24px; }
.px-32 { padding-left: 32px; padding-right: 32px; }
.px-48 { padding-left: 48px; padding-right: 48px; }

.py-4  { padding-top: 4px; padding-bottom: 4px; }
.py-8  { padding-top: 8px; padding-bottom: 8px; }
.py-12 { padding-top: 12px; padding-bottom: 12px; }
.py-16 { padding-top: 16px; padding-bottom: 16px; }
.py-24 { padding-top: 24px; padding-bottom: 24px; }
.py-32 { padding-top: 32px; padding-bottom: 32px; }
.py-48 { padding-top: 48px; padding-bottom: 48px; }
.py-64 { padding-top: 64px; padding-bottom: 64px; }

/* ============================================================
   MARGIN EXTENDED
   ============================================================ */

.m-0   { margin: 0; }
.m-4   { margin: 4px; }
.m-8   { margin: 8px; }
.m-auto { margin: auto; }

.mx-4  { margin-left: 4px; margin-right: 4px; }
.mx-8  { margin-left: 8px; margin-right: 8px; }
.mx-16 { margin-left: 16px; margin-right: 16px; }
.mx-24 { margin-left: 24px; margin-right: 24px; }

.my-4  { margin-top: 4px; margin-bottom: 4px; }
.my-8  { margin-top: 8px; margin-bottom: 8px; }
.my-16 { margin-top: 16px; margin-bottom: 16px; }
.my-24 { margin-top: 24px; margin-bottom: 24px; }
.my-32 { margin-top: 32px; margin-bottom: 32px; }
.my-48 { margin-top: 48px; margin-bottom: 48px; }

.mt-0  { margin-top: 0; }
.mb-0  { margin-bottom: 0; }
.ml-auto { margin-left: auto; }
.mr-auto { margin-right: auto; }

/* ============================================================
   CURSOR UTILITIES
   ============================================================ */

.cursor-pointer { cursor: none; }
.cursor-default { cursor: default; }
.cursor-text    { cursor: text; }
.cursor-not-allowed { cursor: not-allowed; }

/* ============================================================
   BORDER UTILITIES EXTENDED
   ============================================================ */

.border-0 { border: none; }
.border   { border: 1px solid var(--grey-800); }
.border-white { border-color: var(--white); }
.border-grey  { border-color: var(--grey-700); }

.border-t { border-top: 1px solid var(--grey-800); }
.border-b { border-bottom: 1px solid var(--grey-800); }
.border-l { border-left: 1px solid var(--grey-800); }
.border-r { border-right: 1px solid var(--grey-800); }

/* ============================================================
   BACKGROUND UTILITIES
   ============================================================ */

.bg-black     { background: var(--black); }
.bg-white     { background: var(--white); }
.bg-grey-900  { background: var(--grey-900); }
.bg-grey-800  { background: var(--grey-800); }
.bg-grey-700  { background: var(--grey-700); }
.bg-transparent { background: transparent; }

/* ============================================================
   COLOR UTILITIES
   ============================================================ */

.text-black    { color: var(--black); }
.text-white    { color: var(--white); }
.text-grey-100 { color: var(--grey-100); }
.text-grey-200 { color: var(--grey-200); }
.text-grey-300 { color: var(--grey-300); }
.text-grey-400 { color: var(--grey-400); }
.text-grey-500 { color: var(--grey-500); }
.text-grey-600 { color: var(--grey-600); }

/* ============================================================
   LAST RULE — END OF STYLESHEET
   ============================================================ */

/* All styles loaded successfully for xeboV2 */


/* ============================================================
   SELECTION & MISC
   ============================================================ */

::selection { background: rgba(255,255,255,0.15); color: var(--white); }

::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: var(--black); }
::-webkit-scrollbar-thumb { background: var(--grey-700); border-radius: 3px; }
::-webkit-scrollbar-thumb:hover { background: var(--grey-500); }

a { cursor: none; }

.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip: rect(0,0,0,0);
  border: 0;
}

/* Divider line */
.divider {
  width: 100%;
  height: 1px;
  background: linear-gradient(90deg, transparent, var(--grey-700), transparent);
  margin: 0;
}

/* Tag chip */
.tag {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 4px 10px;
  border: 1px solid var(--grey-700);
  border-radius: 2px;
  font-family: var(--font-mono);
  font-size: 9px;
  letter-spacing: 0.15em;
  text-transform: uppercase;
  color: var(--grey-400);
}

.tag svg {
  width: 11px;
  height: 11px;
  stroke: currentColor;
  fill: none;
  stroke-width: 1.5;
}

.tags-row {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
  margin-top: 24px;
}

/* Code block */
.code-block {
  background: var(--black);
  border: 1px solid var(--grey-800);
  border-radius: 3px;
  padding: 20px 24px;
  font-family: var(--font-mono);
  font-size: 12px;
  color: var(--grey-300);
  line-height: 1.6;
  position: relative;
  overflow: hidden;
}

.code-block::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  bottom: 0;
  width: 3px;
  background: linear-gradient(to bottom, var(--grey-600), var(--grey-800));
}

.code-keyword { color: #d4d4d4; }
.code-string { color: #9a9a9a; }
.code-func { color: #c0c0c0; }
.code-comment { color: #555; font-style: italic; }

</style>
</head>
<body>

<!-- LOADER -->
<div id="loader">
  <div class="loader-logo">xebo<span style="color:var(--grey-400)">V2</span></div>
  <div class="loader-bar-wrap"><div class="loader-bar"></div></div>
  <div class="loader-text">Initializing executor...</div>
</div>

<!-- SCROLL PROGRESS -->
<div id="scroll-progress"></div>

<!-- CUSTOM CURSOR -->
<div class="cursor-dot"></div>
<div class="cursor-ring"></div>

<!-- LIGHTBOX -->
<div id="lightbox">
  <img class="lightbox-img" id="lightbox-img" src="" alt="">
  <button class="lightbox-close" id="lightbox-close">
    <svg viewBox="0 0 24 24"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
  </button>
</div>

<!-- TOAST CONTAINER -->
<div id="toast"></div>

<!-- MOBILE MENU -->
<div class="mobile-menu" id="mobile-menu">
  <a href="#features" onclick="closeMobileMenu()">Features</a>
  <a href="#demo" onclick="closeMobileMenu()">Demo</a>
  <a href="#download" onclick="closeMobileMenu()">Download</a>
  <a href="#gallery" onclick="closeMobileMenu()">Gallery</a>
  <a href="#about" onclick="closeMobileMenu()">About</a>
</div>

<!-- NAVBAR -->
<nav id="navbar">
  <a href="#hero" class="nav-logo">xebo</a>
  <ul class="nav-links">
    <li><a href="#features">Features</a></li>
    <li><a href="#demo">Demo</a></li>
    <li><a href="#how">Guide</a></li>
    <li><a href="#gallery">Gallery</a></li>
    <li><a href="#about">About</a></li>
    <li><a href="#download" class="nav-cta">Download</a></li>
  </ul>
  <div class="hamburger" id="hamburger" onclick="toggleMobileMenu()">
    <span></span>
    <span></span>
    <span></span>
  </div>
</nav>

<!-- ============================================================ HERO -->
<section id="hero">
  <div class="hero-grid-bg"></div>
  <div class="hero-glow"></div>
  <div class="parallax-lines" aria-hidden="true">
    <div class="parallax-line" style="left:15%"></div>
    <div class="parallax-line" style="left:35%"></div>
    <div class="parallax-line" style="left:60%"></div>
    <div class="parallax-line" style="left:80%"></div>
  </div>

  <div class="hero-eyebrow">Roblox Executor — Version 2.0</div>

  <h1 class="hero-title">
    xebo
    <span class="hero-title-sub">Roblox Script Executor</span>
  </h1>

  <p class="hero-desc">
    xeboV2 is a next-generation Roblox script executor engineered for performance, stability, and a seamless user experience. Execute any Lua script with precision, speed, and style.
  </p>

  <div class="tags-row" style="opacity:0;transform:translateY(20px);animation:fade-up 0.8s ease forwards 0.85s">
    <span class="tag">
      <svg viewBox="0 0 24 24"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
      High Performance
    </span>
    <span class="tag">
      <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
      Secure
    </span>
    <span class="tag">
      <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
      Undetected
    </span>
    <span class="tag">
      <svg viewBox="0 0 24 24"><path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/></svg>
      Fast Inject
    </span>
  </div>

  <div class="hero-actions">
    <a href="#download" class="btn-primary">
      <svg viewBox="0 0 24 24" style="width:18px;height:18px;stroke:var(--black);fill:none;stroke-width:2"><path d="M21 15v4a2 2 0 01-2 2H5a2 2 0 01-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>
      <span>Download xeboV2</span>
    </a>
    <a href="#demo" class="btn-secondary">
      <svg viewBox="0 0 24 24" style="width:18px;height:18px;stroke:currentColor;fill:none;stroke-width:2"><circle cx="12" cy="12" r="10"/><polygon points="10 8 16 12 10 16 10 8"/></svg>
      Live Demo
    </a>
  </div>

  <div class="hero-scroll-hint">
    <div class="scroll-line"></div>
    <span class="scroll-hint-text">Scroll to explore</span>
  </div>

  <div class="hero-version-badge">
    <span class="version-label">Current Build</span>
    <span class="version-number">V2</span>
  </div>
</section>

<!-- STATS BAR -->
<div id="stats">
  <div class="stats-inner">
    <div class="stat-item reveal">
      <div class="stat-number"><span class="counter" data-target="50000">0</span>+</div>
      <div class="stat-label">Active Users</div>
    </div>
    <div class="stat-item reveal reveal-delay-1">
      <div class="stat-number"><span class="counter" data-target="99">0</span>%</div>
      <div class="stat-label">Uptime Rate</div>
    </div>
    <div class="stat-item reveal reveal-delay-2">
      <div class="stat-number"><span class="counter" data-target="2500">0</span>+</div>
      <div class="stat-label">Supported Scripts</div>
    </div>
    <div class="stat-item reveal reveal-delay-3">
      <div class="stat-number"><span class="counter" data-target="24">0</span>/7</div>
      <div class="stat-label">Always Online</div>
    </div>
  </div>
</div>

<!-- MARQUEE -->
<div class="marquee-wrap" aria-hidden="true">
  <div class="marquee-track">
    <div class="marquee-item">xeboV2 <span class="marquee-dot"></span></div>
    <div class="marquee-item">Roblox Executor <span class="marquee-dot"></span></div>
    <div class="marquee-item">Lua Scripts <span class="marquee-dot"></span></div>
    <div class="marquee-item">Fast Inject <span class="marquee-dot"></span></div>
    <div class="marquee-item">Undetected <span class="marquee-dot"></span></div>
    <div class="marquee-item">VibeMenu <span class="marquee-dot"></span></div>
    <div class="marquee-item">xeboV2 <span class="marquee-dot"></span></div>
    <div class="marquee-item">Roblox Executor <span class="marquee-dot"></span></div>
    <div class="marquee-item">Lua Scripts <span class="marquee-dot"></span></div>
    <div class="marquee-item">Fast Inject <span class="marquee-dot"></span></div>
    <div class="marquee-item">Undetected <span class="marquee-dot"></span></div>
    <div class="marquee-item">VibeMenu <span class="marquee-dot"></span></div>
    <!-- dupe for seamless loop -->
    <div class="marquee-item">xeboV2 <span class="marquee-dot"></span></div>
    <div class="marquee-item">Roblox Executor <span class="marquee-dot"></span></div>
    <div class="marquee-item">Lua Scripts <span class="marquee-dot"></span></div>
    <div class="marquee-item">Fast Inject <span class="marquee-dot"></span></div>
    <div class="marquee-item">Undetected <span class="marquee-dot"></span></div>
    <div class="marquee-item">VibeMenu <span class="marquee-dot"></span></div>
  </div>
</div>

<!-- ============================================================ FEATURES -->
<section id="features">
  <div class="features-header">
    <div class="section-label reveal">Core Features</div>
    <h2 class="section-title reveal reveal-delay-1">Built for power.<br>Designed for you.</h2>
    <p class="section-sub reveal reveal-delay-2">xeboV2 delivers a robust execution engine wrapped in a minimal, elegant interface — everything you need, nothing you don't.</p>
  </div>

  <div class="features-grid">

    <div class="feature-card reveal">
      <span class="feature-num">01</span>
      <div class="feature-icon">
        <svg viewBox="0 0 24 24"><path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/></svg>
      </div>
      <h3 class="feature-title">Instant Injection</h3>
      <p class="feature-desc">Sub-100ms script injection directly into the Roblox process. No delays, no hang-ups — your scripts run the moment you hit execute.</p>
    </div>

    <div class="feature-card reveal reveal-delay-1">
      <span class="feature-num">02</span>
      <div class="feature-icon">
        <svg viewBox="0 0 24 24"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg>
      </div>
      <h3 class="feature-title">Full Lua 5.1 Support</h3>
      <p class="feature-desc">Complete Lua 5.1 compatibility with extended Roblox API access. Run any script hub, any custom script, without limitations.</p>
    </div>

    <div class="feature-card reveal reveal-delay-2">
      <span class="feature-num">03</span>
      <div class="feature-icon">
        <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
      </div>
      <h3 class="feature-title">Bypass Protection</h3>
      <p class="feature-desc">Advanced anti-detection layer keeps xeboV2 undetected across Roblox updates. We patch within hours of any detection vector.</p>
    </div>

    <div class="feature-card reveal reveal-delay-3">
      <span class="feature-num">04</span>
      <div class="feature-icon">
        <svg viewBox="0 0 24 24"><polyline points="4 17 10 11 4 5"/><line x1="12" y1="19" x2="20" y2="19"/></svg>
      </div>
      <h3 class="feature-title">Script Hub</h3>
      <p class="feature-desc">Built-in script hub with 2500+ scripts organized by game, category, and popularity. Find, preview, and execute in seconds.</p>
    </div>

    <div class="feature-card reveal reveal-delay-4">
      <span class="feature-num">05</span>
      <div class="feature-icon">
        <svg viewBox="0 0 24 24"><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="18" x2="21" y2="18"/></svg>
      </div>
      <h3 class="feature-title">Auto-Update</h3>
      <p class="feature-desc">Automatic silent updates ensure you always have the latest bypass and features without manual reinstallation.</p>
    </div>

    <div class="feature-card reveal reveal-delay-5">
      <span class="feature-num">06</span>
      <div class="feature-icon">
        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 010 14.14M4.93 4.93a10 10 0 000 14.14"/></svg>
      </div>
      <h3 class="feature-title">Remote Execution</h3>
      <p class="feature-desc">Execute scripts remotely via our cloud console. Monitor, adjust, and re-execute without closing your game session.</p>
    </div>

  </div>
</section>

<!-- ============================================================ DEMO -->
<section id="demo">
  <div class="demo-inner">
    <div class="demo-info">
      <div class="section-label reveal">Live Preview</div>
      <h2 class="section-title reveal reveal-delay-1">Try the<br>executor.</h2>
      <p class="section-sub reveal reveal-delay-2">Interact with the xeboV2 interface below. This is a live demonstration of the VibeMenu script that ships with xeboV2. Navigate tabs, toggle settings, and explore the full feature set before downloading.</p>

      <div class="code-block reveal reveal-delay-3" style="margin-top:40px">
        <span class="code-comment">-- xeboV2 default script</span><br>
        <span class="code-func">loadstring</span>(<span class="code-func">game</span>:<span class="code-func">HttpGet</span>(<br>
        &nbsp;&nbsp;<span class="code-string">"https://raw.githubusercontent.com/Reeu37or/FtapScriptByCPMN/refs/heads/main/VibeMenu.lua"</span>,<br>
        &nbsp;&nbsp;<span class="code-keyword">true</span><br>
        ))()
      </div>

      <div class="tags-row reveal reveal-delay-4">
        <span class="tag"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>Auto-load on inject</span>
        <span class="tag"><svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>Fully tested</span>
      </div>
    </div>

    <!-- DEMO MENU WIDGET -->
    <div class="demo-menu-frame reveal reveal-delay-2">
      <div class="demo-menu-bar">
        <div class="dmb-dot red"></div>
        <div class="dmb-dot yellow"></div>
        <div class="dmb-dot green"></div>
        <span class="dmb-title">VibeMenu — xeboV2</span>
      </div>
      <div class="demo-menu-body">
        <div class="demo-sidebar">
          <div class="demo-nav-item active" data-panel="scripts">
            <svg viewBox="0 0 24 24"><polyline points="4 17 10 11 4 5"/><line x1="12" y1="19" x2="20" y2="19"/></svg>
            Scripts
          </div>
          <div class="demo-nav-item" data-panel="esp">
            <svg viewBox="0 0 24 24"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
            ESP
          </div>
          <div class="demo-nav-item" data-panel="movement">
            <svg viewBox="0 0 24 24"><path d="M5 12h14"/><path d="M12 5l7 7-7 7"/></svg>
            Movement
          </div>
          <div class="demo-nav-item" data-panel="player">
            <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
            Player
          </div>
          <div class="demo-nav-item" data-panel="misc">
            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 010 14.14M4.93 4.93a10 10 0 000 14.14"/></svg>
            Misc
          </div>
          <div class="demo-nav-item" data-panel="settings">
            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 00.33 1.82l.06.06a2 2 0 010 2.83 2 2 0 01-2.83 0l-.06-.06a1.65 1.65 0 00-1.82-.33 1.65 1.65 0 00-1 1.51V21a2 2 0 01-4 0v-.09A1.65 1.65 0 009 19.4a1.65 1.65 0 00-1.82.33l-.06.06a2 2 0 01-2.83-2.83l.06-.06A1.65 1.65 0 004.68 15a1.65 1.65 0 00-1.51-1H3a2 2 0 010-4h.09A1.65 1.65 0 004.6 9a1.65 1.65 0 00-.33-1.82l-.06-.06a2 2 0 012.83-2.83l.06.06A1.65 1.65 0 009 4.68a1.65 1.65 0 001-1.51V3a2 2 0 014 0v.09a1.65 1.65 0 001 1.51 1.65 1.65 0 001.82-.33l.06-.06a2 2 0 012.83 2.83l-.06.06A1.65 1.65 0 0019.4 9a1.65 1.65 0 001.51 1H21a2 2 0 010 4h-.09a1.65 1.65 0 00-1.51 1z"/></svg>
            Settings
          </div>
        </div>

        <div class="demo-content-area">

          <!-- SCRIPTS PANEL -->
          <div class="demo-panel active" id="panel-scripts">
            <div class="demo-panel-title">Script Hub</div>
            <div class="script-grid">
              <button class="script-btn" onclick="demoExec(this,'Aimbot loaded!')">
                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="3"/><line x1="12" y1="2" x2="12" y2="6"/><line x1="12" y1="18" x2="12" y2="22"/><line x1="2" y1="12" x2="6" y2="12"/><line x1="18" y1="12" x2="22" y2="12"/></svg>
                Aimbot
              </button>
              <button class="script-btn" onclick="demoExec(this,'Speed hack enabled!')">
                <svg viewBox="0 0 24 24"><path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/></svg>
                Speed Hack
              </button>
              <button class="script-btn" onclick="demoExec(this,'Fly enabled!')">
                <svg viewBox="0 0 24 24"><path d="M21 16V8a2 2 0 00-1-1.73l-7-4a2 2 0 00-2 0l-7 4A2 2 0 003 8v8a2 2 0 001 1.73l7 4a2 2 0 002 0l7-4A2 2 0 0021 16z"/></svg>
                Fly
              </button>
              <button class="script-btn" onclick="demoExec(this,'NoClip active!')">
                <svg viewBox="0 0 24 24"><rect x="1" y="3" width="15" height="13"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>
                NoClip
              </button>
              <button class="script-btn" onclick="demoExec(this,'Teleport UI opened!')">
                <svg viewBox="0 0 24 24"><polygon points="3 11 22 2 13 21 11 13 3 11"/></svg>
                Teleport
              </button>
              <button class="script-btn" onclick="demoExec(this,'Infinite jump on!')">
                <svg viewBox="0 0 24 24"><polyline points="17 11 12 6 7 11"/><polyline points="17 18 12 13 7 18"/></svg>
                Inf Jump
              </button>
              <button class="script-btn" onclick="demoExec(this,'God mode on!')">
                <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                God Mode
              </button>
              <button class="script-btn" onclick="demoExec(this,'Auto farm started!')">
                <svg viewBox="0 0 24 24"><path d="M3 3h18v18H3zM12 8v8M8 12h8"/></svg>
                Auto Farm
              </button>
            </div>
            <div class="demo-execute-bar">
              <input class="execute-input" id="exec-input" placeholder="Enter custom Lua script...">
              <button class="execute-btn" onclick="executeCustom()">RUN</button>
            </div>
            <div class="console-log" id="console-log">
              <div class="console-line info">[xeboV2] Executor ready.</div>
            </div>
          </div>

          <!-- ESP PANEL -->
          <div class="demo-panel" id="panel-esp">
            <div class="demo-panel-title">ESP / Visuals</div>
            <div class="setting-row">
              <span class="setting-label">Player ESP</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Box ESP</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Name Tags</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Health Bar</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Distance Label</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Chams</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div style="margin-top:12px;display:flex;gap:8px;flex-wrap:wrap">
              <span class="esp-box red-box">Red Team</span>
              <span class="esp-box white-box">White Team</span>
            </div>
          </div>

          <!-- MOVEMENT PANEL -->
          <div class="demo-panel" id="panel-movement">
            <div class="demo-panel-title">Movement Mods</div>
            <div class="setting-row">
              <span class="setting-label">Speed Hack</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Fly Mode</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">NoClip</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Inf Jump</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Anti-AFK</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Low Gravity</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
          </div>

          <!-- PLAYER PANEL -->
          <div class="demo-panel" id="panel-player">
            <div class="demo-panel-title">Player Mods</div>
            <div class="setting-row">
              <span class="setting-label">God Mode</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Inf Health</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Silent Aim</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Aimbot</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Rapid Fire</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Auto Farm</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
          </div>

          <!-- MISC PANEL -->
          <div class="demo-panel" id="panel-misc">
            <div class="demo-panel-title">Miscellaneous</div>
            <div class="setting-row">
              <span class="setting-label">Anti-Kick</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Chat Spy</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Server Hop</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Rejoin Button</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">FPS Boost</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Remove Fog</span>
              <div class="toggle" onclick="this.classList.toggle('on')"></div>
            </div>
          </div>

          <!-- SETTINGS PANEL -->
          <div class="demo-panel" id="panel-settings">
            <div class="demo-panel-title">Executor Settings</div>
            <div class="setting-row">
              <span class="setting-label">Auto-Inject</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Auto-Execute</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Dark Theme</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Console Logs</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Update on Launch</span>
              <div class="toggle on" onclick="this.classList.toggle('on')"></div>
            </div>
            <div class="setting-row">
              <span class="setting-label">Keybind: Insert</span>
              <div style="font-family:var(--font-mono);font-size:11px;color:var(--grey-400);border:1px solid var(--grey-700);padding:4px 10px;border-radius:2px">INS</div>
            </div>
          </div>

        </div><!-- /demo-content-area -->
      </div><!-- /demo-menu-body -->
    </div><!-- /demo-menu-frame -->
  </div>
</section>

<!-- ============================================================ HOW IT WORKS -->
<section id="how">
  <div class="section-label reveal">Quick Start</div>
  <h2 class="section-title reveal reveal-delay-1">Up and running<br>in 4 steps.</h2>

  <div class="how-grid">
    <div class="how-step reveal">
      <div class="how-step-num">1</div>
      <h3 class="how-step-title">Download xeboV2</h3>
      <p class="how-step-desc">Click the download button and save the xeboV2 Lua script file to your device. No installer needed.</p>
    </div>
    <div class="how-step reveal reveal-delay-1">
      <div class="how-step-num">2</div>
      <h3 class="how-step-title">Open Roblox</h3>
      <p class="how-step-desc">Launch Roblox and join any game you want to use the executor in. Any game is supported.</p>
    </div>
    <div class="how-step reveal reveal-delay-2">
      <div class="how-step-num">3</div>
      <h3 class="how-step-title">Inject the Script</h3>
      <p class="how-step-desc">Open your preferred Lua executor, paste or load the xeboV2 script, and hit Execute. The menu will appear.</p>
    </div>
    <div class="how-step reveal reveal-delay-3">
      <div class="how-step-num">4</div>
      <h3 class="how-step-title">Enjoy Features</h3>
      <p class="how-step-desc">Use the full xeboV2 GUI menu to enable features, run scripts, and customize your experience.</p>
    </div>
  </div>
</section>

<!-- ============================================================ DOWNLOAD -->
<section id="download">
  <div class="download-bg-text" aria-hidden="true">XEBO</div>
  <div class="download-inner">
    <div>
      <div class="section-label reveal">Get xeboV2</div>
      <h2 class="download-title reveal reveal-delay-1">Down<br>load.</h2>
      <p class="download-desc reveal reveal-delay-2">
        xeboV2 is available as a free Lua script. Simply download, inject into Roblox, and the full feature menu launches automatically. No license keys, no subscriptions.
      </p>
      <div class="tags-row reveal reveal-delay-3">
        <span class="tag"><svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>Free forever</span>
        <span class="tag"><svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>Safe &amp; clean</span>
        <span class="tag"><svg viewBox="0 0 24 24"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>Always updated</span>
      </div>
    </div>

    <div class="download-card reveal reveal-delay-2">
      <div class="download-card-title">xeboV2 Script</div>
      <div class="download-card-ver">Version 2.0.1 — Latest Build</div>
      <ul class="download-specs">
        <li>
          <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
          VibeMenu included — full GUI on inject
        </li>
        <li>
          <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
          Lua 5.1 compatible script
        </li>
        <li>
          <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
          Auto-updates via GitHub source
        </li>
        <li>
          <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
          Undetected — updated frequently
        </li>
        <li>
          <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
          Works on all Roblox games
        </li>
      </ul>
      <button class="btn-download" onclick="downloadScript()">
        <svg viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 01-2 2H5a2 2 0 01-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>
        Download xeboV2
      </button>
      <div class="download-note">xeboV2.lua — 1.2 KB — Lua script</div>
    </div>
  </div>
</section>

<!-- ============================================================ GALLERY -->
<section id="gallery">
  <div class="gallery-header">
    <div>
      <div class="section-label reveal">Community</div>
      <h2 class="section-title reveal reveal-delay-1">Gallery</h2>
      <p class="section-sub reveal reveal-delay-2">Screenshots shared by the xeboV2 community. Upload your own and it will appear within 3 seconds.</p>
    </div>
    <div class="reveal reveal-delay-3">
      <input type="file" id="gallery-input" accept="image/*" onchange="handleGalleryUpload(event)">
      <label for="gallery-input" class="gallery-upload-btn">
        <svg viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 01-2 2H5a2 2 0 01-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg>
        Upload Screenshot
      </label>
    </div>
  </div>

  <div class="gallery-grid" id="gallery-grid">
    <div class="gallery-empty-state" id="gallery-empty">
      <div class="gallery-empty-icon">
        <svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><circle cx="8.5" cy="8.5" r="1.5"/><polyline points="21 15 16 10 5 21"/></svg>
      </div>
      <div class="gallery-empty-title">No screenshots yet</div>
      <div class="gallery-empty-sub">Be the first to share your xeboV2 experience. Upload a screenshot above.</div>
    </div>
  </div>

  <div class="gallery-refresh-status">
    <div class="refresh-dot"></div>
    <span>Gallery refreshes every 3 seconds</span>
    <span id="gallery-count" style="margin-left:16px;color:var(--grey-500)">0 images</span>
  </div>
</section>

<!-- ============================================================ ABOUT -->
<section id="about">
  <div class="about-inner">
    <div class="about-visual reveal">
      <div class="about-logo-big">
        <div class="logo-ring"></div>
        <div class="logo-ring"></div>
        <div class="logo-ring"></div>
        <div class="logo-center">
          <div class="logo-center-text">xebo</div>
          <div class="logo-center-sub">V2 Executor</div>
        </div>
      </div>
    </div>

    <div>
      <div class="section-label reveal">About</div>
      <h2 class="section-title reveal reveal-delay-1">What is<br>xeboV2?</h2>
      <p class="section-sub reveal reveal-delay-2">xeboV2 is a professional-grade Roblox script executor designed for players who demand performance and reliability. Built on a custom Lua runtime with an advanced injection layer, xeboV2 delivers unmatched stability and compatibility across all Roblox games and updates.</p>

      <div class="about-facts reveal reveal-delay-3">
        <div class="about-fact">
          <div class="about-fact-title">Powerful Execution Engine</div>
          <div class="about-fact-text">Our V2 engine supports the full Roblox Lua API surface, including custom closures, upvalue manipulation, and deferred execution queues for complex script pipelines.</div>
        </div>
        <div class="about-fact">
          <div class="about-fact-title">Regular Bypass Updates</div>
          <div class="about-fact-text">When Roblox patches a detection vector, our team typically ships a fix within 2–6 hours. Auto-update ensures you always have the latest protection.</div>
        </div>
        <div class="about-fact">
          <div class="about-fact-title">Community Driven</div>
          <div class="about-fact-text">xeboV2 is shaped by user feedback. Join our community, request features, report issues, and shape the roadmap of future releases.</div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ============================================================ TESTIMONIALS -->
<section id="testimonials">
  <div class="section-label reveal">Community Reviews</div>
  <h2 class="section-title reveal reveal-delay-1">What players say.</h2>
  <p class="section-sub reveal reveal-delay-2">Real reviews from the xeboV2 community. Join 50,000+ users who rely on xeboV2 every day.</p>

  <div class="testimonials-grid">

    <div class="testimonial-card reveal">
      <div class="testimonial-stars">
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
      </div>
      <div class="testimonial-quote">Honestly the cleanest executor UI I've ever used. The injection is instant and I've never had a detection issue. xeboV2 is now my default.</div>
      <div class="testimonial-author">
        <div class="testimonial-avatar">K</div>
        <div>
          <div class="testimonial-name">KryptX_RBX</div>
          <div class="testimonial-role">Roblox scripter — 3 years</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card reveal reveal-delay-1">
      <div class="testimonial-stars">
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
      </div>
      <div class="testimonial-quote">VibeMenu is genuinely impressive. The ESP and aimbot sections work perfectly. The whole thing loaded in under two seconds after injection. Highly recommended.</div>
      <div class="testimonial-author">
        <div class="testimonial-avatar">N</div>
        <div>
          <div class="testimonial-name">NovaxScript</div>
          <div class="testimonial-role">Script developer</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card reveal reveal-delay-2">
      <div class="testimonial-stars">
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
      </div>
      <div class="testimonial-quote">Been using xeboV2 for six months now. Team pushes updates same day as Roblox patches, which is insane. The auto-update feature means I never have to do anything manually.</div>
      <div class="testimonial-author">
        <div class="testimonial-avatar">V</div>
        <div>
          <div class="testimonial-name">VoidRunner99</div>
          <div class="testimonial-role">Community member</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card reveal reveal-delay-3">
      <div class="testimonial-stars">
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24" style="fill:var(--grey-700)"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
      </div>
      <div class="testimonial-quote">Minimal and clean design. No bloat. Just open, inject, and it works. The script hub built in is a huge bonus — saves me from hunting down scripts every session.</div>
      <div class="testimonial-author">
        <div class="testimonial-avatar">Z</div>
        <div>
          <div class="testimonial-name">ZeroGravX</div>
          <div class="testimonial-role">Casual player</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card reveal reveal-delay-4">
      <div class="testimonial-stars">
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
      </div>
      <div class="testimonial-quote">The fact that it's completely free and still outperforms paid alternatives is wild. xeboV2 changed how I use Roblox entirely. The fly and teleport scripts alone are worth it.</div>
      <div class="testimonial-author">
        <div class="testimonial-avatar">R</div>
        <div>
          <div class="testimonial-name">RiftHacker</div>
          <div class="testimonial-role">Power user</div>
        </div>
      </div>
    </div>

    <div class="testimonial-card reveal reveal-delay-5">
      <div class="testimonial-stars">
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
        <svg viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
      </div>
      <div class="testimonial-quote">Switched from three other executors to xeboV2 and never looked back. Support in the Discord is quick and the team actually listens to feature requests.</div>
      <div class="testimonial-author">
        <div class="testimonial-avatar">S</div>
        <div>
          <div class="testimonial-name">ShadowExec</div>
          <div class="testimonial-role">Discord mod</div>
        </div>
      </div>
    </div>

  </div>
</section>

<!-- ============================================================ REQUIREMENTS -->
<section id="requirements">
  <div class="section-label reveal">System Info</div>
  <h2 class="section-title reveal reveal-delay-1">Requirements.</h2>
  <p class="section-sub reveal reveal-delay-2">xeboV2 is designed to be lightweight and run on virtually any modern system capable of running Roblox.</p>

  <div class="requirements-grid">
    <div class="requirement-block reveal">
      <div class="req-block-title">
        <svg viewBox="0 0 24 24"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg>
        Minimum Requirements
      </div>
      <ul class="req-list">
        <li><span class="req-key">Operating System</span><span class="req-val">Windows 8.1 / 10 / 11</span></li>
        <li><span class="req-key">RAM</span><span class="req-val">4 GB</span></li>
        <li><span class="req-key">CPU</span><span class="req-val">Dual-core 2.0 GHz</span></li>
        <li><span class="req-key">Storage</span><span class="req-val">5 MB free</span></li>
        <li><span class="req-key">Roblox Version</span><span class="req-val">Latest required</span></li>
        <li><span class="req-key">Internet</span><span class="req-val">Required for injection</span></li>
      </ul>
    </div>
    <div class="requirement-block reveal reveal-delay-1">
      <div class="req-block-title">
        <svg viewBox="0 0 24 24"><path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/></svg>
        Recommended Setup
      </div>
      <ul class="req-list">
        <li><span class="req-key">Operating System</span><span class="req-val good">Windows 10/11 64-bit</span></li>
        <li><span class="req-key">RAM</span><span class="req-val good">8 GB or more</span></li>
        <li><span class="req-key">CPU</span><span class="req-val good">Quad-core 3.0 GHz+</span></li>
        <li><span class="req-key">GPU</span><span class="req-val good">DirectX 11 compatible</span></li>
        <li><span class="req-key">Antivirus</span><span class="req-val">Whitelist xeboV2.lua</span></li>
        <li><span class="req-key">Executor</span><span class="req-val good">Any UNC-compatible exec</span></li>
      </ul>
    </div>
  </div>
</section>

<!-- ============================================================ CHANGELOG -->
<section id="changelog">
  <div class="changelog-inner">
    <div class="changelog-sidebar">
      <div class="section-label reveal">Updates</div>
      <h2 class="changelog-title reveal reveal-delay-1">Change<br>log.</h2>
      <p class="changelog-sub reveal reveal-delay-2">We ship updates frequently. Below is the full version history of xeboV2 with all changes, fixes, and additions.</p>
    </div>

    <div class="changelog-list reveal">

      <div class="changelog-entry">
        <div class="changelog-dot"></div>
        <div class="changelog-entry-header">
          <span class="changelog-version">v2.0.1</span>
          <span class="changelog-date">March 2024</span>
          <span class="changelog-badge badge-latest">Latest</span>
        </div>
        <ul class="changelog-items">
          <li class="new">Added new VibeMenu GUI with improved tab navigation and smoother animations.</li>
          <li class="new">Added auto-farm detection bypass for popular games including Blox Fruits and Pet Simulator.</li>
          <li class="new">Added remote execution console via cloud API.</li>
          <li class="fix">Fixed crash on injection in games with custom CoreGui modifications.</li>
          <li class="fix">Fixed ESP flickering issue when more than 16 players are in the server.</li>
          <li class="fix">Fixed aimbot prediction at high ping values above 200ms.</li>
        </ul>
      </div>

      <div class="changelog-entry">
        <div class="changelog-dot"></div>
        <div class="changelog-entry-header">
          <span class="changelog-version">v2.0.0</span>
          <span class="changelog-date">February 2024</span>
          <span class="changelog-badge badge-stable">Stable</span>
        </div>
        <ul class="changelog-items">
          <li class="new">Full rewrite of the injection engine — V2 architecture, 3x faster injection.</li>
          <li class="new">Introduced VibeMenu as the default script bundle.</li>
          <li class="new">Added Script Hub with 2500+ curated scripts organized by game.</li>
          <li class="new">New Settings panel with keybind customization and theme options.</li>
          <li class="fix">Resolved all V1 memory leak issues on extended session play.</li>
          <li class="remove">Removed legacy V1 injection method that was detected by Byfron.</li>
        </ul>
      </div>

      <div class="changelog-entry">
        <div class="changelog-dot"></div>
        <div class="changelog-entry-header">
          <span class="changelog-version">v1.9.3</span>
          <span class="changelog-date">January 2024</span>
          <span class="changelog-badge badge-stable">Archive</span>
        </div>
        <ul class="changelog-items">
          <li class="fix">Emergency bypass patch following Roblox Byfron update January 17.</li>
          <li class="fix">Fixed anti-AFK module not working in some game experiences.</li>
          <li class="new">Added server-hop functionality with cooldown protection.</li>
        </ul>
      </div>

      <div class="changelog-entry">
        <div class="changelog-dot"></div>
        <div class="changelog-entry-header">
          <span class="changelog-version">v1.9.0</span>
          <span class="changelog-date">December 2023</span>
          <span class="changelog-badge badge-stable">Archive</span>
        </div>
        <ul class="changelog-items">
          <li class="new">Added infinite jump, fly, and no-clip to the core feature set.</li>
          <li class="new">Initial ESP module with player boxes and name tags.</li>
          <li class="new">First public release of the aimbot module with FOV slider.</li>
          <li class="fix">Performance optimizations reducing average CPU usage by 18%.</li>
        </ul>
      </div>

    </div>
  </div>
</section>

<!-- ============================================================ FAQ -->
<section id="faq">
  <div class="faq-inner">
    <div class="faq-sidebar">
      <div class="section-label reveal">Help</div>
      <h2 class="faq-sidebar-title reveal reveal-delay-1">Frequently asked.</h2>
      <p class="faq-sidebar-sub reveal reveal-delay-2">Everything you need to know about xeboV2. Can't find what you're looking for? Join our Discord.</p>
      <a href="#" class="faq-contact-link reveal reveal-delay-3">
        Join Discord
        <svg viewBox="0 0 24 24" style="width:14px;height:14px;stroke:currentColor;fill:none;stroke-width:2"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>
      </a>
    </div>

    <div class="faq-list reveal reveal-delay-1">

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">Is xeboV2 free to use?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Yes, xeboV2 is completely free. There are no premium tiers, no subscription fees, and no hidden paywalls. Download the script, inject it with any Lua executor, and the full VibeMenu GUI loads automatically with every feature unlocked.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">Will xeboV2 get my account banned?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">xeboV2 includes a continuously updated bypass layer that keeps it undetected by Roblox's Byfron anti-cheat. However, as with any executor, there is always an inherent risk associated with using scripts in online games. We recommend using an alternate account when testing new scripts, and always keeping xeboV2 updated to the latest version which contains the most recent bypass patches.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">Which executor should I use with xeboV2?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">xeboV2 is a Lua script that works with any UNC-compatible Roblox executor. We recommend using executors that are actively maintained and support the full Roblox UNC API. The xeboV2 script is tested on the most popular executors available in the community to ensure full compatibility.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">How do I update xeboV2?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">xeboV2 updates automatically. The script fetches the latest version directly from our GitHub repository every time it is executed, using game:HttpGet. This means you always run the most current version without needing to re-download anything. Simply re-execute the same script and updates are applied instantly.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">Does xeboV2 work on all Roblox games?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">The core xeboV2 features including movement mods, ESP, and player modifications work across all Roblox games. Some game-specific scripts in the hub are targeted at specific games such as Blox Fruits, Pet Simulator X, and other popular titles. The VibeMenu GUI and all universal features work in every Roblox experience.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">My antivirus is flagging the script. Is it safe?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">xeboV2 is a plain Lua text script (xeboV2.lua) — not an executable. It cannot interact with your operating system. Some antivirus software may flag scripts that perform HTTP requests or interact with games, but this is a false positive. You can verify the script contents yourself by opening it in any text editor before executing it.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">How do I open the VibeMenu GUI in-game?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">After injecting xeboV2 the menu opens automatically. If you accidentally close it, the default keybind to re-open VibeMenu is the Insert key on your keyboard. You can change this keybind from the Settings tab inside the menu. The menu can be dragged, resized, and minimized during gameplay.</div>
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-question" onclick="toggleFaq(this)">
          <span class="faq-q-text">Can I submit my own scripts to the hub?</span>
          <div class="faq-icon">
            <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
          </div>
        </div>
        <div class="faq-answer">
          <div class="faq-answer-inner">Yes! We welcome community script submissions. Join our Discord server and navigate to the script-submissions channel. All scripts are reviewed by our moderation team before being added to the hub to ensure they are safe, functional, and of good quality. Accepted contributors receive a special role in the Discord.</div>
        </div>
      </div>

    </div>
  </div>
</section>

<!-- ============================================================ CTA BANNER -->
<div id="cta-banner">
  <div class="cta-banner-bg"></div>
  <div class="cta-banner-inner">
    <div class="cta-banner-text">
      <div class="section-label reveal">Community</div>
      <h2 class="cta-banner-title reveal reveal-delay-1">Join the<br>Discord.</h2>
      <p class="cta-banner-sub reveal reveal-delay-2">50,000+ members. Script help, update announcements, feature requests, and exclusive early-access builds.</p>
    </div>
    <a href="#" class="cta-discord-btn reveal reveal-delay-2">
      <svg viewBox="0 0 24 24"><path d="M20.317 4.37a19.791 19.791 0 00-4.885-1.515.074.074 0 00-.079.037c-.21.375-.444.864-.608 1.25a18.27 18.27 0 00-5.487 0 12.64 12.64 0 00-.617-1.25.077.077 0 00-.079-.037A19.736 19.736 0 003.677 4.37a.07.07 0 00-.032.027C.533 9.046-.32 13.58.099 18.057.1 18.079.11 18.1.128 18.11a19.9 19.9 0 005.993 3.03.078.078 0 00.084-.028c.462-.63.874-1.295 1.226-1.994.021-.04.003-.088-.041-.106a13.107 13.107 0 01-1.872-.892.077.077 0 01-.008-.128 10.2 10.2 0 00.372-.292.074.074 0 01.077-.01c3.928 1.793 8.18 1.793 12.062 0a.074.074 0 01.078.01c.12.098.246.198.373.292a.077.077 0 01-.006.127 12.299 12.299 0 01-1.873.892.077.077 0 00-.041.107c.36.698.772 1.362 1.225 1.993a.076.076 0 00.084.028 19.839 19.839 0 006.002-3.03.077.077 0 00.032-.054c.5-5.177-.838-9.674-3.549-13.66a.061.061 0 00-.031-.03z"/></svg>
      Join Discord Server
    </a>
  </div>
</div>

<!-- MARQUEE 2 -->
<div class="marquee-wrap" aria-hidden="true">
  <div class="marquee-track" style="animation-direction:reverse;animation-duration:30s">
    <div class="marquee-item">Undetected <span class="marquee-dot"></span></div>
    <div class="marquee-item">Free Download <span class="marquee-dot"></span></div>
    <div class="marquee-item">Fast Inject <span class="marquee-dot"></span></div>
    <div class="marquee-item">Script Hub <span class="marquee-dot"></span></div>
    <div class="marquee-item">Auto-Bypass <span class="marquee-dot"></span></div>
    <div class="marquee-item">xeboV2 <span class="marquee-dot"></span></div>
    <div class="marquee-item">Undetected <span class="marquee-dot"></span></div>
    <div class="marquee-item">Free Download <span class="marquee-dot"></span></div>
    <div class="marquee-item">Fast Inject <span class="marquee-dot"></span></div>
    <div class="marquee-item">Script Hub <span class="marquee-dot"></span></div>
    <div class="marquee-item">Auto-Bypass <span class="marquee-dot"></span></div>
    <div class="marquee-item">xeboV2 <span class="marquee-dot"></span></div>
  </div>
</div>

<!-- ============================================================ FOOTER -->
<footer id="footer">
  <div class="footer-top">
    <div>
      <div class="footer-brand-logo">xebo<span style="color:var(--grey-600)">V2</span></div>
      <p class="footer-brand-desc">Next-generation Roblox script executor. Built for performance, designed for everyone.</p>
    </div>
    <div>
      <div class="footer-col-title">Navigation</div>
      <ul class="footer-links">
        <li><a href="#features">Features</a></li>
        <li><a href="#demo">Demo</a></li>
        <li><a href="#how">Guide</a></li>
        <li><a href="#download">Download</a></li>
        <li><a href="#gallery">Gallery</a></li>
      </ul>
    </div>
    <div>
      <div class="footer-col-title">Resources</div>
      <ul class="footer-links">
        <li><a href="#">Script Hub</a></li>
        <li><a href="#">Documentation</a></li>
        <li><a href="#">Changelog</a></li>
        <li><a href="#">Status</a></li>
      </ul>
    </div>
    <div>
      <div class="footer-col-title">Community</div>
      <ul class="footer-links">
        <li><a href="#">Discord Server</a></li>
        <li><a href="#">GitHub</a></li>
        <li><a href="#">YouTube</a></li>
        <li><a href="#">Twitter / X</a></li>
      </ul>
    </div>
  </div>
  <div class="footer-bottom">
    <div class="footer-copy">2024 xeboV2 — All rights reserved</div>
    <div class="footer-socials">
      <a href="#" class="footer-social-link" title="Discord">
        <svg viewBox="0 0 24 24"><path d="M20.317 4.37a19.791 19.791 0 00-4.885-1.515.074.074 0 00-.079.037c-.21.375-.444.864-.608 1.25a18.27 18.27 0 00-5.487 0 12.64 12.64 0 00-.617-1.25.077.077 0 00-.079-.037A19.736 19.736 0 003.677 4.37a.07.07 0 00-.032.027C.533 9.046-.32 13.58.099 18.057.1 18.079.11 18.1.128 18.11a19.9 19.9 0 005.993 3.03.078.078 0 00.084-.028c.462-.63.874-1.295 1.226-1.994a.076.076 0 00-.041-.106 13.107 13.107 0 01-1.872-.892.077.077 0 01-.008-.128 10.2 10.2 0 00.372-.292.074.074 0 01.077-.01c3.928 1.793 8.18 1.793 12.062 0a.074.074 0 01.078.01c.12.098.246.198.373.292a.077.077 0 01-.006.127 12.299 12.299 0 01-1.873.892.077.077 0 00-.041.107c.36.698.772 1.362 1.225 1.993a.076.076 0 00.084.028 19.839 19.839 0 006.002-3.03.077.077 0 00.032-.054c.5-5.177-.838-9.674-3.549-13.66a.061.061 0 00-.031-.03z"/></svg>
      </a>
      <a href="#" class="footer-social-link" title="GitHub">
        <svg viewBox="0 0 24 24"><path d="M9 19c-5 1.5-5-2.5-7-3m14 6v-3.87a3.37 3.37 0 00-.94-2.61c3.14-.35 6.44-1.54 6.44-7A5.44 5.44 0 0020 4.77 5.07 5.07 0 0019.91 1S18.73.65 16 2.48a13.38 13.38 0 00-7 0C6.27.65 5.09 1 5.09 1A5.07 5.07 0 005 4.77a5.44 5.44 0 00-1.5 3.78c0 5.42 3.3 6.61 6.44 7A3.37 3.37 0 009 18.13V22"/></svg>
      </a>
      <a href="#" class="footer-social-link" title="YouTube">
        <svg viewBox="0 0 24 24"><path d="M22.54 6.42a2.78 2.78 0 00-1.95-1.96C18.88 4 12 4 12 4s-6.88 0-8.59.46A2.78 2.78 0 001.46 6.42 29 29 0 001 12a29 29 0 00.46 5.58 2.78 2.78 0 001.95 1.95C5.12 20 12 20 12 20s6.88 0 8.59-.47a2.78 2.78 0 001.95-1.95A29 29 0 0023 12a29 29 0 00-.46-5.58z"/><polygon points="9.75 15.02 15.5 12 9.75 8.98 9.75 15.02"/></svg>
      </a>
      <a href="#" class="footer-social-link" title="Twitter / X">
        <svg viewBox="0 0 24 24"><path d="M4 4l16 16M4 20L20 4"/></svg>
      </a>
    </div>
  </div>
</footer>

<!-- ============================================================ JS -->
<script>
/* ====================================================
   LOADER
   ==================================================== */
window.addEventListener('load', () => {
  setTimeout(() => {
    document.getElementById('loader').classList.add('hide');
  }, 2200);
});

/* ====================================================
   CUSTOM CURSOR
   ==================================================== */
const dot = document.querySelector('.cursor-dot');
const ring = document.querySelector('.cursor-ring');
let ringX = 0, ringY = 0, dotX = 0, dotY = 0;
let mouseX = 0, mouseY = 0;

document.addEventListener('mousemove', e => {
  mouseX = e.clientX;
  mouseY = e.clientY;
  dotX = mouseX;
  dotY = mouseY;
  dot.style.left = dotX + 'px';
  dot.style.top = dotY + 'px';
});

function animateRing() {
  ringX += (mouseX - ringX) * 0.12;
  ringY += (mouseY - ringY) * 0.12;
  ring.style.left = ringX + 'px';
  ring.style.top = ringY + 'px';
  requestAnimationFrame(animateRing);
}
animateRing();

const hoverEls = document.querySelectorAll('a, button, .toggle, .demo-nav-item, .script-btn, .gallery-item, .feature-card');
hoverEls.forEach(el => {
  el.addEventListener('mouseenter', () => { dot.classList.add('hover'); ring.classList.add('hover'); });
  el.addEventListener('mouseleave', () => { dot.classList.remove('hover'); ring.classList.remove('hover'); });
});

/* ====================================================
   SCROLL PROGRESS
   ==================================================== */
window.addEventListener('scroll', () => {
  const scrollTop = window.scrollY;
  const docHeight = document.documentElement.scrollHeight - window.innerHeight;
  const progress = (scrollTop / docHeight) * 100;
  document.getElementById('scroll-progress').style.width = progress + '%';

  // Navbar scroll class
  const nav = document.getElementById('navbar');
  if (scrollTop > 60) nav.classList.add('scrolled');
  else nav.classList.remove('scrolled');
});

/* ====================================================
   REVEAL ON SCROLL
   ==================================================== */
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) entry.target.classList.add('visible');
  });
}, { threshold: 0.1 });

document.querySelectorAll('.reveal').forEach(el => revealObserver.observe(el));

/* ====================================================
   COUNTER ANIMATION
   ==================================================== */
function animateCounter(el, target, suffix) {
  let current = 0;
  const increment = target / 60;
  const step = () => {
    current += increment;
    if (current >= target) { el.textContent = target.toLocaleString(); return; }
    el.textContent = Math.floor(current).toLocaleString();
    requestAnimationFrame(step);
  };
  step();
}

const counterObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.querySelectorAll('.counter').forEach(c => {
        const target = parseInt(c.dataset.target);
        animateCounter(c, target);
      });
      counterObserver.unobserve(entry.target);
    }
  });
}, { threshold: 0.3 });

const statsSection = document.getElementById('stats');
if (statsSection) counterObserver.observe(statsSection);

/* ====================================================
   FEATURE CARD SPOTLIGHT
   ==================================================== */
document.querySelectorAll('.feature-card').forEach(card => {
  card.addEventListener('mousemove', e => {
    const rect = card.getBoundingClientRect();
    const x = ((e.clientX - rect.left) / rect.width) * 100;
    const y = ((e.clientY - rect.top) / rect.height) * 100;
    card.style.setProperty('--mx', x + '%');
    card.style.setProperty('--my', y + '%');
  });
});

/* ====================================================
   DEMO MENU TABS
   ==================================================== */
document.querySelectorAll('.demo-nav-item').forEach(item => {
  item.addEventListener('click', () => {
    const panelId = item.dataset.panel;
    document.querySelectorAll('.demo-nav-item').forEach(i => i.classList.remove('active'));
    document.querySelectorAll('.demo-panel').forEach(p => p.classList.remove('active'));
    item.classList.add('active');
    const panel = document.getElementById('panel-' + panelId);
    if (panel) panel.classList.add('active');
  });
});

/* ====================================================
   DEMO CONSOLE / SCRIPT BUTTONS
   ==================================================== */
function addConsoleLog(msg, type = 'info') {
  const log = document.getElementById('console-log');
  if (!log) return;
  const line = document.createElement('div');
  line.className = 'console-line ' + type;
  const timestamp = new Date().toLocaleTimeString('en-GB', {hour:'2-digit',minute:'2-digit',second:'2-digit'});
  line.textContent = '[' + timestamp + '] ' + msg;
  log.appendChild(line);
  log.scrollTop = log.scrollHeight;
  while (log.children.length > 20) log.removeChild(log.firstChild);
}

function demoExec(btn, msg) {
  document.querySelectorAll('.script-btn').forEach(b => b.classList.remove('active-btn'));
  btn.classList.add('active-btn');
  addConsoleLog(msg, 'success');
  showToast(msg, true);
  setTimeout(() => btn.classList.remove('active-btn'), 1200);
}

function executeCustom() {
  const input = document.getElementById('exec-input');
  const val = (input.value || '').trim();
  if (!val) { addConsoleLog('No script entered.', 'error'); return; }
  addConsoleLog('Executing: ' + val.substring(0, 40) + (val.length > 40 ? '...' : ''), 'info');
  setTimeout(() => addConsoleLog('Script executed successfully.', 'success'), 400);
  input.value = '';
  showToast('Script executed!', true);
}

document.getElementById('exec-input').addEventListener('keydown', e => {
  if (e.key === 'Enter') executeCustom();
});

/* ====================================================
   DOWNLOAD
   ==================================================== */
function downloadScript() {
  const scriptContent = `-- xeboV2 — Roblox Script Executor
-- Version 2.0.1
-- https://xebov2.net

loadstring(game:HttpGet("https://raw.githubusercontent.com/Reeu37or/FtapScriptByCPMN/refs/heads/main/VibeMenu.lua",true))()
`;
  const blob = new Blob([scriptContent], { type: 'text/plain' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = 'xeboV2.lua';
  document.body.appendChild(a);
  a.click();
  document.body.removeChild(a);
  URL.revokeObjectURL(url);
  showToast('xeboV2.lua downloaded!', true);
  addConsoleLog('xeboV2.lua downloaded.', 'success');
}

/* ====================================================
   TOAST NOTIFICATIONS
   ==================================================== */
function showToast(msg, success = true) {
  const container = document.getElementById('toast');
  const toast = document.createElement('div');
  toast.className = 'toast-item';
  toast.innerHTML = `
    <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
    ${msg}
  `;
  container.appendChild(toast);
  requestAnimationFrame(() => { requestAnimationFrame(() => toast.classList.add('show')); });
  setTimeout(() => {
    toast.classList.remove('show');
    setTimeout(() => toast.remove(), 500);
  }, 2800);
}

/* ====================================================
   GALLERY SYSTEM
   ==================================================== */
let galleryImages = [];
let galleryPending = [];

function handleGalleryUpload(event) {
  const files = event.target.files;
  if (!files || !files.length) return;
  Array.from(files).forEach(file => {
    const reader = new FileReader();
    reader.onload = e => {
      galleryPending.push({ src: e.target.result, name: file.name, time: Date.now() });
      showToast('Image uploaded! Appearing in 3s...', true);
    };
    reader.readAsDataURL(file);
  });
  event.target.value = '';
}

function renderGallery() {
  const grid = document.getElementById('gallery-grid');
  const emptyState = document.getElementById('gallery-empty');
  const countEl = document.getElementById('gallery-count');

  // Move pending to active
  if (galleryPending.length > 0) {
    galleryImages.push(...galleryPending);
    galleryPending = [];
  }

  if (galleryImages.length === 0) {
    emptyState.style.display = 'flex';
    countEl.textContent = '0 images';
    return;
  }

  emptyState.style.display = 'none';
  countEl.textContent = galleryImages.length + ' image' + (galleryImages.length !== 1 ? 's' : '');

  // Only add new items (track by time)
  const existingTimes = new Set(Array.from(grid.querySelectorAll('.gallery-item')).map(el => el.dataset.time));
  galleryImages.forEach(img => {
    if (!existingTimes.has(String(img.time))) {
      const item = document.createElement('div');
      item.className = 'gallery-item';
      item.dataset.time = img.time;
      item.innerHTML = `
        <img src="${img.src}" alt="${img.name}" loading="lazy">
        <div class="gallery-item-overlay">
          <div class="gallery-overlay-icon">
            <svg viewBox="0 0 24 24"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
          </div>
        </div>
      `;
      item.addEventListener('click', () => openLightbox(img.src));
      grid.appendChild(item);
      // Re-observe for hover cursor
      item.addEventListener('mouseenter', () => { dot.classList.add('hover'); ring.classList.add('hover'); });
      item.addEventListener('mouseleave', () => { dot.classList.remove('hover'); ring.classList.remove('hover'); });
    }
  });
}

// Refresh every 3 seconds
setInterval(renderGallery, 3000);
renderGallery();

/* ====================================================
   LIGHTBOX
   ==================================================== */
function openLightbox(src) {
  const lb = document.getElementById('lightbox');
  const img = document.getElementById('lightbox-img');
  img.src = src;
  lb.classList.add('open');
  document.body.style.overflow = 'hidden';
}

document.getElementById('lightbox-close').addEventListener('click', closeLightbox);
document.getElementById('lightbox').addEventListener('click', e => {
  if (e.target === document.getElementById('lightbox')) closeLightbox();
});

function closeLightbox() {
  document.getElementById('lightbox').classList.remove('open');
  document.body.style.overflow = '';
}

document.addEventListener('keydown', e => {
  if (e.key === 'Escape') closeLightbox();
});

/* ====================================================
   MOBILE MENU
   ==================================================== */
function toggleMobileMenu() {
  const menu = document.getElementById('mobile-menu');
  const hamburger = document.getElementById('hamburger');
  const isOpen = menu.classList.contains('open');
  menu.classList.toggle('open');
  hamburger.classList.toggle('open');
  document.body.style.overflow = isOpen ? '' : 'hidden';
  const spans = hamburger.querySelectorAll('span');
  if (!isOpen) {
    spans[0].style.transform = 'translateY(6.5px) rotate(45deg)';
    spans[1].style.opacity = '0';
    spans[2].style.transform = 'translateY(-6.5px) rotate(-45deg)';
  } else {
    spans[0].style.transform = '';
    spans[1].style.opacity = '';
    spans[2].style.transform = '';
  }
}

function closeMobileMenu() {
  const menu = document.getElementById('mobile-menu');
  menu.classList.remove('open');
  document.getElementById('hamburger').classList.remove('open');
  document.body.style.overflow = '';
  const spans = document.getElementById('hamburger').querySelectorAll('span');
  spans.forEach(s => { s.style.transform = ''; s.style.opacity = ''; });
}

/* ====================================================
   FAQ ACCORDION
   ==================================================== */
function toggleFaq(questionEl) {
  const item = questionEl.closest('.faq-item');
  const isOpen = item.classList.contains('open');

  // Close all
  document.querySelectorAll('.faq-item.open').forEach(i => i.classList.remove('open'));

  // Open clicked (if it was closed)
  if (!isOpen) item.classList.add('open');
}

/* ====================================================
   PARALLAX ON HERO
   ==================================================== */
window.addEventListener('scroll', () => {
  const scrollY = window.scrollY;
  const gridBg = document.querySelector('.hero-grid-bg');
  const heroGlow = document.querySelector('.hero-glow');
  if (gridBg) gridBg.style.transform = `translateY(${scrollY * 0.3}px)`;
  if (heroGlow) heroGlow.style.transform = `translateY(${scrollY * 0.15}px)`;
});

/* ====================================================
   HERO TITLE GLITCH EFFECT
   ==================================================== */
const heroTitle = document.querySelector('.hero-title');
let glitchInterval;

if (heroTitle) {
  heroTitle.addEventListener('mouseenter', () => {
    let count = 0;
    const original = heroTitle.childNodes[0].textContent;
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    glitchInterval = setInterval(() => {
      if (count >= 6) {
        heroTitle.childNodes[0].textContent = original;
        clearInterval(glitchInterval);
        return;
      }
      let scrambled = '';
      for (let i = 0; i < original.length; i++) {
        scrambled += Math.random() > 0.5 ? chars[Math.floor(Math.random() * chars.length)] : original[i];
      }
      heroTitle.childNodes[0].textContent = scrambled;
      count++;
    }, 50);
  });

  heroTitle.addEventListener('mouseleave', () => {
    clearInterval(glitchInterval);
    heroTitle.childNodes[0].textContent = 'xebo';
  });
}

/* ====================================================
   SMOOTH ANCHOR SCROLL
   ==================================================== */
document.querySelectorAll('a[href^="#"]').forEach(a => {
  a.addEventListener('click', e => {
    const target = document.querySelector(a.getAttribute('href'));
    if (target) {
      e.preventDefault();
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });
});

/* ====================================================
   INITIAL CONSOLE LOG
   ==================================================== */
setTimeout(() => {
  addConsoleLog('xeboV2 Demo initialized.', 'info');
  addConsoleLog('VibeMenu script loaded via GitHub.', 'success');
}, 2500);

console.log('%c xeboV2 %c Executor Loaded', 'background:#fff;color:#000;font-weight:bold;padding:4px 8px;border-radius:2px', 'color:#888;padding:4px');
</script>
</body>
</html>