const jwt = require("jsonwebtoken");
const Message = require("../models/Message");

let users = {};

module.exports = (io) => {
  io.use((socket, next) => {
    const token = socket.handshake.auth.token;
    try {
      const user = jwt.verify(token, process.env.JWT_SECRET);
      socket.user = user;
      next();
    } catch (err) {
      next(new Error("Invalid token"));
    }
  });

  io.on("connection", (socket) => {
    console.log(`📶 ${socket.user.email} connected`);
    users[socket.user.email] = socket.id;

    socket.on("chat-message", async ({ to, message }) => {
      const newMsg = await Message.create({
        sender: socket.user.email,
        receiver: to,
        message,
      });

      const receiverSocketId = users[to];
      if (receiverSocketId) {
        io.to(receiverSocketId).emit("chat-message", newMsg);
      }
      // Send back to sender as well
      socket.emit("chat-message", newMsg);
    });

    socket.on("disconnect", () => {
      console.log(`❌ ${socket.user.email} disconnected`);
      delete users[socket.user.email];
    });
  });
};
