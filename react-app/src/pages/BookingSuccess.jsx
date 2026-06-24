import React from "react";
import { useLocation, useNavigate } from "react-router-dom";
import "../css/booking-success.css";

export default function BookingSuccess() {
  const location = useLocation();
  const navigate = useNavigate();
  const booking = location.state || {};
  const currentDate = new Date().toLocaleDateString('en-GB');
  
  // Handle both single seat (old) and multiple seats (new)
  const seatNumbers = booking.seatNumbers || (booking.seatNumber ? [booking.seatNumber] : []);
  const seatCount = booking.seatCount || seatNumbers.length;

  // Use backend groupId if available, otherwise generate a stable client-side ID
  const bookingIdRef = React.useRef(
    booking.bookingDetails?.groupId 
      ? "RIVI-" + booking.bookingDetails.groupId
      : "RIVI-" + Math.random().toString(36).substr(2, 9).toUpperCase()
  );
  const bookingId = bookingIdRef.current;

  // Save ticket to localStorage when component mounts
  React.useEffect(() => {
    if (booking.source && booking.destination) {
      const ticketData = {
        bookingId,
        source: booking.source,
        destination: booking.destination,
        date: booking.date,
        seatNumbers,
        seatCount,
        bookingDate: currentDate,
        busId: booking.busId
      };

      // Get existing tickets from localStorage
      const existingTickets = localStorage.getItem("bookedTickets");
      const tickets = existingTickets ? JSON.parse(existingTickets) : [];

      // Only save if this bookingId doesn't already exist (prevents React StrictMode double-save)
      const alreadyExists = tickets.some(t => t.bookingId === bookingId);
      if (!alreadyExists) {
        tickets.push(ticketData);
        localStorage.setItem("bookedTickets", JSON.stringify(tickets));
      }
    }
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const handleBackToHome = () => {
    navigate("/");
  };

  const handleDownloadTicket = () => {
    // In a real app, this would generate a PDF ticket
    alert("Ticket download functionality will be implemented soon!");
  };

  const handleViewAllTickets = () => {
    navigate("/show-tickets");
  };

  // Redirect if no booking data
  if (!booking.source || !booking.destination) {
    navigate("/");
    return null;
  }

  return (
    <div className="booking-success-container">
      <header>
        <h1>RIVI GO</h1>
      </header>
      
      <div className="success-card">
        <div className="success-icon">✓</div>
        <h2>Booking Confirmed!</h2>
        
        <div className="success-message">
          <p>Your bus ticket has been booked successfully!</p>
          <p className="sub-message">A confirmation has been sent to your registered email.</p>
        </div>

        <div className="ticket-details">
          <div className="ticket-header">
            <span className="ticket-title">Ticket Details</span>
            <span className="booking-id">#{bookingId}</span>
          </div>

          <div className="passenger-details">
            <div className="detail-item">
              <span className="label">Seat Number{seatCount > 1 ? 's' : ''}</span>
              <span className="value">{seatNumbers.join(', ')}</span>
            </div>
            <div className="detail-item">
              <span className="label">Total Seats</span>
              <span className="value">{seatCount}</span>
            </div>
            <div className="detail-item">
              <span className="label">From</span>
              <span className="value">{booking.source}</span>
            </div>
            <div className="detail-item">
              <span className="label">To</span>
              <span className="value">{booking.destination}</span>
            </div>
            <div className="detail-item">
              <span className="label">Journey Date</span>
              <span className="value">{booking.date}</span>
            </div>
            <div className="detail-item">
              <span className="label">Booking Date</span>
              <span className="value">{currentDate}</span>
            </div>
            <div className="detail-item">
              <span className="label">Status</span>
              <span className="value success">Confirmed</span>
            </div>
          </div>
        </div>

        <div className="action-buttons">
          <button className="btn-download" onClick={handleDownloadTicket}>
            Download Ticket
          </button>
          <button className="btn-view-all" onClick={handleViewAllTickets}>
            View All Tickets
          </button>
          <button className="btn-home" onClick={handleBackToHome}>
            Back to Home
          </button>
        </div>
      </div>
    </div>
  );
}