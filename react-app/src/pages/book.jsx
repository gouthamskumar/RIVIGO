import React from "react";
import { Link } from "react-router-dom";
import "../css/b1.css";
import ProfileCircle from "../components/ProfileCircle";
import ProfileDropdown from "../components/ProfileDropdown";


export default function BookTickets() {
  return (
    <div className="container">
      <img className="image-gradient" src="gradient.png" alt="gradient" />
      <div className="layer-blur"></div>

      <header>
        <h1 className="logo">RIVI GO</h1>
        <nav>
          <Link to="/SpotBus">Spot Your Bus <i className='bx bx-search-alt-2'></i></Link>
          <Link to="/LiveBus">Live Station <i className='bx bx-bell'></i></Link>
          <Link to="/bus-between-station">Bus Between Station <i className="fa-solid fa-retweet"></i></Link>
          <Link to="/book" className="active">Book Tickets <i className="fa-solid fa-ticket"></i></Link>
          <Link to="/show">Show Tickets <i className="fa-solid fa-receipt"></i></Link>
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
        <div className="booking-box">
          <h2>Book Your Tickets</h2>
          <form className="booking-form">
            <div className="form-group">
              <label htmlFor="from">From District</label>
              <select id="from" name="from" defaultValue="">
                <option value="" disabled>Select starting district</option>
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
                <option>Mayyanad</option>
              </select>
            </div>

            <div className="form-group">
              <label htmlFor="to">To District</label>
              <select id="to" name="to" defaultValue="">
                <option value="" disabled>Select destination district</option>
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
              <input type="date" id="date" name="date" required />
            </div>

            <Link to ="/BookTick" className ="btn-search">Search Buses</Link>
          
          </form>
        </div>
        
      </main>
    </div>
  );
}
