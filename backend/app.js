const express = require("express");
const cors = require("cors");
const authRoutes = require("./routes/authRoutes");
require("dotenv").config();
const connectDB = require("./config/db");
const User = require("./models/user");
const user = require("./models/user");

const app = express();
connectDB();

app.use(cors());
app.use(express.json()); // For parsing application/json
app.use(express.urlencoded({ extended: true })); // For parsing application/x-www-form-urlencoded

app.use("/api", authRoutes);

app.get("/users", async (req, res) => {
  var data = await user.find();
  res.json(data);
});

app.get("/", (req, res) => {
  res.send("Backend is running...");
});

module.exports = app;
