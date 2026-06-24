import React, { useState } from "react";
import { Link, useNavigate, useLocation } from "react-router-dom";

import styles from "../css/Login.module.css"; // new CSS module file

export default function Register() {
  const navigate = useNavigate();
  const location = useLocation();

  const [formData, setFormData] = useState({
    username: "",
    email: "",
    phoneNumber: "",
    password: ""
  });

  const [message, setMessage] = useState("");

  const handleChange = (e) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setMessage("");

    try {
      const res = await fetch("http://localhost:8080/api/auth/register", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(formData)
      });

      if (res.ok) {
        const text = await res.text();
        setMessage("✅ " + text);
        setTimeout(() => navigate("/LoginPage", { state: location.state }), 1500);
      } else {
        const errorText = await res.text();
        setMessage("❌ " + errorText);
      }
    } catch (error) {
      console.error(error);
      setMessage("❌ Registration failed. Please try again later.");
    }
  };

  return (
    <div className={styles.container}>
      <div className={styles.busImage}></div>

      <div className={styles.wrapper}>
        <form onSubmit={handleSubmit}>
          <h1>Register</h1>

          <div className={styles.inputbox}>
            <input
              type="text"
              name="username"
              placeholder="Full Name"
              value={formData.username}
              onChange={handleChange}
              required
            />
            <i className="bx bxs-user"></i>
          </div>

          <div className={styles.inputbox}>
            <input
              type="email"
              name="email"
              placeholder="Email"
              value={formData.email}
              onChange={handleChange}
              required
            />
            <i className="bx bxs-envelope"></i>
          </div>

          <div className={styles.inputbox}>
            <input
              type="tel"
              name="phoneNumber"
              placeholder="Phone Number"
              value={formData.phoneNumber}
              onChange={handleChange}
              required
            />
            <i className="bx bxs-phone"></i>
          </div>

          <div className={styles.inputbox}>
            <input
              type="password"
              name="password"
              placeholder="Password"
              value={formData.password}
              onChange={handleChange}
              required
            />
            <i className="bx bxs-lock-alt"></i>
          </div>

          <button type="submit" className={styles.btn}>
            Register
          </button>

          {message && (
            <p
              style={{
                marginTop: "10px",
                color: message.startsWith("✅") ? "green" : "red"
              }}
            >
              {message}
            </p>
          )}

          <div className={styles.reglink}>
            <p>
              Already have an account? <Link to="/LoginPage" state={location.state}>Login</Link>
            </p>
          </div>
        </form>
      </div>
    </div>
  );
}
