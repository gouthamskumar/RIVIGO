import React from "react";
import { Link } from "react-router-dom";

export default function Header() {
  return (
    <header>
      <h1 className="logo">RIVI GO</h1>
      <nav>
        <Link to="/spot-bus">Spot Your Bus</Link>
        <Link to="/live-buses">Live Buses</Link>
        <Link to="/bus-between">Bus Between Station</Link>
        <Link to="/book-tickets">Book Tickets</Link>
        <Link to="/show-tickets">Show Tickets</Link>
      </nav>
      <button className="btn-signing">SIGN IN</button>
    </header>
  );
}
