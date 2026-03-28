const { Server } = require('socket.io');

let io;

exports.initSocket = (server)=>{
  io = new Server(server, { cors: { origin: "*" } });

  io.on('connection', socket=>{
    console.log('User connected');

    socket.on('locationUpdate', data=>{
      io.emit('liveLocation', data);
    });
  });
};

exports.getIO = ()=> io;
