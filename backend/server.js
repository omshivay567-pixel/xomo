const app = require('./app');
const http = require('http');
const { initSocket } = require('./socket');

const server = http.createServer(app);

initSocket(server);

server.listen(5000, ()=>{
  console.log('XOMO Live Server running on port 5000');
});
