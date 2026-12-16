<div align="center">

# ⚡ TK Code Studio (`tk_code_studio`)

**Visual in-browser live editing studio and agent skill for local web apps — edit DOM visually, auto-sync back to source code, and queue structural actions for AI coding agents.**

[![GitHub](https://img.shields.io/badge/GitHub-Tharun4743%2FTK__CodeStudio-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Tharun4743/TK_CodeStudio)
[![Node.js](https://img.shields.io/badge/Runtime-Node.js_18%2B_Zero_Deps-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](package.json)
[![Shadow DOM](https://img.shields.io/badge/UI_Overlay-Vanilla_Shadow_DOM-0F172A?style=for-the-badge)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](package.json)

[Skill Instructions](SKILL.md) • [Manifest](package.json) • [GitHub Repository](https://github.com/Tharun4743/TK_CodeStudio)

</div>

---

## 📸 Visual Preview

<div align="center">
<img src="assets/banner.jpg" alt="TK Code Studio — Visual Live Editor Wired Directly to Source Code & AI Agents" width="100%" style="border-radius: 12px;" />
<br/><br/>
<video src="assets/demo.mp4" width="100%" controls autoplay loop muted playsinline>
  <a href="assets/demo.mp4">Watch TK Code Studio Demo Video</a>
</video>
</div>

---

## 🔍 Existing Solutions & Critical Gaps

| Evaluation Dimension | Chrome DevTools | External No-Code Builders | React DevTools | **TK Code Studio (`v1.0.0`)** |
| :--- | :--- | :--- | :--- | :--- |
| **Source File Persistence** | ❌ Lost on page refresh | ❌ Proprietary JSON sync | ❌ Ephemeral runtime state | ✅ **Direct writes to source + `.live/pending.json` agent queue** |
| **Dependency Weight** | Browser built-in | ❌ Heavy npm bundles | Browser extension | ✅ **Zero external npm dependencies (pure Node.js 18+ ESM)** |
| **Style Isolation** | ❌ Page styles mix | ❌ Custom wrappers required | ❌ N/A | ✅ **Strictly isolated `#__live-host` Shadow-DOM editor overlay** |
| **HMR & AI Agent Loop** | ❌ None | ❌ None | ✅ State inspection | ✅ **Transparent WS HMR passthrough + `wait`/`done` queue for AI agents** |

---

## 💡 Proposed Solution

**TK Code Studio** is a zero-dependency Node.js 18+ visual live editor and AI agent skill that bridges browser-based visual editing directly to project source files:

- **Single-Port Vite Dev Plugin (`scripts/vite-plugin.js`)**: Hooks Vite's `configureServer` and `transformIndexHtml` to serve `/__live/client.js`, `/__live/save`, and `/__live/upload-asset` directly on Vite's native port.
- **Dynamic-Port Local Proxy (`scripts/live.mjs`)**: Binds to `127.0.0.1` on an OS-assigned dynamic port, auto-scans common dev ports, proxies WebSocket HMR, injects the Shadow-DOM overlay, and enforces `x-live-token` authentication.
- **Context-Scored Source Matching**: Directly updates plain text and `asset_swap` changes across `.html`, `.jsx`, `.tsx`, `.vue`, `.svelte`, `.astro`, `.mdx`, `.md`, and `.json` files under 500 KB using sibling DOM context disambiguation.
- **AI Agent Structural Queue**: Stages structural operations (`duplicate`, `delete`, `resize`, `move`, `style`, `attr`, `icon_swap`) into `.live/pending.json` for AI coding agents.

---

## Technical Approach & System Architecture

```mermaid
flowchart TD
    Browser["Browser Viewport and Shadow-DOM Overlay (#__live-host)"]
    ViteMode["Vite Dev Plugin (scripts/vite-plugin.js)"]
    ProxyMode["Local Proxy Server (scripts/live.mjs)"]
    Matcher["Context-Scored Source Matcher"]
    SourceFiles["Project Source Files (.tsx, .jsx, .vue, .svelte, .html, .json)"]
    Queue["Agent Structural Queue (.live/pending.json)"]
    AIAgent["AI Coding Agent (Antigravity, Claude Code, Cursor)"]

    Browser -->|"POST /__live/save and /upload-asset"| ViteMode
    Browser -->|"POST /__live/save and /upload-asset"| ProxyMode
    ViteMode --> Matcher
    ProxyMode --> Matcher
    Matcher -->|"Exact Text and Asset Match"| SourceFiles
    Matcher -->|"Structural / Unresolved Ops"| Queue
    Queue --> AIAgent
    AIAgent --> SourceFiles
```

---

## ✨ Key Features

- **Zero-Dependency Runtime**: Built entirely on native Node.js 18+ ESM APIs with zero external `node_modules` dependencies.
- **Isolated Shadow-DOM Overlay**: Injects a `#__live-host` Shadow-DOM inspector (`scripts/client.js`) that never collides with the host application's CSS or Tailwind classes.
- **Dual Integration Modes**: Works as a native single-port Vite plugin (`scripts/vite-plugin.js`) or as a universal dynamic-port reverse proxy (`scripts/live.mjs`) with WebSocket HMR passthrough.
- **Sibling-Context Source Disambiguation**: Accurately locates and rewrites edited text and swapped assets in source files under 500 KB without corrupting duplicate labels elsewhere.
- **AI Agent Structural Queue**: Captures complex structural edits (`duplicate`, `delete`, `resize`, `move`, `style`, `attr`, `icon_swap`) in `.live/pending.json` for seamless handoff to AI coding agents.

---

## 🛠️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Runtime** | Node.js 18+ (Pure ESM, Zero Dependencies) |
| **Frontend Overlay** | Vanilla JavaScript, Shadow DOM (`#__live-host`) |
| **Build Integration** | Vite Plugin API (`configureServer`, `transformIndexHtml`) |
| **Proxy & Transport** | Native `http` / WebSocket HMR Passthrough, `x-live-token` Auth |
| **Agent Integration** | `SKILL.md` & `.live/pending.json` Queue |

---

## 📈 Impact

- **Eliminates DevTools-to-Editor Context Switching**: Visual copy and asset tweaks persist directly to source files on save (`Ctrl+S`).
- **Prevents Accidental Multi-Match Edits**: Sibling DOM context scoring ensures only the intended component copy is modified.
- **Bridges Visual Editing with AI Agents**: Empowers developers to queue structural UI changes visually and let AI coding agents implement idiomatic code updates.

---

## 👤 Author & Links

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 📄 License

This project is licensed under the **MIT License**.

<!--
SEO & Recruiter Metadata:
Project: TK Code Studio (tk_code_studio)
Author: Tharunkumar K (Tharun4743) — B.Tech IT, V.S.B. Engineering College (VSBEC), Karur
Role: Full-Stack Systems Engineer & AI/ML Developer
Keywords: Visual Live Editor, Shadow DOM, Vite Plugin, Reverse Proxy, Node.js ESM, Zero Dependencies, AI Coding Agent Skill, DOM-to-Source Sync, Antigravity, Claude Code, Cursor
-->
