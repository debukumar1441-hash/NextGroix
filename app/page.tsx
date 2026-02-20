'use client'

import { FaWhatsapp } from 'react-icons/fa'
import { useState } from 'react'

export default function Home() {
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    message: ''
  })
  const [status, setStatus] = useState('')

  const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault()
    setStatus('sending')
    
    try {
      // In production, this would connect to your backend API
      // For now, we'll simulate a successful submission
      await new Promise(resolve => setTimeout(resolve, 1000))
      
      setStatus('success')
      setFormData({ name: '', email: '', message: '' })
      
      setTimeout(() => setStatus(''), 3000)
    } catch (error) {
      setStatus('error')
      setTimeout(() => setStatus(''), 3000)
    }
  }

  const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value
    })
  }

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
        <h1>Premium AI Powered Business Growth</h1>
        <p>Digital Marketing • Business Development • Sales • AI Advertising</p>
      </section>

      <section id="services" className="services">
        <div className="card">
          <h3>Digital Marketing</h3>
        </div>
        <div className="card">
          <h3>Business Development</h3>
        </div>
        <div className="card">
          <h3>Sales Optimization</h3>
        </div>
        <div className="card">
          <h3>AI Advertising</h3>
        </div>
      </section>

      <section id="contact" className="contact">
        <h2>Contact Us</h2>
        <p>📞 8757727128</p>
        <p>📧 debukumar1441@gmail.com</p>

        <form onSubmit={handleSubmit}>
          <input
            name="name"
            placeholder="Your Name"
            required
            value={formData.name}
            onChange={handleChange}
          />
          <input
            name="email"
            type="email"
            placeholder="Your Email"
            required
            value={formData.email}
            onChange={handleChange}
          />
          <textarea
            name="message"
            placeholder="Your Message"
            required
            value={formData.message}
            onChange={handleChange}
          />
          <button type="submit" disabled={status === 'sending'}>
            {status === 'sending' ? 'Sending...' : 'Send Message'}
          </button>
          {status === 'success' && <p style={{ color: '#25D366' }}>Message sent successfully!</p>}
          {status === 'error' && <p style={{ color: '#ff4444' }}>Error sending message. Please try again.</p>}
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
  )
}
