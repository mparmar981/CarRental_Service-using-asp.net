<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="onepage.aspx.cs" Inherits="CarRental_Service2.onepage" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CARBON — Premium Car Rentals</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="styles.css">
<style>
  /* one-page specific additions */
  .page-section{scroll-margin-top:90px;border-bottom:1px solid var(--line);}
  .page-label{
    font-family:'JetBrains Mono';font-size:12px;color:var(--muted);
    display:flex;align-items:center;gap:10px;margin-bottom:18px;
  }
  .page-label .idx{color:var(--brass-hi);}
  .page-label::after{content:'';flex:1;height:1px;background:var(--line);}
  .dropdown-menu a.current{color:var(--brass-hi);background:var(--card-hi);}
  .navlinks > a.current{color:var(--brass-hi);}
</style>
</head>
<body>
<div class="grain"></div>

<header>
  <nav>
    <a href="#home" class="logo"><span class="dot"></span>CARBON</a>
    <div class="navlinks">
      <a href="#home" data-nav="home">Home</a>
      <div class="dropdown">
        <button class="dropdown-trigger" aria-haspopup="true" aria-expanded="false">Explore <span class="caret">&#9662;</span></button>
        <div class="dropdown-menu" id="dropdownMenu">
          <a href="#home" data-nav="home">Home <span class="tag">01</span></a>
          <a href="#about" data-nav="about">About Us <span class="tag">02</span></a>
          <a href="#cars" data-nav="cars">Car Section <span class="tag">03</span></a>
          <div class="divider"></div>
          <a href="#login" data-nav="login">Login <span class="tag">04</span></a>
          <a href="#register" data-nav="register">Registration <span class="tag">05</span></a>
          <a href="#booking" data-nav="booking">Book a Car <span class="tag">06</span></a>
                <a href="admin_deshboard.aspx" class="btn btn-brass" id="btnadmin">Admin</a>

        </div>
      </div>
      <a href="#cars" data-nav="cars">Fleet</a>
      <a href="#about" data-nav="about">About us</a>
    </div>
    <div class="navcta">
      <a href="#login" class="btn btn-ghost">Sign in</a>
      <a href="#booking" class="btn btn-brass">Book now</a>
                <a href="admin_deshboard.aspx" class="btn btn-brass" id="btnadmin">Admin</a>

      <button class="menu-btn" aria-label="Menu">&#9776;</button>
    </div>
  </nav>
</header>

