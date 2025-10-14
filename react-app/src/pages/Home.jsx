import React from "react";
import { Link } from "react-router-dom";
import "https://unpkg.com/@splinetool/viewer@1.10.61/build/spline-viewer.js";
import ProfileDropdown from "../components/ProfileDropdown";


function Home() {
  return (
    <div className="container">


      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      <header>
              <h1>
        
          RIVI GO
        
      </h1>
        <nav>
          <Link to="/SpotBus">Spot Your Bus</Link>
          <Link to="/LiveBus">Live Buses</Link>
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
        <div className="content">
          <div className="tag-box">
            <div className="tag">INTRODUCING Δ</div>
          </div>

          <h1>RIVI GO....</h1>

          <p className="description">
            Our Bus Tracking and Booking System is an easy-to-use website that
            helps you see where your bus is and book your tickets online. You
            can quickly check live bus locations, find buses between two stops,
            and reserve your seat just like you book a movie ticket. It makes
            travelling by bus less stressful and saves you time by giving you
            all the information you need in one place.
          </p>

          <div className="button">
            <a href="#">Documentation &gt;</a>
            
          </div>
        </div>
      </main>

      <spline-viewer
        className="td"
        url="https://prod.spline.design/KHjwTvoBAbdxxJyv/scene.splinecode"
      ></spline-viewer>
    </div>
  );
}

export default Home;

