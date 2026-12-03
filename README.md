# AWP simple

Tiny versions of the AWP programming practicals. Folder `pN_topic` = Practical N.

Every program starts with a comment block called **HOW TO RUN** that lists the exact commands, in the order you type them.
The practicals that need extra software (P5 Git, P7 Docker, P10 Angular, P12 MongoDB) also have **BEFORE YOU START** steps in that same block.
Open cmd / terminal **inside the practical's folder** before typing a command.

## Pages that open in a browser

No install and no server: double-click the file, or type

```
start FILE.html        (Windows)
open FILE.html         (Mac)
xdg-open FILE.html     (Linux)
```

| Folder | Practical | File | Internet needed? |
|---|---|---|---|
| `p1_resume` | P1 Resume with HTML + CSS | `resume.html` | no |
| `p2_dashboard` | P2 Bootstrap dashboard, AJAX POST, Local Storage | `dashboard.html` | yes |
| `p3_ajax` | P3 AJAX with XMLHttpRequest | `ajax.html` | yes |
| `p4_form` | P4 Form validation | `form.html` | no |
| `p6_add` | P6 Add two numbers | `add.html` | no |
| `p8_train` | P8 Moving train, event handling | `train.html` | no |
| `p9_angularjs` | P9 AngularJS two-way binding | `binding.html` | yes |
| `p13_jquery` | P13 jQuery Mobile site | `mobile.html` | yes |

## Practicals that need a tool

| Folder | Practical | Files | Commands (full setup steps are at the top of the file) |
|---|---|---|---|
| `p5_git` | P5 Git and GitHub | `git_workflow.sh` | install Git, then `bash git_workflow.sh` (practice) or `bash git_workflow.sh https://github.com/YOU/awp-p5.git` (real GitHub) |
| `p7_docker` | P7 Docker container | `Dockerfile`, `index.html` | install Docker Desktop, then `docker build -t awp-site .` and `docker run -d --name awp-site -p 8080:80 awp-site`, open http://localhost:8080 |
| `p10_angular` | P10 Angular: register, login, profile | `app.ts`, `main.ts`, `index.html` (+ `package.json`, `angular.json`, `tsconfig*.json`) | `npm install` once, then `npm start`, open http://localhost:4200 |
| `p11_node` | P11 Node.js static site | `server.js`, `index.html`, `style.css` | `node server.js`, open http://localhost:3000 |
| `p12_crud` | P12 Express + MongoDB CRUD | `server.js`, `client.js`, `package.json` | `npm install` once; MongoDB running; window 1 `node server.js`; window 2 `node client.js` |

## Needs

A modern browser. Node.js 18+ for P11 and P12, 20+ for P10. MongoDB for P12. Git for P5. Docker Desktop for P7.

## Not included

- **P14** Deploy a site to the cloud: done in the Netlify / AWS web console, no program.
- **P15** Mini project (Unified Task Manager): too large to make simple; the full version is in `15-mini-project`.