<!-- ============ 01 HOME ============ -->
<section class="page-section" id="home">
  <div class="hero">
    <div class="wrap hero-grid">
      <div>
        <span class="eyebrow">FLEET LIVE IN 42 CITIES</span>
        <h1>Drive something<br>that actually<br><em>excites you.</em></h1>
        <p class="lede">Handpicked cars, keys in your hand in under ten minutes. No counters, no upsells, no paperwork &mdash; just your plate and the open road.</p>
        <div class="hero-actions">
          <a href="#cars" class="btn btn-brass">Browse the fleet</a>
          <a href="#about" class="btn btn-ghost">About us</a>
        </div>
      </div>
      <div class="car-stage">
        <div class="glow"></div>
        <div class="ground"></div>
        <svg class="hero-car" viewBox="0 0 600 260" xmlns="http://www.w3.org/2000/svg">
          <defs>
            <linearGradient id="bodyGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stop-color="#E7C878"/>
              <stop offset="100%" stop-color="#8A6A2B"/>
            </linearGradient>
          </defs>
          <path d="M40 175 C40 150 70 140 110 138 C140 110 190 78 250 74 C300 70 340 78 372 96 C420 92 470 100 505 122 C540 130 560 145 562 168 L562 182 L40 182 Z"
            fill="none" stroke="url(#bodyGrad)" stroke-width="4" stroke-linejoin="round" stroke-linecap="round"/>
          <path d="M150 138 C185 108 220 92 258 90 C292 88 322 96 344 112" fill="none" stroke="url(#bodyGrad)" stroke-width="3" opacity="0.85"/>
          <circle class="headlight" cx="548" cy="150" r="7" fill="#E7C878"/>
          <circle cx="72" cy="150" r="7" fill="#8A6A2B" opacity="0.7"/>
          <circle cx="140" cy="185" r="34" fill="#0B120F" stroke="#2A382F" stroke-width="3"/>
          <circle cx="140" cy="185" r="14" fill="#1B2620" stroke="#C9A24B" stroke-width="2"/>
          <circle cx="452" cy="185" r="34" fill="#0B120F" stroke="#2A382F" stroke-width="3"/>
          <circle cx="452" cy="185" r="14" fill="#1B2620" stroke="#C9A24B" stroke-width="2"/>
          <line x1="60" y1="182" x2="562" y2="182" stroke="#2A382F" stroke-width="3"/>
        </svg>
      </div>
    </div>

    <div class="wrap">
      <div class="dash reveal">
        <div class="field">
          <label>Pickup location</label>
          <select>
            <option>Austin, TX &mdash; Downtown</option>
            <option>New York, NY &mdash; JFK</option>
            <option>Los Angeles, CA &mdash; LAX</option>
            <option>Miami, FL &mdash; Beach</option>
          </select>
        </div>
        <div class="field">
          <label>Pickup date</label>
          <input type="date" value="2026-08-12">
        </div>
        <div class="field">
          <label>Return date</label>
          <input type="date" value="2026-08-15">
        </div>
        <div class="field">
          <label>Car type</label>
          <select>
            <option>Any type</option>
            <option>Electric</option>
            <option>Sports</option>
            <option>SUV</option>
            <option>Luxury</option>
          </select>
        </div>
        <a href="#cars" class="btn btn-brass">Find my car</a>
      </div>
    </div>
  </div>

  <div class="stats">
    <div class="wrap">
      <div class="stat"><div class="num">42</div><div class="label">Cities on the map</div></div>
      <div class="stat"><div class="num">1,200+</div><div class="label">Cars in the fleet</div></div>
      <div class="stat"><div class="num">4.9<span style="font-size:16px;">/5</span></div><div class="label">Average rating</div></div>
      <div class="stat"><div class="num">9 min</div><div class="label">Avg. time to keys</div></div>
    </div>
  </div>

  <div class="section" style="padding-bottom:60px;">
    <div class="wrap">
      <div class="section-head reveal">
        <h2>Three steps. That's it.</h2>
        <p>Built so the only line you stand in is the one for coffee before you drive off.</p>
      </div>
      <div class="steps">
        <div class="step reveal">
          <div class="idx">01 / RESERVE</div>
          <h3>Pick your plate</h3>
          <p>Choose a car, set your dates, and lock in your rate &mdash; no surprise fees added at pickup.</p>
        </div>
        <div class="step reveal">
          <div class="idx">02 / VERIFY</div>
          <h3>Confirm &amp; pay</h3>
          <p>Create an account once. We verify in minutes and hold your card &mdash; nothing charged until pickup.</p>
        </div>
        <div class="step reveal">
          <div class="idx">03 / DRIVE</div>
          <h3>Pick up &amp; go</h3>
          <p>Unlock the car with your phone, snap the walkaround photos, and you're on the road.</p>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ============ 02 ABOUT US ============ -->
<section class="page-section" id="about">
  <div class="page-hero">
    <div class="wrap reveal">
      <div class="page-label"><span class="idx">02 / 06</span> ABOUT US</div>
      <span class="eyebrow">SINCE 2019</span>
      <h1 style="margin-top:16px;">Built by people who were<br>tired of renting cars.</h1>
      <p>CARBON started as a two-city experiment: what if picking up a rental felt like picking up your own car? Six years later, we run the same promise across 42 cities.</p>
    </div>
  </div>

  <div class="section">
    <div class="wrap">
      <div class="about-split reveal">
        <div>
          <span class="eyebrow">OUR STORY</span>
          <h2 style="margin-top:18px;font-size:clamp(24px,3vw,34px);">From one lot in Austin to a fleet of 1,200.</h2>
          <p style="margin-top:18px;color:var(--muted);line-height:1.7;font-size:15px;">
            Our founders spent nine combined years working rental counters before starting CARBON, and built the opposite of everything that slowed them down. Every car unlocks from your phone, every price is shown before you commit, and every plate is under five years old.
          </p>
        </div>
        <div class="timeline">
          <div><div class="yr">2019</div><h4>First lot opens in Austin</h4><p>12 cars, one app, zero counters.</p></div>
          <div><div class="yr">2021</div><h4>Expanded to 15 cities</h4><p>Added electric vehicles to the fleet.</p></div>
          <div><div class="yr">2023</div><h4>Phone-key unlock launched</h4><p>Average pickup time dropped to 9 minutes.</p></div>
          <div><div class="yr">2026</div><h4>42 cities, 1,200+ cars</h4><p>Still run by people who hated the old way.</p></div>
        </div>
      </div>
    </div>
  </div>

  <div class="section" style="padding-top:0;padding-bottom:80px;">
    <div class="wrap">
      <div class="section-head reveal">
        <h2>What we optimize for.</h2>
        <p>Three things guide every decision, from fleet purchasing to app design.</p>
      </div>
      <div class="value-grid reveal">
        <div class="value-card"><div class="num mono">SPEED</div><h3>Minutes, not hours</h3><p>Booking to driving off averages nine minutes.</p></div>
        <div class="value-card"><div class="num mono">TRANSPARENCY</div><h3>The price you see, you pay</h3><p>No surprise fees at the counter, ever.</p></div>
        <div class="value-card"><div class="num mono">CONDITION</div><h3>A fleet that's maintained</h3><p>Inspected after each rental. Average age: 2.1 years.</p></div>
      </div>
    </div>
  </div>
