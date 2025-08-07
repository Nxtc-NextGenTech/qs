const app = require("./app");
const { createServer } = require("http");
const { Server } = require("socket.io");
const chatSocket = require("./socket/chat");

const httpServer = createServer(app);
const io = new Server(httpServer, {
  cors: {
    origin: "*",
  },
});

chatSocket(io); // setup socket.io

const PORT = process.env.PORT || 5000;
httpServer.listen(PORT, "0.0.0.0", () =>
  console.log(`🚀 Server running on port ${PORT}`)
);
