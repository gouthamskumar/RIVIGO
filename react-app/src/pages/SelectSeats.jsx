import React, { useEffect, useState } from "react";
import { useLocation, useNavigate } from "react-router-dom";
import "../css/b1.css";
import "../css/seat-selection.css";

export default function SeatSelection() {
  const location = useLocation();
  const navigate = useNavigate();
  const { busId, source, destination, date } = location.state || {};

  const [seats, setSeats] = useState([]);
  const [selectedSeats, setSelectedSeats] = useState([]);
  const [maxSeats, setMaxSeats] = useState(1);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [bookingInProgress, setBookingInProgress] = useState(false);

  useEffect(() => {
    if (!busId || !source || !destination || !date) {
      setError("Missing booking details.");
      setLoading(false);
      return;
    }

    const fetchSeats = async () => {
      try {
        const formattedDate = date.split("-").reverse().join("-");
        const res = await fetch(
          `http://localhost:8080/api/seat/availability?busId=${busId}&journeyDate=${formattedDate}&sourceStation=${source}&destinationStation=${destination}`
        );
        if (!res.ok) throw new Error("Failed to fetch seat data");

        const data = await res.json();
        setSeats(data);
        setLoading(false);
      } catch (err) {
        setError(err.message);
        setLoading(false);
      }
    };

    fetchSeats();
  }, [busId, source, destination, date]);

  const handleSeatClick = (seat) => {
    if (!seat.available) return;
    
    const seatNumber = seat.seatNumber;
    
    if (selectedSeats.includes(seatNumber)) {
      // Deselect seat
      setSelectedSeats(selectedSeats.filter(s => s !== seatNumber));
    } else {
      // Select seat only if under max limit
      if (selectedSeats.length < maxSeats) {
        setSelectedSeats([...selectedSeats, seatNumber]);
      } else {
        alert(`You can only select up to ${maxSeats} seat(s)`);
      }
    }
  };

  const handleProceed = async () => {
    if (selectedSeats.length === 0) {
      alert("Please select at least one seat!");
      return;
    }

    // Check if user is logged in
    const userData = localStorage.getItem("user");
    if (!userData) {
      // User not logged in, redirect to login page
      alert("Please login to proceed with booking");
      navigate("/LoginPage", {
        state: {
          from: "/seat-selection",
          bookingData: {
            busId,
            source,
            destination,
            date,
            seatNumbers: selectedSeats,
            seatCount: selectedSeats.length
          }
        }
      });
      return;
    }

    // Parse user data to get username/userId
    let userId;
    try {
      const user = JSON.parse(userData);
      userId = user.username || user.id || "user1"; // Fallback to user1 if not available
    } catch (error) {
      console.error("Error parsing user data:", error);
      userId = "user1"; // Fallback
    }
    
    // Validate that we have all required data
    if (!busId || !source || !destination || !date || selectedSeats.length === 0) {
      alert("Some booking information is missing. Please try again.");
      return;
    }

    setBookingInProgress(true);

    try {
      // Format the date for API (DD-MM-YYYY)
      const formattedDate = date.split("-").reverse().join("-");
      
      // Prepare passenger data
      const passengers = selectedSeats.map(seatNumber => ({
        seatNumber: seatNumber,
        passengerName: "Guest Passenger", // Can be enhanced to collect actual names
        gender: "Other",
        age: 0
      }));

      console.log("Booking seats via API:", {
        busId,
        journeyDate: formattedDate,
        userId,
        sourceStation: source,
        destinationStation: destination,
        passengers
      });

      // Call the booking API
      const response = await fetch(
        `http://localhost:8080/api/seat/book?busId=${busId}&journeyDate=${formattedDate}&userId=${userId}&sourceStation=${source}&destinationStation=${destination}`,
        {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify(passengers),
        }
      );

      if (!response.ok) {
        const errorText = await response.text();
        throw new Error(errorText || "Failed to book seats");
      }

      const bookingResult = await response.json();
      console.log("Booking successful:", bookingResult);

      // Navigate to success page with booking data
      const navigationData = {
        busId,
        source,
        destination,
        date,
        seatNumbers: selectedSeats,
        seatCount: selectedSeats.length,
        bookingDetails: bookingResult
      };

      navigate("/booking-success", {
        state: navigationData
      });
      
    } catch (error) {
      console.error("Booking failed:", error);
      alert(`Error confirming your booking: ${error.message}\n\nPlease try again or select different seats.`);
      setBookingInProgress(false);
    }
  };

  if (loading) return <p className="loading">Loading seat data...</p>;
  if (error) return <p className="error">{error}</p>;

  return (
    <div className="seat-selection-container">
      <header>
        <h1>RIVI GO</h1>
      </header>

      <main className="booking">
        <h2 className="title">
          Select Your Seat — {source} ➝ {destination} on {date}
        </h2>
        <p className="subtitle">Click on a seat to book</p>

        <div className="seat-legend">
          <div className="legend-item">
            <div className="legend-box available"></div>
            <span>Available</span>
          </div>
          <div className="legend-item">
            <div className="legend-box selected"></div>
            <span>Selected</span>
          </div>
          <div className="legend-item">
            <div className="legend-box booked"></div>
            <span>Booked</span>
          </div>
        </div>

        <div className="bus-container">
          <div className="driver-area">
            <div className="driver">🚌 Driver</div>
          </div>

          <div className="seat-map">
            {[...Array(Math.ceil(seats.length / 4))].map((_, rowIndex) => {
              const startSeat = rowIndex * 4;
              const rowSeats = seats.slice(startSeat, startSeat + 4);

              return (
                <div key={rowIndex} className="row">
                  <div className="seat-group">
                    {rowSeats.slice(0, 2).map((seat) => (
                      <div
                        key={seat.seatNumber}
                        className={`seat ${
                          !seat.available ? "unavailable" : ""
                        } ${
                          selectedSeats.includes(seat.seatNumber) ? "selected" : ""
                        }`}
                        onClick={() => handleSeatClick(seat)}
                      >
                        {seat.seatNumber}
                      </div>
                    ))}
                  </div>

                  <div className="aisle"></div>

                  <div className="seat-group">
                    {rowSeats.slice(2, 4).map((seat) => (
                      <div
                        key={seat.seatNumber}
                        className={`seat ${
                          !seat.available ? "unavailable" : ""
                        } ${
                          selectedSeats.includes(seat.seatNumber) ? "selected" : ""
                        }`}
                        onClick={() => handleSeatClick(seat)}
                      >
                        {seat.seatNumber}
                      </div>
                    ))}
                  </div>
                </div>
              );
            })}
          </div>
        </div>

        <div className="selected-info">
          <p>
            Selected Seats:{" "}
            <span id="selected-seat">{selectedSeats.length > 0 ? selectedSeats.join(', ') : "None"}</span>
          </p>
          {selectedSeats.length > 0 && (
            <div className="seat-count-badge">
              🎫 {selectedSeats.length} Seat{selectedSeats.length > 1 ? 's' : ''} Selected
            </div>
          )}
          
          <div className="booking-actions">
            <div className="seat-quantity-selector-compact">
              <span className="quantity-label">Seats:</span>
              <button 
                className="quantity-btn-small" 
                onClick={() => setMaxSeats(Math.max(1, maxSeats - 1))}
                disabled={maxSeats === 1}
              >
                -
              </button>
              <span className="quantity-display-small">{maxSeats}</span>
              <button 
                className="quantity-btn-small" 
                onClick={() => setMaxSeats(Math.min(10, maxSeats + 1))}
                disabled={maxSeats === 10}
              >
                +
              </button>
            </div>
            
            <button className="btn-book" onClick={handleProceed} disabled={bookingInProgress}>
              {bookingInProgress ? "Processing..." : "Confirm Booking"}
            </button>
          </div>
        </div>
      </main>
    </div>
  );
}

