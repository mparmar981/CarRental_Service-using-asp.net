<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="booking.aspx.cs" Inherits="CarRental_Service2.booking" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Book a Car — CARBON</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="grain"></div>

<header>
  <nav>
    <a href="index.aspx" class="logo"><span class="dot"></span>CARBON</a>
    <div class="navlinks">
      <a href="index.aspx">Home</a>
      <div class="dropdown">
        <button class="dropdown-trigger" aria-haspopup="true" aria-expanded="false">Explore <span class="caret">&#9662;</span></button>
        <div class="dropdown-menu">
          <a href="index.aspx">Home <span class="tag">01</span></a>
          <a href="about.aspx">About Us <span class="tag">02</span></a>
          <a href="cars.aspx">Car Section <span class="tag">03</span></a>
          <div class="divider"></div>
          <a href="login.aspx">Login <span class="tag">04</span></a>
          <a href="register.aspx">Registration <span class="tag">05</span></a>
          <a href="booking.aspx">Book a Car <span class="tag">06</span></a>
                <a href="admin_deshboard.aspx" class="btn btn-brass" id="btnadmin">Admin</a>

        </div>
      </div>
      <a href="cars.aspx">Fleet</a>
      <a href="about.aspx">About us</a>
    </div>
    <div class="navcta">
      <a href="login.aspx" class="btn btn-ghost">Sign in</a>
      <a href="booking.aspx" class="btn btn-brass active">Book now</a>
                <a href="admin_deshboard.aspx" class="btn btn-brass" id="btnadmin">Admin</a>

      <button class="menu-btn" aria-label="Menu">&#9776;</button>
    </div>
  </nav>
</header>

<section class="page-hero">
  <div class="wrap reveal">
    <div class="breadcrumb"><a href="index.html">Home</a> / Book a car</div>
    <span class="eyebrow">STEP 1 OF 1 &middot; NO PAYMENT TAKEN YET</span>
    <h1 style="margin-top:16px;">Reserve your plate.</h1>
    <p>Pick a car, confirm your dates, and we'll hold it &mdash; your card isn't charged until pickup.</p>
  </div>
</section>
    <section>
        <form class="booking-layout reveal" onsubmit="event.preventDefault(); alert('This is a design demo — no booking has been made.');">
            <form class="booking-layout reveal" id="bookingForm">

    </section>

<section class="section">
  <div class="wrap">
    <form class="booking-layout reveal" onsubmit="event.preventDefault(); alert('This is a design demo — no booking has been made.');">
      <div class="booking-form-card">
        <h2>1. Choose your car</h2>
        <div class="select-car-list" id="carList"></div>

        <h2>2. Trip details</h2>
        <div class="form-row">
          <div class="form-group">
            <label>Pickup location</label>
            <select>
              <option>Austin, TX &mdash; Downtown</option>
              <option>New York, NY &mdash; JFK</option>
              <option>Los Angeles, CA &mdash; LAX</option>
              <option>Miami, FL &mdash; Beach</option>
            </select>
          </div>
          <div class="form-group">
            <label>Return location</label>
            <select>
              <option>Same as pickup</option>
              <option>Austin, TX &mdash; Downtown</option>
              <option>New York, NY &mdash; JFK</option>
            </select>
          </div>
        </div>
        <div class="form-row">
          <div class="form-group">
            <label>Pickup date &amp; time</label>
            <input type="datetime-local" value="2026-08-12T10:00">
          </div>
          <div class="form-group">
            <label>Return date &amp; time</label>
            <input type="datetime-local" value="2026-08-15T10:00">
          </div>
        </div>

        <h2 style="margin-top:6px;">3. Driver details</h2>
        <div class="form-row">
          <div class="form-group">
            <label>Full name</label>
            <input type="text" placeholder="Jordan Reyes" required>
          </div>
          <div class="form-group">
            <label>Driver's license no.</label>
            <input type="text" placeholder="DL-00000000" required>
          </div>
        </div>
      </div>

      <div class="summary-card">
        <h2>Reservation summary</h2>
        <div class="line"><span>Car</span><span id="sumCar">Volt GT</span></div>
        <div class="line"><span>Rate</span><span id="sumRate">$89/day</span></div>
        <div class="line"><span>Duration</span><span>3 days</span></div>
        <div class="line"><span>Rental subtotal</span><span id="sumSub">$267.00</span></div>
        <div class="line"><span>Insurance</span><span>$45.00</span></div>
        <div class="line"><span>Taxes &amp; fees</span><span id="sumTax">$34.90</span></div>
        <div class="total"><span>Total due at pickup</span><span id="sumTotal">$346.90</span></div>
        <button type="submit" class="btn btn-brass btn-block">Confirm reservation</button>
        <p style="margin-top:14px;font-size:12px;color:var(--muted);text-align:center;">Free cancellation up to 24 hours before pickup.</p>
      </div>
    </form>
  </div>
