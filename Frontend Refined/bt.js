const seatContainer = document.querySelector('.seats');
const seatCountSelect = document.getElementById('seatCount');
const confirmBtn = document.getElementById('confirmBooking');
const result = document.getElementById('result');

// generate bus seats (8 rows x 4 cols = 32 seats)
const totalSeats = 32;
let bookedSeats = [5, 10, 18]; // already booked demo
let selectedSeats = [];
let maxSeats = 1;

// create seat elements
for (let i = 1; i <= totalSeats; i++) {
  const seat = document.createElement('div');
  seat.classList.add('seat');
  seat.textContent = i;

  if (bookedSeats.includes(i)) {
    seat.classList.add('booked');
  }

  seat.addEventListener('click', () => {
    if (seat.classList.contains('booked')) return;

    if (seat.classList.contains('selected')) {
      seat.classList.remove('selected');
      selectedSeats = selectedSeats.filter(s => s !== i);
    } else {
      if (selectedSeats.length < maxSeats) {
        seat.classList.add('selected');
        selectedSeats.push(i);
      } else {
        alert(`You can only select ${maxSeats} seats`);
      }
    }
  });

  seatContainer.appendChild(seat);
}

// handle number of seats dropdown
seatCountSelect.addEventListener('change', () => {
  maxSeats = parseInt(seatCountSelect.value);
  selectedSeats = [];
  document.querySelectorAll('.seat.selected').forEach(s => s.classList.remove('selected'));
});

// confirm booking
confirmBtn.addEventListener('click', () => {
  if (selectedSeats.length !== maxSeats) {
    result.textContent = `Please select exactly ${maxSeats} seats.`;
    result.style.color = 'orange';
    return;
  }
  result.textContent = `Seats booked: ${selectedSeats.join(', ')}`;
  result.style.color = 'lightgreen';

  // mark as booked
  selectedSeats.forEach(num => {
    const seatEl = seatContainer.querySelector(`.seat:nth-child(${num})`);
    seatEl.classList.remove('selected');
    seatEl.classList.add('booked');
  });
  bookedSeats = bookedSeats.concat(selectedSeats);
  selectedSeats = [];
});
