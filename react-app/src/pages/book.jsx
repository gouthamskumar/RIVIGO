import React, { useState } from "react";
import { Link,useNavigate } from "react-router-dom";
import "../css/b1.css";
import "../css/bus-cards.css";
import ProfileDropdown from "../components/ProfileDropdown";

export default function BookTickets() {
  const navigate = useNavigate();
  const [from, setFrom] = useState("");
  const [to, setTo] = useState("");
  const [date, setDate] = useState("");
  const [busData, setBusData] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  const searchBuses = async () => {
    if (!from || !to || !date) {
      alert("Please select from, to, and date");
      return;
    }

    try {
      setLoading(true);
      setError(null);
      setBusData(null);

      const response = await fetch(
        `/api/bus/between?source=${from}&destination=${to}`
      );
      if (!response.ok) throw new Error("Failed to fetch buses");

      const data = await response.json();

      // store date inside response
      data.travel_date = date;

      setBusData(data);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="container">
      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      <header>
        <h1 className="logo">RIVI GO</h1>
        <nav>
          <Link to="/SpotBus">
            Spot Your Bus <i className="bx bx-search-alt-2"></i>
          </Link>
          <Link to="/LiveBus">
            Live Station <i className="bx bx-bell"></i>
          </Link>
          <Link to="/bus-between-station">
            Bus Between Station <i className="fa-solid fa-retweet"></i>
          </Link>
          <Link to="/book" className="active">
            Book Tickets <i className="fa-solid fa-ticket"></i>
          </Link>
          <Link to="/show">
            Show Tickets <i className="fa-solid fa-receipt"></i>
          </Link>
        </nav>
        {localStorage.getItem("user") ? (
          <ProfileDropdown />
        ) : (
          <Link to="/LoginPage">
            <button className="btn-signing">SIGN IN</button>
          </Link>
        )}
      </header>

      <main>
        {/* Wrapper that switches layout */}
        <div
          className={`content-container ${
            busData ? "with-results" : "centered"
          }`}
        >
          {/* Left Panel: Booking Form */}
          <div className="left-panel booking-box">
            <h2>Book Your Tickets</h2>
            <form className="booking-form" onSubmit={(e) => e.preventDefault()}>
              <div className="form-group">
                <label htmlFor="from">From District</label>
                <select
                  id="from"
                  value={from}
                  onChange={(e) => setFrom(e.target.value)}
                >
                  <option value="" disabled>
                    Select starting district
                  </option>
                  <option>Alappuzha</option>
                  <option>Ernakulam</option>
                  <option>Idukki</option>
                  <option>Kannur</option>
                  <option>Kasaragod</option>
                  <option>Kollam</option>
                  <option>Kottayam</option>
                  <option>Kozhikode</option>
                  <option>Malappuram</option>
                  <option>Palakkad</option>
                  <option>Pathanamthitta</option>
                  <option>Thiruvananthapuram</option>
                  <option>Thrissur</option>
                  <option>Wayanad</option>
                </select>
              </div>
              <div className="form-group">
                <label htmlFor="to">To District</label>
                <select
                  id="to"
                  value={to}
                  onChange={(e) => setTo(e.target.value)}
                >
                  <option value="" disabled>
                    Select destination district
                  </option>
                  <option>Alappuzha</option>
                  <option>Ernakulam</option>
                  <option>Idukki</option>
                  <option>Kannur</option>
                  <option>Kasaragod</option>
                  <option>Kollam</option>
                  <option>Kottayam</option>
                  <option>Kozhikode</option>
                  <option>Malappuram</option>
                  <option>Palakkad</option>
                  <option>Pathanamthitta</option>
                  <option>Thiruvananthapuram</option>
                  <option>Thrissur</option>
                  <option>Wayanad</option>
                </select>
              </div>

              <div className="form-group">
                <label htmlFor="date">Date of Travel</label>
                <input
                  type="date"
                  id="date"
                  value={date}
                  onChange={(e) => setDate(e.target.value)}
                  required
                />
              </div>

              <button
                type="button"
                className="btn-search"
                onClick={searchBuses}
              >
                Search Buses
              </button>
            </form>
          </div>

          {/* Right Panel: Bus Results */}
          {busData && (
            <div className="right-panel">
              {loading && <p>Loading buses...</p>}
              {error && <p style={{ color: "red" }}>{error}</p>}

              {busData.buses && busData.buses.length > 0 ? (
                <div className="station-buses">
                  <h2 className="station-name">
                    {from} ➝ {to} on {date}
                  </h2>
                  <div className="yellow-line"></div>

                  {busData.buses.map((bus, index) => (
                    <button key={index} className="bus-card" onClick={() => navigate("/seat-selection", {
                          state: {
                            busId: bus.bus_id,
                            source: from,
                            destination: to,
                            date: date,
                          },
                        })
                      }>
                      <div className="bus-header">🚌 {bus.bus_name}</div>
                      <div className="bus-times">
                        <span className="departure">{bus.departure_time}</span>
                        <div className="arrow-block">
                          <span className="duration">{bus.duration}</span>
                          <span className="arrow">➝</span>
                        </div>
                        <span className="arrival">{bus.arrival_time}</span>
                      </div>
                      <div className="travel-date">Date: {date}</div>
                    </button>
                  ))}
                </div>
              ) : (
                <p>No buses found for this selection.</p>
              )}
            </div>
          )}
        </div>
      </main>
    </div>
  );
}
