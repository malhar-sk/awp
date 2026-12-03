AWP SIMPLE - tiny versions of every AWP programming practical
Every program is given twice: name.html / .js / .ts (run it) and name.txt (same text, for copy/paste or printing).
Each program starts with comments "HOW TO RUN" listing the exact command(s), in the order you type them.
Folder names are pN_topic, so p6 = Practical 6, and so on.
Open cmd / terminal INSIDE the practical's folder before typing a command.

Pages that open in a browser (no install, no server): double-click the file, or type
   start FILE.html     (Windows)      open FILE.html     (Mac)      xdg-open FILE.html     (Linux)

p1_resume     P1  Resume with HTML + CSS (flexbox, grid, responsive)
              resume.html                    start resume.html            no internet needed

p2_dashboard  P2  Ecommerce dashboard: Bootstrap sidebar + cards, AJAX POST registration, Local Storage
              dashboard.html                 start dashboard.html         needs internet (Bootstrap CDN + API)

p3_ajax       P3  AJAX with XMLHttpRequest (GET JSON, show in a table)
              ajax.html                      start ajax.html              needs internet (API)

p4_form       P4  Form validation with JavaScript (regex, error messages, Local Storage, summary)
              form.html                      start form.html              no internet needed

p6_add        P6  Add two numbers with JavaScript
              add.html                       start add.html               no internet needed

p8_train      P8  Moving train with event handling (click events, event log)
              train.html                     start train.html             no internet needed

p9_angularjs  P9  AngularJS two-way data binding
              binding.html                   start binding.html           needs internet (AngularJS CDN)

p10_angular   P10 Angular app: Register, Login, Profile (service, route guard, Local Storage)
              app.ts  main.ts  index.html    (+ package.json, angular.json, tsconfig*.json = project set-up, no .txt copy)
              npm install                    one time, downloads Angular (Node.js 20 or newer)
              npm start                      then open http://localhost:4200     Ctrl+C to stop

p11_node      P11 Node.js serving a static website (http + fs, no packages)
              server.js  index.html  style.css
              node server.js                 then open http://localhost:3000     Ctrl+C to stop

p12_crud      P12 Express + MongoDB (Mongoose) CRUD API, plus a client that tests it
              server.js  client.js           (+ package.json)
              npm install                    one time
              Window 1: node server.js       needs MongoDB running first (run  mongod  if it is not a service)
              Window 2: node client.js       prints CREATE, READ, UPDATE, DELETE results

p13_jquery    P13 Mobile website with jQuery Mobile (several pages in one file)
              mobile.html                    start mobile.html            needs internet (jQuery Mobile CDN)

NOT INCLUDED
P5   GitHub version control   - tool practical (git commands, no program)
P7   Docker container         - tool practical (Dockerfile + docker commands)
P14  Deploy a site to the cloud - tool practical (Netlify / AWS web console)
P15  Mini project (Unified Task Manager) - too large to make simple; the full version is in 15-mini-project

Needs: a modern browser (Chrome / Edge / Firefox). Node.js 18+ for p11 and p12, 20+ for p10. MongoDB for p12 only.