</section>

<!-- ============ 03 CAR SECTION ============ -->
<section class="page-section" id="cars">
  <div class="page-hero">
    <div class="wrap reveal">
      <div class="page-label"><span class="idx">03 / 06</span> CAR SECTION</div>
      <span class="eyebrow">1,200+ CARS &middot; 42 CITIES</span>
      <h1 style="margin-top:16px;">The full lineup.</h1>
      <p>Filter by type, compare specs, and reserve a plate. Prices shown are per day before taxes.</p>
    </div>
  </div>

  <div class="section" style="padding-bottom:80px;">
    <div class="wrap">
      <div class="chip-row reveal" id="chipRow">
        <button class="chip active" data-filter="all">All cars</button>
        <button class="chip" data-filter="Electric">Electric</button>
        <button class="chip" data-filter="Sports">Sports</button>
        <button class="chip" data-filter="SUV">SUV</button>
        <button class="chip" data-filter="Luxury">Luxury</button>
        <button class="chip" data-filter="Classic">Classic</button>
      </div>
      <div class="fleet-grid reveal" id="fleetGrid"></div>
    </div>
  </div>
</section>

<!-- ============ 04 LOGIN ============ -->
<section class="page-section" id="login">
  <div class="page-hero" style="border-bottom:none;padding-bottom:0;">
    <div class="wrap reveal">
      <div class="page-label"><span class="idx">04 / 06</span> LOGIN</div>
    </div>
  </div>
  <div class="auth-wrap" style="min-height:auto;padding-top:20px;">
    <div class="auth-card reveal">
      <span class="eyebrow">MEMBER SIGN IN</span>
      <h1 style="margin-top:18px;">Welcome back.</h1>
      <p class="sub">Sign in to manage your bookings and keep renting keyless.</p>
      <form onsubmit="event.preventDefault(); alert('This is a design demo — no account has been created.');">
        <div class="form-group"><label>Email address</label><input type="email" placeholder="you@example.com" required></div>
        <div class="form-group"><label>Password</label><input type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required></div>
        <div class="form-check">
          <label style="display:flex;align-items:center;gap:9px;"><input type="checkbox"> Keep me signed in</label>
          <a href="#" style="margin-left:auto;color:var(--brass-hi);">Forgot password?</a>
        </div>
        <button type="submit" class="btn btn-brass btn-block">Sign in</button>
      </form>
      <div class="divider-or">OR CONTINUE WITH</div>
      <div class="social-row"><button class="social-btn">Google</button><button class="social-btn">Apple</button></div>
      <div class="form-foot">Don't have an account? <a href="#register">Create one</a></div>
    </div>
  </div>
</section>

<!-- ============ 05 REGISTRATION ============ -->
<section class="page-section" id="register">
  <div class="page-hero" style="border-bottom:none;padding-bottom:0;">
    <div class="wrap reveal">
      <div class="page-label"><span class="idx">05 / 06</span> REGISTRATION</div>
    </div>
  </div>
  <div class="auth-wrap" style="min-height:auto;padding-top:20px;">
    <div class="auth-card reveal">
      <span class="eyebrow">NEW MEMBER</span>
      <h1 style="margin-top:18px;">Create your account.</h1>
      <p class="sub">Takes about two minutes. You'll need a valid driver's license at pickup.</p>
      <form onsubmit="event.preventDefault(); alert('This is a design demo — no account has been created.');">
        <div class="form-row">
          <div class="form-group"><label>First name</label><input type="text" placeholder="Jordan" required></div>
          <div class="form-group"><label>Last name</label><input type="text" placeholder="Reyes" required></div>
        </div>
        <div class="form-group"><label>Email address</label><input type="email" placeholder="you@example.com" required></div>
        <div class="form-group"><label>Phone number</label><input type="tel" placeholder="(555) 123-4567" required></div>
        <div class="form-row">
          <div class="form-group"><label>Password</label><input type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required></div>
          <div class="form-group"><label>Confirm password</label><input type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required></div>
        </div>
        <div class="form-check"><input type="checkbox" required> I agree to the Terms of Service and Privacy Policy</div>
        <button type="submit" class="btn btn-brass btn-block">Create account</button>
      </form>
      <div class="divider-or">OR SIGN UP WITH</div>
      <div class="social-row"><button class="social-btn">Google</button><button class="social-btn">Apple</button></div>
      <div class="form-foot">Already have an account? <a href="#login">Sign in</a></div>
    </div>
  </div>
