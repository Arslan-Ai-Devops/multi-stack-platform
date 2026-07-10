const http = require('http');

const server = http.createServer((req, res) => {
    res.writeHead(200, {'Content-Type': 'text/html'});
    res.end('<h1>Node.js Site - Port 3000 - AWS EC2</h1>');
});

server.listen(3000, () => {
    console.log('Node.js server running on port 3000');
});
