import React, { useState } from "react";
import '../css/lb.css';
import '../css/bus-cards.css';
import ProfileDropdown from "../components/ProfileDropdown";
import { Link } from "react-router-dom";

function BusBetweenStations() {
  const [source, setSource] = useState("");
  const [destination, setDestination] = useState("");
  const [busData, setBusData] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  const searchBuses = async () => {
    if (!source || !destination) {
      alert("Please select both source and destination stations");
      return;
    }

    try {
      setLoading(true);
      setError(null);
      setBusData(null);

      console.log("Fetching buses between:", source, "and", destination);

      const response = await fetch(`http://localhost:8080/api/bus/between?source=${source}&destination=${destination}`);
      if (!response.ok) throw new Error("Failed to fetch buses between stations");

      const data = await response.json();
      console.log("API response:", data);

      setBusData(data);
    } catch (err) {
      console.error(err);
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div>
      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      <div className="container">
        <header>
          <h1 className="logo">RIVI GO</h1>
          <nav>
            <Link to="/SpotBus">Spot Your Bus</Link>
            <Link to="/LiveBus">Live Station</Link>
            <Link to="/bus-between-station">Bus Between Station</Link>
            <Link to="/book">Book Tickets</Link>
            <Link to="/show-tickets">Show Tickets</Link>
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
          <div className="content-container">
            <div className="left-panel">
              <h1>Buses Between Stations</h1>
              <p className="description">
                Choose source and destination to search buses:
              </p>

              <div className="dropdown-glass">
                <select
                  name="source"
                  id="source"
                  value={source}
                  onChange={(e) => setSource(e.target.value)}
                >
                  <option value="" disabled>Select source</option>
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

              <div className="dropdown-glass">
                <select
                  name="destination"
                  id="destination"
                  value={destination}
                  onChange={(e) => setDestination(e.target.value)}
                >
                  <option value="" disabled>Select destination</option>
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

              <button className="btn-search-bus" onClick={searchBuses}>
                Search Buses
              </button>
            </div>

            <div className="right-panel">
              {loading && <p>Loading buses...</p>}
              {error && <p style={{ color: "red" }}>{error}</p>}

              {busData && busData.buses && busData.buses.length > 0 && (
                <div className="station-buses">
                <h2 className="station-name">
                    {busData.source} ➝ {busData.destination}
                </h2>
                <div className="yellow-line"></div>

                {busData.buses.map((bus, index) => (
                    <button
                    key={index}
                    className="bus-card"
                    onClick={() => {}} // Empty for now
                    >
                    {/* Bus Name */}
                    <div className="bus-header">{bus.bus_name}</div>

                    {/* Departure ➝ Arrival + Duration */}
                    <div className="bus-times">
                        <span className="departure">{bus.departure_time}</span>
                        <span className="arrow">➝</span>
                        <span className="arrival">{bus.arrival_time}</span>
                        <span className="duration">({bus.duration})</span>
                    </div>
                    </button>
                ))}
                </div>
              )}

              {busData && busData.buses && busData.buses.length === 0 && (
                <p>No buses found between these stations.</p>
              )}
            </div>
          </div>
        </main>
      </div>
    </div>
  );
}

export default BusBetweenStations;
