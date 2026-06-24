import React, { useState } from "react";
import { Link } from "react-router-dom";
import "../css/bt.css";



export default function BookTickets() {
  const rows = ["A","B","C","D","E","F","G","H","I","J"];
  const cols = ["1","2","3","4"]; // 4 seats per row
  const totalSeats = rows.flatMap(r => cols.map(c => `${r}${c}`));

  const [selectedSeats, setSelectedSeats] = useState([]);
  const [passengerCount, setPassengerCount] = useState(1);

  const handleSeatClick = (seatNo) => {
    if (selectedSeats.includes(seatNo)) {
      setSelectedSeats(selectedSeats.filter(s => s !== seatNo));
    } else {
      if (selectedSeats.length < passengerCount) {
        setSelectedSeats([...selectedSeats, seatNo]);
      } else {
        alert(`You can only select ${passengerCount} seat(s).`);
      }
    }
  };

  const handlePassengerChange = (e) => {
    const newCount = parseInt(e.target.value);
    setPassengerCount(newCount);
    setSelectedSeats([]); // reset selected seats when passenger count changes
  };

  return (
    <div className="container">
      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      {/* Navbar */}
      <header>
        <h1 className="logo">RIVI GO</h1>
        <nav>
          <Link to="/SpotBus">Spot your bus</Link>
          <Link to="/LiveBus">Live Buses</Link>
          <Link to="/bus-between-station">Bus Between Station</Link>
          <Link to="/book">Book Tickets</Link>
          <Link to="/show-tickets">Show Tickets</Link>
        </nav>
        <Link to="/LoginPage">
          <button className="btn-signing">SIGN IN</button>
        </Link>
      </header>

      {/* Booking */}
      <main className="booking">
        <h2 className="title">Select Your Seat</h2>
        <p className="subtitle">Click on seats to book</p>

        <div className="bus-container">
          <div className="driver-area">
            <div className="driver">🚌 Driver</div>
          </div>

          <div className="seat-map">
            {rows.map((row) => (
              <div className="row" key={row}>
                {cols.map((col, index) => {
                  const seatNo = `${row}${col}`;
                  // add gap after second seat
                  if (index === 2) return <div className="gap" key={seatNo}></div>;
                  return (
                    <div
                      key={seatNo}
                      className={`seat ${selectedSeats.includes(seatNo) ? "selected" : ""}`}
                      onClick={() => handleSeatClick(seatNo)}
                      data-seat={seatNo}
                    >
                      {seatNo}
                    </div>
                  );
                })}
              </div>
            ))}
          </div>
        </div>

        <div className="selected-info">
          <label htmlFor="passengers">Number of Passengers: </label>
          <select id="passengers" value={passengerCount} onChange={handlePassengerChange}>
            {[1,2,3,4].map((n) => (
              <option key={n} value={n}>{n}</option>
            ))}
          </select>

          <p>
            Selected Seats: <span id="selected-seats">{selectedSeats.length > 0 ? selectedSeats.join(", ") : "None"}</span>
          </p>
          
        </div>
      </main>
    </div>
  );
}
