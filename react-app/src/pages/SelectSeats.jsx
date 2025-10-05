import React, { useEffect, useState } from "react";
import { useLocation } from "react-router-dom";
import "../css/b1.css";
import "../css/seat-selection.css";

export default function SeatSelection() {
  const location = useLocation();
  const { busId, source, destination, date } = location.state || {};

  const [seats, setSeats] = useState([]);
  const [selectedSeat, setSelectedSeat] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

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
          `/api/seat/availability?busId=${busId}&journeyDate=${formattedDate}&sourceStation=${source}&destinationStation=${destination}`
        );
        if (!res.ok) throw new Error("Failed to fetch seat data");

        const data = await res.json();
        setSeats(data);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchSeats();
  }, [busId, source, destination, date]);

  const handleSeatClick = (seat) => {
    if (!seat.available) return;
    setSelectedSeat(seat.seatNumber);
  };

  const handleProceed = () => {
    if (!selectedSeat) {
      alert("Please select a seat first!");
      return;
    }

    alert(`Proceeding with seat ${selectedSeat}`);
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
                          selectedSeat === seat.seatNumber ? "selected" : ""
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
                          selectedSeat === seat.seatNumber ? "selected" : ""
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
            Selected Seat:{" "}
            <span id="selected-seat">{selectedSeat || "None"}</span>
          </p>
          <button className="btn-book" onClick={handleProceed}>
            Proceed to Pay
          </button>
        </div>
      </main>
    </div>
  );
}
