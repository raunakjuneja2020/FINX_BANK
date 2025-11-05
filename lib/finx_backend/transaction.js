const mongoose = require('mongoose');
const transactionSchema = new mongoose.Schema({
  account_number: String,
  type: String, // "credit" or "debit"
  amount: Number,
  date: { type: Date, default: Date.now },
  description: String
});
module.exports = mongoose.model('Transaction', transactionSchema);