</section>

<!-- ============ 06 CAR BOOKING ============ -->
<section class="page-section" id="booking" style="border-bottom:none;">
  <div class="page-hero">
    <div class="wrap reveal">
      <div class="page-label"><span class="idx">06 / 06</span> BOOK A CAR</div>
      <span class="eyebrow">NO PAYMENT TAKEN YET</span>
      <h1 style="margin-top:16px;">Reserve your plate.</h1>
      <p>Pick a car, confirm your dates, and we'll hold it &mdash; your card isn't charged until pickup.</p>
    </div>
  </div>

  <div class="section">
    <div class="wrap">
      <form class="booking-layout reveal" onsubmit="event.preventDefault(); alert('This is a design demo — no booking has been made.');">
        <div class="booking-form-card">
          <h2>1. Choose your car</h2>
          <div class="select-car-list" id="carList"></div>

          <h2>2. Trip details</h2>
          <div class="form-row">
            <div class="form-group"><label>Pickup location</label>
              <select><option>Austin, TX &mdash; Downtown</option><option>New York, NY &mdash; JFK</option><option>Los Angeles, CA &mdash; LAX</option><option>Miami, FL &mdash; Beach</option></select>
            </div>
            <div class="form-group"><label>Return location</label>
              <select><option>Same as pickup</option><option>Austin, TX &mdash; Downtown</option><option>New York, NY &mdash; JFK</option></select>
            </div>
          </div>
          <div class="form-row">
            <div class="form-group"><label>Pickup date &amp; time</label><input type="datetime-local" value="2026-08-12T10:00"></div>
            <div class="form-group"><label>Return date &amp; time</label><input type="datetime-local" value="2026-08-15T10:00"></div>
          </div>

          <h2 style="margin-top:6px;">3. Driver details</h2>
          <div class="form-row">
            <div class="form-group"><label>Full name</label><input type="text" placeholder="Jordan Reyes" required></div>
            <div class="form-group"><label>Driver's license no.</label><input type="text" placeholder="DL-00000000" required></div>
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
  </div>
</section>

