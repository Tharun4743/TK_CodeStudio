<div align="center">

<img src="assets/banner.jpg" alt="TK Code Studio — Visual Live Editor Wired Directly to Source Code & AI Agents" width="100%" style="border-radius: 12px;" />

# ⚡ TK Code Studio — Zero-Dependency Visual Live Editor & AI Agent Queue

### *Single-Port Vite Dev Plugin or Dynamic-Port Local Proxy with Shadow-DOM Overlay, Direct Source Writing & Agent Queue (`wait`/`done`)*

[![GitHub](https://img.shields.io/badge/GitHub-Tharun4743%2FTK__CodeStudio-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Tharun4743/TK_CodeStudio)
[![Node.js](https://img.shields.io/badge/Runtime-Node.js_18%2B_Zero_Deps-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](package.json)
[![Shadow DOM](https://img.shields.io/badge/UI_Overlay-Vanilla_Shadow_DOM-0F172A?style=for-the-badge)](#)
[![Skill Ready](https://img.shields.io/badge/Agent_Skill-SKILL.md-6366F1?style=for-the-badge)](SKILL.md)

[Skill Instructions](SKILL.md) • [Manifest](package.json) • [GitHub Repository](https://github.com/Tharun4743/TK_CodeStudio)

<br/>

<video src="assets/demo.mp4" width="100%" controls autoplay loop muted playsinline>
  <a href="assets/demo.mp4">Watch TK Code Studio Demo Video</a>
</video>

</div>

---

## 1. 📌 Problem Statement & Context

Frontend developers and AI coding agents lose substantial velocity constantly context-switching between live rendered pages and raw source trees:

1. **Disjointed DevTools Experimentation**: Edits made inside browser DevTools disappear on reload unless manually hunted down and re-typed across `.tsx`, `.jsx`, `.vue`, `.svelte`, or `.json` files.
2. **Duplicate Copy Ambiguity**: Naive search-and-replace across components corrupts unintended headings when identical labels (such as `"Get Started"` or `"Basic Plan"`) appear in multiple cards.
3. **Heavy NPM Tooling & CSS Bleed**: Visual page builders inject bloated runtime packages and collide with an app's Tailwind CSS or custom stylesheets.

---

## 2. 🔍 Existing Solutions & Critical Gaps

| Evaluation Dimension | Chrome DevTools | External No-Code Builders | React DevTools | **TK Code Studio (`v1.0.0`)** |
| :--- | :--- | :--- | :--- | :--- |
| **Source File Persistence** | ❌ Lost on page refresh | ❌ Proprietary JSON sync | ❌ Ephemeral runtime state | ✅ **Instant direct writes to source + `.live/pending.json` agent queue** |
| **Dependency Weight** | Browser built-in | ❌ Heavy npm bundles | Browser extension | ✅ **Zero external npm dependencies (`node_modules` = 0; pure Node 18+ ESM)** |
| **Style Isolation** | ❌ Page styles mix | ❌ Custom wrappers required | ❌ N/A | ✅ **Strictly isolated `#__live-host` Shadow-DOM editor overlay** |
| **HMR & AI Agent Loop** | ❌ None | ❌ None | ✅ State inspection | ✅ **Transparent WS HMR passthrough + `live.mjs wait` / `done` queue for AI agents** |

### ⚠️ Critical Limitations of Existing Alternatives:

- **No Native AI Agent Bridge**: Structural mutations (duplicating mapped cards, refactoring styles, reordering layout nodes) require idiomatic code edits rather than raw DOM strings.
- **Hardcoded Proxy Port Conflicts**: Fixed reverse-proxy ports frequently collide when multiple local dev servers run side by side.

---

## 3. 💡 Proposed Solution & Architectural Innovation

**TK Code Studio (`tk_code_studio`)** installs cleanly as a standalone Node.js `18+` tool or Antigravity/Claude/Cursor agent skill ([`SKILL.md`](SKILL.md)) with zero runtime packages:

- **Mode 1 — Single-Port Vite Dev Plugin (`scripts/vite-plugin.js`)**: Hooks Vite's `configureServer` (`apply: 'serve'`) and `transformIndexHtml`, serving `/__live/client.js`, `/__live/save` (spawning `node live.mjs save-payload`), and `/__live/upload-asset` directly on Vite's native port (e.g. `http://localhost:5173`) using `"tk-single-port-token"`.
- **Mode 2 — Dynamic-Port Local Proxy (`scripts/live.mjs`)**: Binds strictly to `127.0.0.1` on an OS-assigned dynamic port (`port = 0` default, overriding with `--port N`), auto-scans dev ports (`5173, 3000, 5174, 8080, 3001, 4200, 8000, 5500, 1313`), spawns `npm run dev`/`start` or serves static SPAs, proxies WebSocket HMR, injects `window.__LIVE_TOKEN` + `/__live/client.js`, and enforces `x-live-token` on `/__live/save` & `/__live/upload-asset`.
- **Smart Context-Scored Source Matching (`textRegex` + `disambiguate`)**: Directly updates plain text and `asset_swap` changes inside `.html`, `.htm`, `.jsx`, `.tsx`, `.js`, `.ts`, `.mjs`, `.vue`, `.svelte`, `.astro`, `.mdx`, `.md`, and `.json` files under `500 KB` using sibling DOM context disambiguation.
- **Agent Structural Queue (`.live/pending.json`)**: Stages unresolved text changes plus structural operations (`duplicate`, `delete`, `resize`, `move`, `style`, `attr`, `icon_swap`) for AI agents polling `node scripts/live.mjs wait` / `done`.

---

## 4. ⚙️ Technical Approach & System Architecture

### 📐 High-Level Architectural Flowchart:

```mermaid
graph TD
    subgraph Browser ["Browser Viewport + Shadow-DOM Overlay (`#__live-host`, `scripts/client.js`)"]
        DOM["Target App DOM + Shortcut Controller (`Alt+E`, `Ctrl+S`, `Ctrl+D`, `Delete`)"]
        Overlay["Isolated Shadow-DOM Inspector & Media Picker"]
    end

    subgraph Integration ["Zero-Dependency Runtime Modes"]
        ViteMode["Mode 1: Vite Plugin (`scripts/vite-plugin.js` · Single Native Port)"]
        ProxyMode["Mode 2: Proxy Server (`scripts/live.mjs` · `127.0.0.1:dynamic` + `x-live-token`)"]
    end

    subgraph SyncAndAgent ["Direct Source Writer & AI Queue"]
        Matcher["Regex + Sibling Context Disambiguator (`< 500 KB` files)"]
        SourceFiles["Project Source (`.tsx`, `.jsx`, `.vue`, `.svelte`, `.html`, `.json`)"]
        Queue["Structural Queue (`.live/pending.json` via `wait` / `done`)"]
        AIAgent["AI Coding Agent (Antigravity, Claude Code, Cursor)"]
    end

    Overlay -->|"POST `/__live/save` & `/upload-asset`"| ViteMode
    Overlay -->|"POST `/__live/save` & `/upload-asset`"| ProxyMode
    ViteMode --> Matcher
    ProxyMode --> Matcher
    Matcher -->|"Exact Text & Asset Match"| SourceFiles
    Matcher -->|"Structural / Unresolved Ops"| Queue --> AIAgent --> SourceFiles
```

### 🔄 End-to-End Operational Lifecycle Workflow:

```mermaid
flowchart LR
    Edit["1. Toggle Overlay (`Alt+E`) & Edit Live"] --> Save["2. Press `Ctrl+S` -> POST `/__live/save`"]
    Save --> Direct["3. Matched Text/Assets Write Straight to Source"]
    Save --> Queued["4. Structural Edits Stage to `.live/pending.json`"]
```

### ⚡ Quickstart & Integration Modes:

#### Option A — Mode 1: Single-Port Vite Plugin (Recommended for Vite Projects)

```typescript
// vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import { tkCodeStudioPlugin } from './.agent/skills/tk_code_studio/scripts/vite-plugin.js'; // or ./scripts/vite-plugin.js

export default defineConfig({
  plugins: [react(), tkCodeStudioPlugin()],
});
```

#### Option B — Mode 2: Universal Dynamic-Port CLI Runner & Global Skill Setup

```bash
# Install into global skills directory (or clone locally)
git clone https://github.com/Tharun4743/TK_CodeStudio.git ~/.gemini/config/skills/tk_code_studio

# Initialize in any project root (creates run_tk_studio.bat/.sh & configures npm run live)
node <path-to-skill>/scripts/live.mjs init
node <path-to-skill>/scripts/live.mjs start [--target http://localhost:3000] [--port 0]
```

Or paste this 1-prompt command into Antigravity / Claude Code / Cursor:

```text
Import and configure the TK Code Studio skill from https://github.com/Tharun4743/TK_CodeStudio.git into my global skills directory (~/.gemini/config/skills/tk_code_studio). Once configured, whenever I ask you to visually edit or launch any opened project, automatically generate the runner in that project root, auto-start the dev server, launch the proxy, and open my browser for visual live editing.
```

### 💻 CLI Commands & Keyboard Shortcuts (`scripts/live.mjs`, `scripts/client.js`):

| CLI Command | Description |
| :--- | :--- |
| `init` | Scaffolds runner scripts & configures `npm run live` in target repo |
| `start [--target URL] [--port N]` | Starts `127.0.0.1` proxy (`port=0` OS dynamic default), auto-detects dev server, injects overlay |
| `wait [--timeout 600]` | Blocks until structural edits arrive in `.live/pending.json` |
| `pending` | Lists staged structural changes without blocking |
| `done [id ...]` | Marks resolved pending items complete and flushes queue |
| `save-payload` | Internal CLI entrypoint invoked by Vite plugin saves |

**Overlay Keyboard Shortcuts (`scripts/client.js`)**: `Alt+E` / `Ctrl+Shift+E` (toggle studio), `Ctrl/Cmd+S` (save), `Ctrl/Cmd+Z` (undo), `Ctrl+Y` / `Ctrl+Shift+Z` / `Cmd+Shift+Z` (redo), `Ctrl/Cmd+D` (duplicate), `Delete` / `Backspace` (delete element), `Alt+Up` / `Alt+Down` (reorder siblings), `Alt+P` / `Alt+C` (typography/styles), `Alt+K` (icon swap), `Alt+B`, `Alt+R`, `Esc`.

---

## 5. 📈 Quantifiable Impact & Measurable Benefits

- **Zero Runtime Package Footprint**: Ships pure Node.js standard library ESM code (`dependencies: {}`, `devDependencies: {}` in [`package.json`](package.json)) with zero supply-chain install bloat.
- **Zero Style Contamination**: Renders all HUD controls inside Shadow DOM (`#__live-host`), protecting target project CSS completely.
- **Zero Port Collisions by Default**: `live.mjs` defaults to dynamic port allocation (`port = 0`) unless explicitly pinned with `--port`.
- **Transparent Security Boundaries**: Proxy binds only to `127.0.0.1`, enforcing per-session `x-live-token` headers on proxy saves (`live.mjs`) while Vite plugin hooks remain scoped strictly to `apply: 'serve'` dev mode.

---

## 6. 🚀 Feasibility, Operational Viability & Scalability

- **Framework-Agnostic Coverage**: Supports `.html`, `.htm`, `.jsx`, `.tsx`, `.js`, `.ts`, `.mjs`, `.vue`, `.svelte`, `.astro`, `.mdx`, `.md`, and `.json` files (`< 500 KB`).
- **Agent-Native Interoperability**: Documented in [`SKILL.md`](SKILL.md) for instant discovery across Antigravity, Claude Code, Cursor, and Windsurf environments.
- **Zero External Telemetry**: All DOM mutations and asset uploads remain strictly on the local machine filesystem.

---

## 7. 👨‍💻 Engineering Author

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
        • 🔍 <b>FINDORA AI</b> — 6-Signal Campus Lost &amp; Found Intelligence Network &amp; Telegram Bot &nbsp;<a href="https://github.com/Tharun4743/findora-ai"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://findoravsbec.vercel.app"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🧠 <b>TK-Vault (AURA)</b> — Sovereign Document Intelligence &amp; Air-Gapped Local RAG Engine &nbsp;<a href="https://github.com/Tharun4743/TK-Vault"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a><br/>
        • 🛡️ <b>SecureMailScope</b> — AI-Assisted Cryptographic Email Security Posture Engine &amp; MV3 Extension &nbsp;<a href="https://github.com/Tharun4743/SecureMailScope"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>
      </p>
      <p>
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

## 8. 🔒 License

Declared under the **MIT License** in [`package.json`](package.json) *(no separate `LICENSE` text file is bundled at repository root)*. Built by **Tharunkumar K** ([@Tharun4743](https://github.com/Tharun4743)).

<!-- =========================================================================
   SEO & RECRUITER METADATA
   Project: TK Code Studio — Visual Live Editor
   Canonical URL: https://github.com/Tharun4743/TK_CodeStudio
   Author: Tharunkumar K (Tharun4743)
========================================================================= -->
