import React, { useState } from "react";
import '../css/syb.css';
import '../css/lb.css';
import ProfileDropdown from "../components/ProfileDropdown";
import { Link } from "react-router-dom";

function SelectStation() {
  const [station, setStation] = useState("");
  const [busData, setBusData] = useState(null);   // store API response
  const [loading, setLoading] = useState(false);  // loading state
  const [error, setError] = useState(null);       // error state

  const searchBus = async () => {
    if (!station) {
      alert("Please select a bus first");
      return;
    }

    try {
      setLoading(true);
      setError(null);
      setBusData(null);

      // call backend API with selected bus code
      const response = await fetch(`/api/bus/route/${station}`);

      if (!response.ok) {
        throw new Error("Failed to fetch bus route");
      }

      const data = await response.json();
      setBusData(data);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div>
      {/* Background image & blur effect */}
      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      <div className="container">
        {/* Header */}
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

        {/* Main Content */}
        <main>
          <div className="content-container">
            {/* Left Side: Select Bus Section */}
            <div className="left-panel">
              <h1>Select Bus</h1>
              <p className="description">
                Select a bus below to check its Route
              </p>

              <div className="dropdown-glass">
                <select
                  name="stations"
                  id="stations"
                  value={station}
                  onChange={(e) => setStation(e.target.value)}
                >
                  <option value="" disabled>
                    Select a bus
                  </option>
                  <option value="B001">Kasargod Fast</option>
                  <option value="B002">Munnar Express</option>
                  <option value="B003">Kasargod Express</option>
                  <option value="B004">Thodupuzha Swift</option>
                  <option value="B005">Kottayam Minnal</option>
                  <option value="B006">Wayanad Superfast</option>
                  <option value="B007">Calicut Express</option>
                  <option value="B008">Wayanad Minnal</option>
                  <option value="B009">Kannur Express</option>
                  <option value="B010">Thampanoor Fast</option>
                  <option value="B011">Kottayam Superfast</option>
                  <option value="B012">Thrissur Sueprfast</option>
                  <option value="B013">Kottarakkara Cityfast</option>
                  <option value="B014">Tvm Express</option>
                  <option value="B015">Varkala SuperSwift</option>
                  <option value="B016">Sabarimala Fast</option>
                  <option value="B017">Kottayam Express</option>
                  <option value="B018">Thrissur SuperFast</option>
                  <option value="B019">Attingal Fast</option>
                  <option value="B020">Kottayam CityShuttle</option>
                  

                  {/* add more bus codes here */}
                </select>
              </div>

              {/* Search button */}
              <button className="btn-search-bus" onClick={searchBus}>
                Search Bus
              </button>
            </div>

            {/* Right Side: Bus Route Display */}
            <div className="right-panel">
              {loading && <p>Loading route...</p>}
              {error && <p style={{ color: "red" }}>{error}</p>}
              {busData && (
                <div className="bus-route-container">
                  {/* Bus Name */}
                  <h2 className="bus-name">{busData.bus_name}</h2>
                  <div className="yellow-line"></div>

                  {/* Stops */}
                  <div className="stops-list">
                    {busData.route.map((stop, index) => (
                      <div key={index} className="stop-row">
                        <span className="station">{stop.station}</span>
                        <span className="arrival-time">{stop.arrival_time}</span>
                      </div>
                    ))}
                  </div>
                </div>
              )}
            </div>
          </div>
        </main>
      </div>
    </div>
  );
}

export default SelectStation;
