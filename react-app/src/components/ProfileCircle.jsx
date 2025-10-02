// components/ProfileCircle.jsx
import React, { useEffect, useState } from "react";

export default function ProfileCircle() {
  const [user, setUser] = useState(null);

  useEffect(() => {
    const savedUser = localStorage.getItem("user");
    if (savedUser) setUser(JSON.parse(savedUser));
  }, []);

  if (!user) return null; // no circle if not logged in

  return (
    <div
      style={{
        width: "40px",
        height: "40px",
        borderRadius: "50%",
        background: "purple",
        color: "white",
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
        fontWeight: "bold",
        fontSize: "18px",
        cursor: "pointer",
      }}
      title={user.username} // shows full username on hover
    >
      {user.username.charAt(0).toUpperCase()}
    </div>
  );
}
