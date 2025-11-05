// customer.js
const mongoose = require('mongoose');

const customerSchema = new mongoose.Schema({
  name: String,
  account_number: { type: String, unique: true },
  dob: String,
  phone: String,
  email: String,
  aadhar: String,
  address: String,
  age: Number,
  password: String // (hashed, for security)
});

module.exports = mongoose.model('Customer', customerSchema);
