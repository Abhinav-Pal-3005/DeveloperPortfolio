# DeveloperPortfolio

**Beginner Developer Ecosystem Portfolio — CSE103 Capstone**  
**Abhinav Pal** · Roll No. 2601010114 · B.Tech CSE · K.R. Mangalam University, Gurugram · Batch 2026–2030

[![Live Portfolio](https://img.shields.io/badge/Live%20Portfolio-GitHub%20Pages-1f6feb?style=flat-square)](https://abhinav-pal-3005.github.io/DeveloperPortfolio/)
[![GitHub](https://img.shields.io/badge/GitHub-Abhinav--Pal--3005-181717?style=flat-square&logo=github)](https://github.com/Abhinav-Pal-3005)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-abhinav--pal--5b8803430-0a66c2?style=flat-square&logo=linkedin)](https://www.linkedin.com/in/abhinav-pal-5b8803430)

This repository is the capstone portfolio for **CSE103 — Computer Fundamentals & Career Pathways**. It brings together four connected pieces of work: Linux system documentation, Bash automation, REST API integration, and a career-facing portfolio layer.

**Live site:** https://abhinav-pal-3005.github.io/DeveloperPortfolio/

---

## Table of Contents

- [Repository Structure](#repository-structure)
- [Question 1 — Linux System Profile](#question-1--linux-system-profile)
- [Question 2 — Shell Scripts](#question-2--shell-scripts)
- [Question 3 — API Interaction](#question-3--api-interaction)
- [Question 4 — Portfolio and Professional Presence](#question-4--portfolio-and-professional-presence)
- [Screenshots](#screenshots)
- [How to Run](#how-to-run)
- [Commit History](#commit-history)
- [Author](#author)

---

## Repository Structure

```
DeveloperPortfolio/
├── Linux/                  # Q1 — system profile and command evidence
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/           # Q2 — automation scripts and captured output
│   ├── sysinfo.sh
│   ├── backup.sh
│   └── sysinfo_output.txt
├── API/                    # Q3 — REST API responses and analysis
│   ├── github_profile.json
│   ├── github_profile_summary.txt
│   ├── sample_posts.json
│   ├── posts_count.txt
│   ├── api_commands.txt
│   └── api_summary.md
├── Portfolio/              # Q4 — resume and learning roadmap
│   ├── resume.pdf
│   └── learning_roadmap.md
├── Screenshots/            # Evidence for every section
├── index.html              # GitHub Pages portfolio website
├── .gitignore
└── README.md
```

---

## Question 1 — Linux System Profile

The workstation used for this capstone is a **MacBook Air (Apple M4, 10 cores, 16 GB RAM)** running macOS 27.0 (Darwin kernel). macOS is Unix-based, so Linux-only utilities such as `lscpu`, `free -h`, and `lsblk` are not available. The documentation records the native macOS equivalents used instead and explains each substitution.

**Deliverables**

- [`Linux/system_profile.md`](Linux/system_profile.md) — hardware table, OS details, memory analysis, and binary conversions.
- [`Linux/commands_output.txt`](Linux/commands_output.txt) — captured output for `uname -a`, `ls -la ~`, `df -h`, `vm_stat`, `ps aux`, and more.

**Binary conversion**

| Conversion | Working | Result |
|------------|---------|--------|
| Decimal 75 → binary | 75 ÷ 2 = 37 r 1; 37 ÷ 2 = 18 r 1; 18 ÷ 2 = 9 r 0; 9 ÷ 2 = 4 r 1; 4 ÷ 2 = 2 r 0; 2 ÷ 2 = 1 r 0; 1 ÷ 2 = 0 r 1 | `1001011₂` |
| Binary 110101 → decimal | 1×32 + 1×16 + 0×8 + 1×4 + 0×2 + 1×1 | `53₁₀` |

![Linux command output](Screenshots/linux_commands.png)

*Figure 1 — Linux/Unix system inspection on the capstone workstation. macOS equivalents are used for Linux-only utilities.*

---

## Question 2 — Shell Scripts

Two portable Bash scripts were written, made executable with `chmod +x`, and tested on macOS and Linux-compatible paths.

### `sysinfo.sh` — System Information Report

Prints the student identity, host, CPU model and core count, memory usage, and the top three processes by CPU usage. It detects available tools at runtime, so the same script works on Linux (`lscpu`, `free`) and macOS (`sysctl`, `vm_stat`).

```bash
./ShellScripts/sysinfo.sh
```

### `backup.sh` — Folder Backup Utility

Validates that exactly one directory argument was supplied, creates a timestamped `.tar.gz` archive in `~/DeveloperPortfolio_Backups`, reports the archive size, and appends an entry to `backup.log`.

```bash
./ShellScripts/backup.sh /path/to/folder
```

Error handling was tested for a missing argument and a non-existent folder:

```
$ ./ShellScripts/backup.sh
Usage: ./backup.sh <folder>

$ ./ShellScripts/backup.sh /no/such/folder
Error: '/no/such/folder' is not a directory or does not exist.
```

![sysinfo.sh output](Screenshots/sysinfo_output.png)

*Figure 2 — `sysinfo.sh` producing a complete system report with CPU, memory, and process information.*

![backup.sh demo](Screenshots/backup_demo.png)

*Figure 3 — `backup.sh` creating a timestamped archive and writing the matching log entry.*

---

## Question 3 — API Interaction

The GitHub REST API and JSONPlaceholder were queried with `curl`, parsed with `jq`, and saved as evidence.

**Requests made**

```bash
# GitHub profile
curl -sS https://api.github.com/users/Abhinav-Pal-3005 -o API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json

# Sample posts
curl -sS https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq length API/sample_posts.json

# Status-code checks
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/Abhinav-Pal-3005       # 200
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/Abhinav-Pal-3005-typo  # 404
```

**What was observed**

| Check | Result | Meaning |
|-------|--------|---------|
| Valid GitHub user | `200 OK` | The resource exists and the request succeeded. |
| Invalid GitHub user | `404 Not Found` | The requested resource does not exist. |
| JSONPlaceholder posts | `100` records | The collection endpoint returned a JSON array. |
| GitHub profile fields | name, public repos, followers, join date | JSON keys can be selected and reshaped with `jq`. |

The full analysis — including what a REST API is, status codes, JSON structure, and the difference between authentication and authorisation — is in [`API/api_summary.md`](API/api_summary.md).

![API interaction](Screenshots/api_demo.png)

*Figure 4 — GitHub and JSONPlaceholder API requests, `jq` extraction, and the 200/404 status-code checks.*

---

## Question 4 — Portfolio and Professional Presence

### Resume

A one-page technical resume is included at [`Portfolio/resume.pdf`](Portfolio/resume.pdf). It covers education, technical skills, three projects (including this capstone), certifications, and contact details.

### Learning Roadmap

[`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md) is a semester-by-semester plan from the current foundations stage through full-stack specialisation, certifications, open-source contributions, and the final-year project.

### Portfolio Website

The root [`index.html`](index.html) is a responsive, dependency-free portfolio site with sections for about, skills, projects, and contact. It is deployed with GitHub Pages.

**Live:** https://abhinav-pal-3005.github.io/DeveloperPortfolio/

### GitHub Profile

- Professional profile photo
- Bio naming K.R. Mangalam University and multiple technical skills
- Profile README with a skills table, featured projects, and contact links
- `DeveloperPortfolio` pinned alongside the lab repository

**Profile:** https://github.com/Abhinav-Pal-3005

### LinkedIn Profile

- Professional profile photo
- Headline naming K.R. Mangalam University and multiple technical skills
- Education section for the B.Tech CSE programme
- `DeveloperPortfolio` added as a project, with the GitHub link in the description

**Profile:** https://www.linkedin.com/in/abhinav-pal-5b8803430

---

## Screenshots

| Screenshot | What it shows |
|------------|---------------|
| [`linux_commands.png`](Screenshots/linux_commands.png) | Linux/Unix system inspection commands and output |
| [`sysinfo_output.png`](Screenshots/sysinfo_output.png) | `sysinfo.sh` report |
| [`backup_demo.png`](Screenshots/backup_demo.png) | `backup.sh` archive creation and log entry |
| [`api_demo.png`](Screenshots/api_demo.png) | API requests, `jq` output, and status codes |
| [`git_log.png`](Screenshots/git_log.png) | Conventional Commit history |
| [`github_profile.png`](Screenshots/github_profile.png) | GitHub profile, README, and pinned repositories |
| [`linkedin_profile.png`](Screenshots/linkedin_profile.png) | LinkedIn profile header, photo, and headline |
| [`github_pages.png`](Screenshots/github_pages.png) | Deployed GitHub Pages site |
| [`resume_preview.png`](Screenshots/resume_preview.png) | Rendered one-page resume |

![Git history](Screenshots/git_log.png)

*Figure 5 — Commit history showing one Conventional Commit per question and for the portfolio layer.*

![GitHub profile](Screenshots/github_profile.png)

*Figure 6 — GitHub profile with the professional bio, skills table, featured projects, and `DeveloperPortfolio` pinned.*

![LinkedIn profile](Screenshots/linkedin_profile.png)

*Figure 7 — LinkedIn profile with the professional photo, university headline, and technical skills.*

![GitHub Pages site](Screenshots/github_pages.png)

*Figure 8 — The portfolio website running on GitHub Pages.*

![Resume preview](Screenshots/resume_preview.png)

*Figure 9 — One-page technical resume.*

---

## How to Run

### Requirements

- macOS or Linux
- Bash 3.2 or newer
- `curl` and `jq` for the API section

### Scripts

```bash
git clone https://github.com/Abhinav-Pal-3005/DeveloperPortfolio.git
cd DeveloperPortfolio

chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh /path/to/folder
```

### Website

Open `index.html` directly in a browser, or serve it locally:

```bash
python3 -m http.server 8000
# visit http://localhost:8000
```

### API checks

```bash
curl -sS https://api.github.com/users/Abhinav-Pal-3005 | jq '{name, public_repos, followers}'
```

---

## Commit History

The repository was built incrementally with Conventional Commits:

| Commit | Scope |
|--------|-------|
| `chore: initialise DeveloperPortfolio repository structure` | Folder layout and `.gitignore` |
| `docs(linux): add system profile and command output evidence` | Q1 |
| `feat(scripts): add sysinfo and backup automation scripts` | Q2 |
| `feat(api): add GitHub and JSONPlaceholder API evidence` | Q3 |
| `docs(portfolio): add resume and semester learning roadmap` | Q4 |
| `feat(portfolio): add responsive GitHub Pages website` | Q4 website |
| `docs: add screenshots and complete project README` | Documentation |

---

## Author

**Abhinav Pal**  
B.Tech Computer Science and Engineering  
K.R. Mangalam University, Gurugram, Haryana  
Batch 2026–2030

- Email: [abhinavpal3005@gmail.com](mailto:abhinavpal3005@gmail.com)
- GitHub: [@Abhinav-Pal-3005](https://github.com/Abhinav-Pal-3005)
- LinkedIn: [abhinav-pal-5b8803430](https://www.linkedin.com/in/abhinav-pal-5b8803430)
- Portfolio: [abhinav-pal-3005.github.io/DeveloperPortfolio](https://abhinav-pal-3005.github.io/DeveloperPortfolio/)

---

*Built for CSE103 · Hosted with GitHub Pages · December 2026*
