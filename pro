const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");
const path = require("path");

const app = express();
app.use(cors());
app.use(express.json());

mongoose.connect("mongodb://127.0.0.1:27017/nextgrowix", {
  useNewUrlParser: true,
  useUnifiedTopology: true,
});

const ContactSchema = new mongoose.Schema({
  name: String,
  email: String,
  message: String,
  date: { type: Date, default: Date.now }
});

const Contact = mongoose.model("Contact", ContactSchema);

app.post("/contact", async (req, res) => {
  try {
    const newContact = new Contact(req.body);
    await newContact.save();
    res.json({ success: true, message: "Message Saved Successfully" });
  } catch (err) {
    res.status(500).json({ success: false });
  }
});

app.listen(5000, () => console.log("Server running on port 5000"));
🔥 2️⃣ BACKEND package.json

📌 File: package.json

{
  "name": "nextgrowix",
  "version": "1.0.0",
  "main": "server.js",
  "scripts": {
    "start": "node server.js"
  },
  "dependencies": {
    "cors": "^2.8.5",
    "express": "^4.18.2",
    "mongoose": "^7.0.0"
  }
}

Install backend:

npm install
node server.js
🔥 3️⃣ FRONTEND package.json

📌 File: client/package.json

{
  "name": "nextgrowix-client",
  "version": "1.0.0",
  "private": true,
  "dependencies": {
    "axios": "^1.6.0",
    "framer-motion": "^10.16.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-icons": "^4.12.0",
    "react-scripts": "5.0.1"
  },
  "scripts": {
    "start": "react-scripts start"
  }
}

Install frontend:

cd client
npm install
npm start
🔥 4️⃣ FRONTEND index.js

📌 File: client/src/index.js

import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App";

const root = ReactDOM.createRoot(document.getElementById("root"));
root.render(<App />);
🔥 5️⃣ FRONTEND App.js

📌 File: client/src/App.js

import React from "react";
import { motion } from "framer-motion";
import { FaWhatsapp } from "react-icons/fa";
import axios from "axios";
import "./App.css";

function App() {

  const handleSubmit = async (e) => {
    e.preventDefault();
    const formData = {
      name: e.target.name.value,
      email: e.target.email.value,
      message: e.target.message.value
    };

    try {
      await axios.post("http://localhost:5000/contact", formData);
      alert("Message Sent Successfully");
      e.target.reset();
    } catch (error) {
      alert("Error sending message");
    }
  };

  return (
    <div>

      <header>
        <h2 className="logo">NextGrowix</h2>
        <nav>
          <a href="#services">Services</a>
          <a href="#contact" className="btn">Contact</a>
        </nav>
      </header>

      <section className="hero">
        <motion.h1
          initial={{ opacity: 0, y: -40 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 1 }}
        >
          Premium AI Powered Business Growth
        </motion.h1>
        <p>Digital Marketing • Business Development • Sales • AI Advertising</p>
      </section>

      <section id="services" className="services">
        <motion.div whileHover={{ scale: 1.05 }} className="card">
          Digital Marketing
        </motion.div>
        <motion.div whileHover={{ scale: 1.05 }} className="card">
          Business Development
        </motion.div>
        <motion.div whileHover={{ scale: 1.05 }} className="card">
          Sales Optimization
        </motion.div>
        <motion.div whileHover={{ scale: 1.05 }} className="card">
          AI Advertising
        </motion.div>
      </section>

      <section id="contact" className="contact">
        <h2>Contact Us</h2>

        <p>📞 8757727128</p>
        <p>📧 debukumar1441@gmail.com</p>

        <form onSubmit={handleSubmit}>
          <input name="name" placeholder="Your Name" required />
          <input name="email" type="email" placeholder="Your Email" required />
          <textarea name="message" placeholder="Your Message" required />
          <button type="submit">Send Message</button>
        </form>
      </section>

      <a
        href="https://wa.me/918757727128"
        className="whatsapp"
        target="_blank"
        rel="noreferrer"
      >
        <FaWhatsapp />
      </a>

      <footer>
        © 2026 NextGrowix. All Rights Reserved.
      </footer>

    </div>
  );
}

export default App;
🔥 6️⃣ FRONTEND App.css

📌 File: client/src/App.css

body {
  margin: 0;
  font-family: Arial, sans-serif;
  background: #0A2540; /* 70% */
  color: white;
}

header {
  display: flex;
  justify-content: space-between;
  padding: 20px 10%;
}

.logo {
  color: #FF6B00; /* 10% */
}

.btn {
  background: #FF6B00;
  padding: 8px 15px;
  border-radius: 5px;
  color: white;
  text-decoration: none;
}

.hero {
  text-align: center;
  padding: 100px 20px;
}

.services {
  background: #F4F6F8; /* 30% */
  color: #0A2540;
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 20px;
  padding: 80px;
}

.card {
  background: white;
  padding: 30px;
  border-radius: 10px;
  cursor: pointer;
  min-width: 200px;
}

.contact {
  padding: 80px 20px;
  text-align: center;
}

form {
  display: flex;
  flex-direction: column;
  gap: 15px;
  max-width: 400px;
  margin: auto;
}

input, textarea {
  padding: 10px;
  border-radius: 5px;
  border: none;
}

button {
  background: #FF6B00;
  color: white;
  padding: 10px;
  border: none;
  cursor: pointer;
}

.whatsapp {
  position: fixed;
  bottom: 20px;
  right: 20px;
  background: #25D366;
  color: white;
  padding: 15px;
  border-radius: 50%;
  font-size: 24px;
}
