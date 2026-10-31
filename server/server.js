const express = require('express');
const { createServer } = require("http");
const { Server } = require("socket.io");
const Auth = require("./routes/auth");
const mongoose = require('mongoose');

require('dotenv').config()
const app = express();
const httpServer = createServer(app);
const PORT = 8080;

// Server Status Handler
app.get('/status', (req, res) => {
  res.send('Server is working.');
});
app.use(express.json());
// Adding Routes
app.use('/auth', Auth.router);

// Connect to MongoDB
async function runMongoose() {
  try {
    const uri = process.env.MONGOOSE_URI;
    const clientOptions = { serverApi: { version: '1', strict: true, deprecationErrors: true } };

    await mongoose.connect(uri, clientOptions);
    await mongoose.connection.db.admin().command({ ping: 1 });
    console.log("Successfully connected to MongoDB.");
  } catch (e) {
    console.error("Error connecting to MongoDB:", e);
    process.exit(0);
  }
}
runMongoose().catch(console.dir);

// Start server
httpServer.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});