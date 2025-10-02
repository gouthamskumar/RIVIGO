import React, { useState } from "react";
import '../css/lb.css';
import ProfileDropdown from "../components/ProfileDropdown";
import { Link } from "react-router-dom";

function LiveBus() {
  const [station, setStation] = useState("");
  const [stationData, setStationData] = useState(null); // stores API response
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  const searchStation = async () => {
    if (!station) {
      alert("Please select a station first");
      return;
    }

    try {
      setLoading(true);
      setError(null);
      setStationData(null);

      console.log("Fetching buses for station:", station);

      const response = await fetch(`/api/bus/station/${station}`);
      if (!response.ok) throw new Error("Failed to fetch buses for this station");

      const data = await response.json();
      console.log("API response:", data);

      setStationData(data); // data.station_name + data.arrivals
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
            <Link to ="/LoginPage">
                      <button className="btn-signing">SIGN IN</button>
                      </Link>
          )}
        </header>

        <main>
          <div className="content-container">
            {/* Left Panel */}
            <div className="left-panel">
              <h1>Select Your Station</h1>
              <p className="description">
                Choose a station below to search buses by station:
              </p>

              <div className="dropdown-glass">
                <select
                  name="stations"
                  id="stations"
                  value={station}
                  onChange={(e) => setStation(e.target.value)}
                >
                  <option value="" disabled>Select a station</option>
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

              <button className="btn-search-bus" onClick={searchStation}>
                Search Buses
              </button>
            </div>

            {/* Right Panel */}
            <div className="right-panel">
              {loading && <p>Loading buses...</p>}
              {error && <p style={{ color: "red" }}>{error}</p>}

              {stationData && stationData.arrivals.length > 0 && (
                <div className="station-buses">
                  <h2 className="station-name">{stationData.station_name}</h2>
                  <div className="yellow-line"></div>

                  {stationData.arrivals.map((bus, index) => (
                    <div key={index} className="stop-row">
                      <span className="station">{bus.bus_name}</span>
                      <span className="arrival-time">{bus.arrival_time}</span>
                    </div>
                  ))}
                </div>
              )}

              {stationData && stationData.arrivals.length === 0 && (
                <p>No buses found for this station.</p>
              )}
            </div>
          </div>
        </main>
      </div>
    </div>
  );
}

export default LiveBus;
