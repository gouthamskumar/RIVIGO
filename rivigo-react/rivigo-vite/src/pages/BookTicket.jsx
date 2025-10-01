import React, { useState } from "react";

export default function SeatBooking() {
  const totalSeats = 32;
  const [bookedSeats, setBookedSeats] = useState([5, 10, 18]); // already booked
  const [selectedSeats, setSelectedSeats] = useState([]);
  const [maxSeats, setMaxSeats] = useState(1);
  const [result, setResult] = useState("");

  // handle seat click
  const handleSeatClick = (seatNum) => {
    if (bookedSeats.includes(seatNum)) return;

    if (selectedSeats.includes(seatNum)) {
      setSelectedSeats(selectedSeats.filter((s) => s !== seatNum));
    } else {
      if (selectedSeats.length < maxSeats) {
        setSelectedSeats([...selectedSeats, seatNum]);
      } else {
        alert(`You can only select ${maxSeats} seats`);
      }
    }
  };

  // handle seat count change
  const handleSeatCountChange = (e) => {
    setMaxSeats(parseInt(e.target.value));
    setSelectedSeats([]);
    setResult("");
  };

  // confirm booking
  const handleConfirm = () => {
    if (selectedSeats.length !== maxSeats) {
      setResult(`Please select exactly ${maxSeats} seats.`);
      return;
    }

    setResult(`Seats booked: ${selectedSeats.join(", ")}`);
    setBookedSeats([...bookedSeats, ...selectedSeats]);
    setSelectedSeats([]);
  };

  return (
    <div>
      <div>
        <label htmlFor="seatCount">Number of seats:</label>
        <select id="seatCount" onChange={handleSeatCountChange} value={maxSeats}>
          {[1, 2, 3, 4].map((n) => (
            <option key={n} value={n}>{n}</option>
          ))}
        </select>
        <button id="confirmBooking" onClick={handleConfirm}>Confirm Booking</button>
      </div>

      <div className="seats" style={{ display: "grid", gridTemplateColumns: "repeat(4, 50px)", gap: "10px", marginTop: "20px" }}>
        {Array.from({ length: totalSeats }, (_, i) => {
          const seatNum = i + 1;
          let className = "seat";
          if (bookedSeats.includes(seatNum)) className += " booked";
          else if (selectedSeats.includes(seatNum)) className += " selected";

          return (
            <div
              key={seatNum}
              className={className}
              onClick={() => handleSeatClick(seatNum)}
              style={{
                padding: "10px",
                border: "1px solid #333",
                textAlign: "center",
                cursor: bookedSeats.includes(seatNum) ? "not-allowed" : "pointer",
                backgroundColor: bookedSeats.includes(seatNum) ? "#ccc" : selectedSeats.includes(seatNum) ? "lightblue" : "white",
              }}
            >
              {seatNum}
            </div>
          );
        })}
      </div>

      {result && <p style={{ marginTop: "20px", color: result.includes("booked") ? "green" : "orange" }}>{result}</p>}
    </div>
  );
}
