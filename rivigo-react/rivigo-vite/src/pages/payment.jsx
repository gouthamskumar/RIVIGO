import React, { useState } from "react";
 // optional CSS file for styling

export default function Payment() {
  const [paymentMethod, setPaymentMethod] = useState("upi");
  const [upiId, setUpiId] = useState("");
  const [cardNumber, setCardNumber] = useState("");
  const [expiry, setExpiry] = useState("");
  const [cvv, setCvv] = useState("");

  const handleSubmit = (e) => {
    e.preventDefault();
    alert("Payment processed successfully! ✅");
    // Here you can add real payment gateway integration later
  };

  return (
    <div className="payment-container">
      <h2>Proceed to Pay</h2>
      <form className="payment-form" onSubmit={handleSubmit}>
        <label>
          Select Payment Method:
          <select
            value={paymentMethod}
            onChange={(e) => setPaymentMethod(e.target.value)}
          >
            <option value="upi">UPI</option>
            <option value="card">Credit/Debit Card</option>
          </select>
        </label>

        {paymentMethod === "upi" && (
          <div className="form-group">
            <label>Enter UPI ID:</label>
            <input
              type="text"
              placeholder="example@upi"
              value={upiId}
              onChange={(e) => setUpiId(e.target.value)}
              required
            />
          </div>
        )}

        {paymentMethod === "card" && (
          <>
            <div className="form-group">
              <label>Card Number:</label>
              <input
                type="text"
                placeholder="1234 5678 9012 3456"
                value={cardNumber}
                onChange={(e) => setCardNumber(e.target.value)}
                required
              />
            </div>

            <div className="form-group">
              <label>Expiry Date:</label>
              <input
                type="month"
                value={expiry}
                onChange={(e) => setExpiry(e.target.value)}
                required
              />
            </div>

            <div className="form-group">
              <label>CVV:</label>
              <input
                type="password"
                placeholder="123"
                value={cvv}
                onChange={(e) => setCvv(e.target.value)}
                required
              />
            </div>
          </>
        )}

        <button type="submit" className="btn-pay">
          Pay Now
        </button>
      </form>
    </div>
  );
}
