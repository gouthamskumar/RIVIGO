// components/ProfileDropdown.jsx
import React, { useState, useEffect, useRef } from "react";
import { useNavigate } from "react-router-dom";
import styles from "./ProfileDropdown.module.css";

export default function ProfileDropdown() {
  const [user, setUser] = useState(null);
  const [open, setOpen] = useState(false);
  const navigate = useNavigate();
  const dropdownRef = useRef();

  useEffect(() => {
    const savedUser = localStorage.getItem("user");
    if (savedUser) setUser(JSON.parse(savedUser));
  }, []);

  useEffect(() => {
    function handleClickOutside(event) {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target)) {
        setOpen(false);
      }
    }
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const handleSignOut = () => {
    localStorage.removeItem("user");
    localStorage.removeItem("token");
    navigate("/LoginPage");
  };

  if (!user) return null;

  return (
    <div className={styles.profileContainer} ref={dropdownRef}>
      <div
        className={styles.profileCircle}
        onClick={() => setOpen(!open)}
        title={user.username}
      >
        {user.username.charAt(0).toUpperCase()}
      </div>

      {open && (
        <div className={styles.dropdownMenu}>
          <p className={styles.username}>{user.username}</p>
          <button className={styles.signOutBtn} onClick={handleSignOut}>
            Sign Out
          </button>
        </div>
      )}
    </div>
  );
}
