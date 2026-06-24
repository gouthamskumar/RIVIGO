import React, { useState, useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";
import "../css/show-tickets.css";
import ProfileDropdown from "../components/ProfileDropdown";

export default function ShowTickets() {
  const [tickets, setTickets] = useState([]);
  const navigate = useNavigate();

  useEffect(() => {
    // Load tickets from localStorage and deduplicate by bookingId
    const savedTickets = localStorage.getItem("bookedTickets");
    if (savedTickets) {
      const all = JSON.parse(savedTickets);
      // Remove duplicates: keep only the first occurrence of each bookingId
      const seen = new Set();
      const unique = all.filter(t => {
        if (seen.has(t.bookingId)) return false;
        seen.add(t.bookingId);
        return true;
      });
      // If we removed duplicates, clean up localStorage too
      if (unique.length !== all.length) {
        localStorage.setItem("bookedTickets", JSON.stringify(unique));
      }
      setTickets(unique);
    }
  }, []);

  const handleDeleteTicket = (bookingId) => {
    const updatedTickets = tickets.filter(ticket => ticket.bookingId !== bookingId);
    setTickets(updatedTickets);
    localStorage.setItem("bookedTickets", JSON.stringify(updatedTickets));
  };

  return (
    <div className="show-tickets-container">
      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      <header>
        <h1 className="logo">RIVI GO</h1>
        <nav>
          <Link to="/SpotBus">Spot Your Bus</Link>
          <Link to="/LiveBus">Live Station</Link>
          <Link to="/bus-between-station">Bus Between Station</Link>
          <Link to="/book">Book Tickets</Link>
          <Link to="/show-tickets" className="active">Show Tickets</Link>
        </nav>
        {localStorage.getItem("user") ? (
          <ProfileDropdown />
        ) : (
          <Link to="/LoginPage">
            <button className="btn-signing">SIGN IN</button>
          </Link>
        )}
      </header>

      <main className="tickets-main">
        <h1 className="page-title">My Booked Tickets</h1>
        
        {tickets.length === 0 ? (
          <div className="no-tickets">
            <div className="no-tickets-icon">🎫</div>
            <h2>No Tickets Booked Yet</h2>
            <p>Book your first ticket to see it here!</p>
            <Link to="/book">
              <button className="btn-book-now">Book Tickets</button>
            </Link>
          </div>
        ) : (
          <div className="tickets-grid">
            {tickets.map((ticket) => (
              <div key={ticket.bookingId} className="ticket-card">
                <div className="ticket-header-section">
                  <div className="ticket-status">
                    <span className="status-badge">Confirmed</span>
                  </div>
                  <div className="ticket-id">#{ticket.bookingId}</div>
                </div>

                <div className="ticket-route">
                  <div className="route-point">
                    <div className="route-label">From</div>
                    <div className="route-value">{ticket.source}</div>
                  </div>
                  <div className="route-arrow">→</div>
                  <div className="route-point">
                    <div className="route-label">To</div>
                    <div className="route-value">{ticket.destination}</div>
                  </div>
                </div>

                <div className="ticket-details-grid">
                  <div className="detail-box">
                    <span className="detail-label">Seats</span>
                    <span className="detail-value">{ticket.seatNumbers.join(', ')}</span>
                  </div>
                  <div className="detail-box">
                    <span className="detail-label">Journey Date</span>
                    <span className="detail-value">{ticket.date}</span>
                  </div>
                  <div className="detail-box">
                    <span className="detail-label">Booked On</span>
                    <span className="detail-value">{ticket.bookingDate}</span>
                  </div>
                  <div className="detail-box">
                    <span className="detail-label">Total Seats</span>
                    <span className="detail-value">{ticket.seatCount}</span>
                  </div>
                </div>

                <div className="ticket-actions">
                  <button 
                    className="btn-view-ticket"
                    onClick={() => navigate("/booking-success", { state: ticket })}
                  >
                    View Details
                  </button>
                  <button 
                    className="btn-delete-ticket"
                    onClick={() => handleDeleteTicket(ticket.bookingId)}
                  >
                    Cancel
                  </button>
                </div>
              </div>
            ))}
          </div>
        )}
      </main>
    </div>
  );
}
