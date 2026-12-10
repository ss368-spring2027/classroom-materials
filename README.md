This GitHub repository holds code and data unrelated to specific assignments. See [2. Technical Setup](#2-technical-setup) for standing instructions related to technical setup.

## 1. Contents

```text
ss368-spring2027/classroom-materials
├── README.md
├── docs/
│   └── runstata_vscode/             Stata hotkey files for VS Code — see 2D. Stata Hotkeys in VS Code
├── code/
│   ├── 01_lln_clt_demo.do           LLN and CLT visualizations
│   ├── 02_hypothesis_testing.do     t-tests, p-values, confidence intervals
│   └── 03_ci_demo_20_sided_die.do   CI demo with a 20-sided die
├── data/
│   ├── 00_raw/                      Raw datasets — never altered or deleted
│   ├── 10_working/                  Imported and cleaned datasets
│   └── jw_datasets/                 Static datasets from the Wooldridge textbook
└── output/
    ├── logs/
    ├── figures/
    ├── tables/
    └── notebooks/
```

## 2. Technical Setup

This section is a quick reference that summarizes **Lab 0: Technical Setup**. Lab 0's README (in your own `ss368-lab-00-setup-<your-username>` repository) has the full walkthrough. Come back here any time during the semester if you need to reinstall or fix something on a new or rebuilt computer.

### 2A. Prerequisites

Complete the **Software Install** page on Canvas: Stata, VS Code, and a GitHub account.

### 2B. Install and Configure Git

1. Download the latest version of Git: https://git-scm.com/downloads
   - On "Choosing the default editor used by Git," select **VS Code**.

     ![Git setup - choosing VS Code as default editor](screenshots/git-download-vs-code-default.png)

   - On "Adjusting the name of the initial branch in new repositories," select **Override the default branch name for new repositories** and enter `main`.

     ![Git setup - Override Initial Branch](screenshots/git-download-branch-override.png)

   - Accept the defaults for the rest of the installation.
2. In VS Code, open a terminal (Terminal > New Terminal) and configure your identity so commits are correctly attributed to you. Use the same email address registered with GitHub:
   ```
   git config --global user.name "Your Name"
   git config --global user.email "your-github-email@example.com"
   ```
3. The first time you clone a repo or push changes, VS Code will open a browser window asking you to sign in to GitHub. Sign in once there; VS Code remembers you after that.

### 2C. VS Code Extensions

In the Extensions sidebar icon, install:

1. **Stata Enhanced**: syntax highlighting for Stata code
2. **Markdown Preview Enhanced**: lets you preview `.md` files (like this one) as rendered/PDF output
3. **vscode-pdf** (by tomoki1207): opens `.pdf` files directly in a VS Code tab

### 2D. Stata Hotkeys in VS Code

These keyboard shortcuts send Stata code from a `.do` file in VS Code to an open Stata window. They are **required**: you use them to run Stata code from VS Code all semester. The files are in this repository at [`docs/runstata_vscode`](docs/runstata_vscode) (the same files as Lab 0's `runstata_vscode` folder).

1. Copy the `runstata_vscode` folder to `C:\` (File Explorer > `This PC` > `Windows (C:)`).
2. In VS Code, open a PowerShell terminal (Terminal > New Terminal) and run:
   ```powershell
   cd "C:\runstata_vscode"; .\startup.ps1
   ```
   - Execution-policy error: run `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser` (type `Y` if prompted), then retry.
   - If that also fails (e.g., a managed device): `cd "C:\runstata_vscode"; powershell -ExecutionPolicy Bypass -File .\startup.ps1`
3. `startup.ps1` adds a Startup shortcut, so you only do this once per computer (a few minutes' delay after login is normal).
4. Read the last line the script prints:
   - **Green** (`Hotkeys are live.`): you're done.
   - **Red** (`... is NOT running.`): antivirus or SmartScreen closed the hotkey program. Open **Windows Security** > **Virus & threat protection** > **Protection history**, find the entry for `runstata_vscode_hotkeys.exe`, choose **Allow on device** (or **Restore**), and re-run step 2. If there is no entry, or the block comes back, [email me](mailto:michael.baker@westpoint.edu) with a screenshot of the terminal output.

**Using the hotkeys:** with Stata open and a `.do` file focused in VS Code:

| Keys | Action |
|------|--------|
| `Ctrl+D` / `Ctrl+R` / `Ctrl+I` | `do` / `run` / `include` the **selection** |
| `Ctrl+Shift+D` / `+R` / `+I` | same, for the **whole file** |

With nothing selected, `Ctrl+D` runs the current line. Hotkeys are only active while VS Code is the focused window, and they overwrite VS Code's default keyboard bindings.

### 2E. Working on an Assignment

1. **Clone:** Command Palette (Ctrl+Shift+P) > `Git: Clone` > `Clone from GitHub`, then pick **your own** repo (`ss368-<assignment>-<your-username>`), not the shared template. Save it in your `ss368` course folder from Lab 0 (`C:\Users\<your-username>\ss368`, pinned to Quick access), **never** in OneDrive or another cloud-synced folder. Keep every SS368 assignment there. Choose **Open**, and **Trust** the folder if asked.
2. **Code:** in every do-file, write a plain-English description under each `* COMMENT` line, your Stata code under each `* CODE` line, and written answers inside the `/* ANSWER: */` blocks.
3. **AI:** follow `AI_POLICY.md` and `AGENTS.md`, which are in every assignment repo. If you use AI for Stata, save the exported session in `docs/ai_logs/` and list the file name in the do-file's `AI LOG`. Git and GitHub help needs no log.
4. **Commit and push:** save (Ctrl+S), open Source Control (Ctrl+Shift+G), stage your changes (`+`), write a commit message, **Commit**, then **Sync Changes** to push. Committing alone does not submit anything.
5. **Check:** on GitHub, a green ✓ next to your latest commit means the automatic checks passed; a red ✗ means something is missing (click it, or open the latest **Release**, to see why). I grade the most recent commit pushed by the due date.
