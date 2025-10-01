// src/index.js
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';  // make sure App.jsx is in src/
import './index.css';      // optional

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
