import React from "react";
import { Link } from "react-router-dom";

export default function Header() {
  return (
    <header>
      <h1 className="logo">RIVI GO</h1>
      <nav>
        <Link to="/SpotBus">Spot Your Bus</Link>
        <Link to="/LiveBus">Live Buses</Link>
        <Link to="/bus-between-station">Bus Between Station</Link>
        <Link to="/book">Book Tickets</Link>
        <Link to="/show-tickets">Show Tickets</Link>
      </nav>
      <button className="btn-signing">SIGN IN</button>
    </header>
  );
}
