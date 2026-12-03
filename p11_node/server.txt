// HOW TO RUN (cmd / terminal, from inside this folder):
// node server.js
// Then open http://localhost:3000 in a browser. Stop the server with Ctrl+C.
// (Port busy? Windows: set PORT=3001 then node server.js   Mac/Linux: PORT=3001 node server.js)
//
// P11 - Static website served by Node's built-in http + fs modules (no packages to install).
const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = process.env.PORT || 3000;
const TYPES = { '.html': 'text/html', '.css': 'text/css' };   // only these file types are served

http.createServer((req, res) => {
  const name = req.url === '/' ? 'index.html' : path.basename(req.url.split('?')[0]);
  const type = TYPES[path.extname(name)];
  if (!type) { res.writeHead(404); res.end('404 Not Found'); return; }

  fs.readFile(path.join(__dirname, name), (err, data) => {
    if (err) { res.writeHead(404); res.end('404 Not Found'); return; }
    res.writeHead(200, { 'Content-Type': type });
    res.end(data);
  });
}).listen(PORT, () => console.log('Static site running on http://localhost:' + PORT));