<footer>
  <div class="wrap">
    <div class="foot-grid">
      <a href="#home" class="logo"><span class="dot"></span>CARBON</a>
      <div class="foot-links">
        <div class="foot-col">
          <h4>Pages</h4>
          <a href="#home">01 &middot; Home</a>
          <a href="#about">02 &middot; About us</a>
          <a href="#cars">03 &middot; Car section</a>
        </div>
        <div class="foot-col">
          <h4>Account</h4>
          <a href="#login">04 &middot; Login</a>
          <a href="#register">05 &middot; Registration</a>
          <a href="#booking">06 &middot; Book a car</a>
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
// ---- fleet data (shared by home teaser omitted; used by Car Section + Booking) ----
const fleet = [
  {plate:"EV-01", name:"Volt GT", type:"Electric", price:89, specs:[["0-60","3.9s"],["Range","320mi"],["Seats","5"],["Trans","Auto"]]},
  {plate:"SP-02", name:"Apex Coupe", type:"Sports", price:159, specs:[["0-60","3.2s"],["Top","190mph"],["Seats","2"],["Trans","Manual"]]},
  {plate:"SV-03", name:"Ranger XL", type:"SUV", price:112, specs:[["0-60","6.1s"],["Drive","AWD"],["Seats","7"],["Trans","Auto"]]},
  {plate:"CL-04", name:"Heritage 240", type:"Classic", price:134, specs:[["0-60","7.4s"],["Roof","Soft-top"],["Seats","2"],["Trans","Manual"]]},
  {plate:"LX-05", name:"Sterling Sedan", type:"Luxury", price:145, specs:[["0-60","4.5s"],["Seats","5"],["Trans","Auto"],["Extra","Massage"]]},
  {plate:"EV-06", name:"Current Wagon", type:"Electric", price:99, specs:[["0-60","4.8s"],["Range","280mi"],["Seats","5"],["Trans","Auto"]]},
  {plate:"SV-07", name:"Basecamp 4x4", type:"SUV", price:128, specs:[["0-60","6.8s"],["Drive","4WD"],["Seats","5"],["Trans","Auto"]]},
  {plate:"SP-08", name:"Redline Spyder", type:"Sports", price:189, specs:[["0-60","2.9s"],["Top","198mph"],["Seats","2"],["Trans","Auto"]]},
  {plate:"LX-09", name:"Regent Coupe", type:"Luxury", price:168, specs:[["0-60","4.1s"],["Seats","4"],["Trans","Auto"],["Extra","Heated"]]}
];
function carSvg(hueA,hueB){
  return `<svg viewBox="0 0 300 130" xmlns="http://www.w3.org/2000/svg">
    <path d="M20 92 C20 78 36 72 58 71 C74 55 100 38 132 36 C160 34 182 39 200 50 C228 48 256 53 276 66 C294 71 305 79 306 91 L306 98 L20 98 Z"
      fill="none" stroke="${hueA}" stroke-width="3" stroke-linejoin="round" stroke-linecap="round"/>
    <circle cx="70" cy="99" r="17" fill="#0B120F" stroke="#2A382F" stroke-width="2"/>
    <circle cx="70" cy="99" r="7" fill="#1B2620" stroke="${hueB}" stroke-width="1.5"/>
    <circle cx="238" cy="99" r="17" fill="#0B120F" stroke="#2A382F" stroke-width="2"/>
    <circle cx="238" cy="99" r="7" fill="#1B2620" stroke="${hueB}" stroke-width="1.5"/>
    <circle cx="298" cy="80" r="3.5" fill="${hueB}"/>
    <line x1="30" y1="98" x2="300" y2="98" stroke="#2A382F" stroke-width="2"/>
  </svg>`;
}

// ---- Car section grid + filters ----
const grid = document.getElementById('fleetGrid');
function renderGrid(filter){
  grid.innerHTML = '';
  fleet.filter(c => filter === 'all' || c.type === filter).forEach(car=>{
    const card = document.createElement('div');
    card.className='card';
    card.innerHTML = `
      <span class="plate">${car.plate} &middot; ${car.type.toUpperCase()}</span>
      ${carSvg('#C9A24B','#E7C878')}
      <h3>${car.name}</h3>
      <div class="type">${car.type}</div>
      <div class="specs">${car.specs.map(s=>`<div class="spec"><div class="k">${s[0]}</div><div class="v">${s[1]}</div></div>`).join('')}</div>
      <div class="card-foot"><div class="price">$${car.price}<span>/day</span></div><a href="#booking">Reserve &rarr;</a></div>
    `;
    grid.appendChild(card);
  });
}
renderGrid('all');
document.getElementById('chipRow').addEventListener('click', (e)=>{
  const chip = e.target.closest('.chip');
  if(!chip) return;
  document.querySelectorAll('.chip').forEach(c=>c.classList.remove('active'));
  chip.classList.add('active');
  renderGrid(chip.dataset.filter);
});

// ---- Booking car list + live summary ----
const bookingFleet = fleet.slice(0,5);
const list = document.getElementById('carList');
bookingFleet.forEach((car,i)=>{
  const row = document.createElement('label');
  row.className = 'select-car-item';
  row.innerHTML = `
    <input type="radio" name="car" value="${car.name}" data-price="${car.price}" ${i===0?'checked':''}>
    <div><div class="name">${car.name}</div><div class="meta">${car.plate} &middot; ${car.type}</div></div>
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

// ---- Scrollspy: highlight the current section in nav + dropdown ----
const sections = document.querySelectorAll('.page-section');
const navLinks = document.querySelectorAll('[data-nav]');
const spy = new IntersectionObserver((entries)=>{
  entries.forEach(entry=>{
    if(entry.isIntersecting){
      const id = entry.target.id;
      navLinks.forEach(l=>{
        l.classList.toggle('current', l.dataset.nav === id);
      });
    }
  });
},{rootMargin:'-40% 0px -55% 0px'});
sections.forEach(s=>spy.observe(s));
</script>
<script src="main.js"></script>
</body>
</html>

