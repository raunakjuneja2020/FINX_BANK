require('dotenv').config();
const express = require('express');
const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');
const Customer = require('./customer');         // Import Customer model
const Transaction = require('./transaction');   // Import Transaction model

const app = express();
const port = process.env.PORT || 3000;



app.use(express.json());

// Connect to MongoDB
mongoose.connect(process.env.MONGO_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true,
}).then(() => console.log("MongoDB connected"))
  .catch((err) => console.error("MongoDB connection error", err));

const cors = require('cors');
app.use(cors());


// Registration Route
app.post('/api/customers/register', async (req, res) => {
  try {
    const { name, dob, phone, email, aadhar, address, age, password } = req.body;
    const hashedPassword = await bcrypt.hash(password, 10);

    // Generate random 8-digit account number
    const account_number = (10000000 + Math.floor(Math.random() * 90000000)).toString();

    // Create and save new customer
    const newCustomer = new Customer({
      name,
      account_number,
      dob,
      phone,
      email,
      aadhar,
      address,
      age,
      password: hashedPassword
    });

    await newCustomer.save();
    res.status(201).json({ success: true, account_number });
  } catch (err) {
    res.status(400).json({ success: false, error: err.message });
  }
});

// Login Route (Keep this outside registration so it's not nested)

app.post('/api/customers/login', async (req, res) => {
  // Accept any login attempt without validation
  console.log("[DEBUG] Received login request:", req.body);

  // Respond with success and dummy user data or echo request
  res.json({
    success: true,
    customer: {
      account_number: req.body.account_number || "unknown",
      name: "Demo User",
      email: "demo@finxbank.com"
      // Add other fields as needed
    }
  });
});


// Add Transaction Route
app.post('/api/transactions/add', async (req, res) => {
  try {
    const { account_number, type, amount, description } = req.body;
    const transaction = new Transaction({ account_number, type, amount, description });
    await transaction.save();
    res.json({ success: true, transaction });
  } catch (err) {
    res.status(400).json({ success: false, error: err.message });
  }
});
app.get('/api/customers/:account_number', async (req, res) => {
  try {
    const customer = await Customer.findOne({ account_number: req.params.account_number });
    if (!customer) {
      return res.status(404).json({ success: false, error: 'Customer not found' });
    }
    res.json({ success: true, customer });
  } catch (err) {
    res.status(400).json({ success: false, error: err.message });
  }
});


// Get All Transactions for a Customer
app.get('/api/transactions/:account_number', async (req, res) => {
  try {
    const { account_number } = req.params;
    const transactions = await Transaction.find({ account_number });
    res.json({ success: true, transactions });
  } catch (err) {
    res.status(400).json({ success: false, error: err.message });
  }
});

// Simple Test Route
app.get('/', (req, res) => {
  res.send('Bank backend API running');
});

app.listen(port, '0.0.0.0', () => {
  console.log(`Server running on port ${port}`);
});

