import React from "react";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import Home from "./pages/Home.jsx";
import BookTickets from "./pages/book.jsx";
import SelectSeats from "./pages/SelectSeats.jsx";
import BookTick from "./pages/BookTick";
import BookingSuccess from "./pages/BookingSuccess.jsx";
import ShowTickets from "./pages/ShowTickets.jsx";
import Spotbus from "./pages/SpotBus.jsx";
import LiveBus from "./pages/LiveBus.jsx";
import Loginpage from "./pages/LoginPage.jsx";
import RegisterPage from "./pages/RegisterPage.jsx";
import BusBetweenPage from "./pages/BusbtwStations.jsx";



export default function App() {
  return (
    <Router>
      <Routes>
      <Route path="/" element={<Home />}/>
      <Route path="/BookTick"element={<BookTick/>}/>
      <Route path="/book"element={<BookTickets/>}/>
      <Route path="/booking-success" element={<BookingSuccess />} />
      <Route path="/show-tickets" element={<ShowTickets />} />
      <Route path="/SpotBus" element={<Spotbus/>}/>
      <Route path="/LiveBus" element={<LiveBus/>}/>
      <Route path="/LoginPage"element={<Loginpage/>}/>
      <Route path="/RegisterPage"element={<RegisterPage/>}/>
      <Route path="/bus-between-station"element={<BusBetweenPage/>}/>
      <Route path="/seat-selection"element={<SelectSeats/>}/>
      </Routes>
    </Router>)}