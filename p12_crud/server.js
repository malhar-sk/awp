// HOW TO RUN (needs Node.js and a running MongoDB; use two cmd / terminal windows, inside this folder):
// npm install                 (one time: downloads express + mongoose)
// node server.js              (window 1: wait for "MongoDB connected")
// node client.js              (window 2: runs Create, Read, Update, Delete against the server)
// Start MongoDB first if it is not running as a service: run   mongod   in another window.
//
// P12 - Express + MongoDB (Mongoose) CRUD API for assignments at /api/assignments.
const express = require('express');
const mongoose = require('mongoose');

const PORT = process.env.PORT || 3000;
const MONGO_URI = process.env.MONGO_URI || 'mongodb://127.0.0.1:27017/awp_crud';

const Assignment = mongoose.model('Assignment', new mongoose.Schema({
  title:   { type: String, required: true },
  subject: { type: String, required: true },
  status:  { type: String, enum: ['pending', 'submitted', 'graded'], default: 'pending' }
}));

// wraps a handler so a bad request (validation / bad id) returns 400 JSON instead of crashing
const safe = fn => (req, res) => fn(req, res).catch(e => res.status(400).json({ error: e.message }));

const app = express();
app.use(express.json());

app.post('/api/assignments', safe(async (req, res) =>                       // CREATE
  res.status(201).json(await Assignment.create(req.body))));

app.get('/api/assignments', safe(async (req, res) =>                        // READ
  res.json(await Assignment.find())));

app.put('/api/assignments/:id', safe(async (req, res) => {                  // UPDATE
  const doc = await Assignment.findByIdAndUpdate(req.params.id, req.body, { new: true, runValidators: true });
  doc ? res.json(doc) : res.status(404).json({ error: 'Not found' });
}));

app.delete('/api/assignments/:id', safe(async (req, res) => {               // DELETE
  const doc = await Assignment.findByIdAndDelete(req.params.id);
  doc ? res.json({ deleted: req.params.id }) : res.status(404).json({ error: 'Not found' });
}));

mongoose.connect(MONGO_URI).then(() => {
  console.log('MongoDB connected');
  app.listen(PORT, () => console.log('API running on http://localhost:' + PORT + '/api/assignments'));
}).catch(e => { console.error('MongoDB connection failed: ' + e.message + '\nStart MongoDB first (run: mongod).'); process.exit(1); });
