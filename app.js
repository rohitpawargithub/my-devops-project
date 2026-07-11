const http = require('http');
http.createServer((req, res) => {
  res.writeHead(200);
  res.end('Hello from Project 1\n');
}).listen(3000);