</section>

<footer>
  <div class="wrap">
    <div class="foot-grid">
      <a href="index.aspx" class="logo"><span class="dot"></span>CARBON</a>
      <div class="foot-links">
        <div class="foot-col">
          <h4>Pages</h4>
          <a href="index.aspx">Home</a>
          <a href="about.aspx">About us</a>
          <a href="cars.aspx">Car section</a>
        </div>
        <div class="foot-col">
          <h4>Account</h4>
          <a href="login.aspx">Login</a>
          <a href="register.aspx">Registration</a>
          <a href="booking.aspx">Book a car</a>
        </div>
        <div class="foot-col">
          <h4>Support</h4>
          <a href="#">Help center</a>
          <a href="#">Insurance</a>
          <a href="#">Contact</a>
        </div>
      </div>
    </div>
    <div class="foot-bottom">
      <span>&copy; 2026 Carbon Rentals. All rights reserved.</span>
      <span>Terms &middot; Privacy &middot; Cookies</span>
    </div>
  </div>
</footer>

<script>
const fleet = [
  {plate:"EV-01", name:"Volt GT", type:"Electric Sedan", price:89},
  {plate:"SP-02", name:"Apex Coupe", type:"Sports", price:159},
  {plate:"SV-03", name:"Ranger XL", type:"SUV", price:112},
  {plate:"CL-04", name:"Heritage 240", type:"Classic Convertible", price:134},
  {plate:"LX-05", name:"Sterling Sedan", type:"Luxury", price:145}
];
const list = document.getElementById('carList');
fleet.forEach((car,i)=>{
  const row = document.createElement('label');
  row.className = 'select-car-item';
  row.innerHTML = `
    <input type="radio" name="car" value="${car.name}" data-price="${car.price}" ${i===0?'checked':''}>
    <div>
      <div class="name">${car.name}</div>
      <div class="meta">${car.plate} &middot; ${car.type}</div>
    </div>
    <div class="p">$${car.price}/day</div>
  `;
  list.appendChild(row);
});

function updateSummary(){
  const checked = document.querySelector('input[name="car"]:checked');
  const price = parseFloat(checked.dataset.price);
  const days = 3;
  const sub = price * days;
  const insurance = 45;
  const tax = +(sub * 0.10 + 5).toFixed(2);
  const total = +(sub + insurance + tax).toFixed(2);
  document.getElementById('sumCar').textContent = checked.value;
  document.getElementById('sumRate').textContent = `$${price}/day`;
  document.getElementById('sumSub').textContent = `$${sub.toFixed(2)}`;
  document.getElementById('sumTax').textContent = `$${tax.toFixed(2)}`;
  document.getElementById('sumTotal').textContent = `$${total.toFixed(2)}`;
}
list.addEventListener('change', updateSummary);
updateSummary();
</script>
<script src="main.js"></script>
</body>
</html>

