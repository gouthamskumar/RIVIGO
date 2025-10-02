import React, { useState } from 'react';
import styles from "../css/Login.module.css";
import { Link, useNavigate } from 'react-router-dom';

export default function Login() {
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  const [errorMessage, setErrorMessage] = useState('');
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();
    setErrorMessage('');

    try {
      const response = await fetch('/api/auth/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ username, password }),
      });

      if (!response.ok) {
        setErrorMessage('Invalid username or password');
        return;
      }

      const data = await response.json();
      console.log('Login successful:', data);

      // store JWT token
      localStorage.setItem('token', data.token);
      localStorage.setItem('user', JSON.stringify({ username })); // store username

      navigate('/'); // redirect to home
    } catch (error) {
      console.error('Error during login:', error);
      setErrorMessage('Something went wrong. Please try again.');
    }
  };

  return (
    <div className={styles.container}>
      <div className={styles.wrapper}>
        <form onSubmit={handleSubmit}>
          <h1 className={styles.title}>Login</h1>

          <div className={styles.inputbox}>
            <input
              type="text"
              placeholder="Username"
              value={username}
              onChange={(e) => setUsername(e.target.value)}
              required
            />
            <i className='bx bxs-user'></i>
          </div>

          <div className={styles.inputbox}>
            <input
              type="password"
              placeholder="Password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
            />
            <i className='bx bxs-lock-alt'></i>
          </div>

          <div className={styles.rememberForgot}>
            <label>
              <input type="checkbox" /> Remember Me
            </label>
            <a href="#">Forgot password?</a>
          </div>

          <button type="submit" className={styles.btn}>Login</button>

          {errorMessage && (
            <p style={{ color: 'red', textAlign: 'center' }}>{errorMessage}</p>
          )}

          <div className={styles.reglink}>
            <p>
              Don't have an account? <Link to="/RegisterPage">Register</Link>
            </p>
          </div>
        </form>
      </div>
    </div>
  );
}
