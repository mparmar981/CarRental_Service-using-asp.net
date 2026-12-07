<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="cars.aspx.cs" Inherits="CarRental_Service2.cars" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Car Section — CARBON</title>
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
      <a href="cars.aspx" class="active">Fleet</a>
      <a href="about.aspx">About us</a>
    </div>
    <div class="navcta">
      <a href="login.aspx" class="btn btn-ghost">Sign in</a>
      <a href="booking.aspx" class="btn btn-brass">Book now</a>
                <a href="admin_deshboard.aspx" class="btn btn-brass" id="btnadmin">Admin</a>

      <button class="menu-btn" aria-label="Menu">&#9776;</button>
    </div>
  </nav>
</header>

<form id="form1" runat="server">
</form>

<section class="page-hero">
  <div class="wrap reveal">
    <div class="breadcrumb"><a href="index.aspx">Home</a> / Car section</div>
    <span class="eyebrow">1,200+ CARS &middot; 42 CITIES</span>
    <h1 style="margin-top:16px;">The full lineup.</h1>
    <p>Filter by type, compare specs, and reserve a plate. Prices shown are per day before taxes.</p>
  </div>
</section>

<section class="section">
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
</section>

<section class="cta-final">
  <div class="wrap reveal">
    <h2>Found your car?</h2>
    <a href="booking.aspx" class="btn btn-brass">Continue to booking</a>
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
        {
            plate: "EV-01",
            name: "Volt GT",
            type: "Electric",
            price: 89,
            image: "images/images (6).jpg",
            specs: [["0-60","3.9s"],["Range","320mi"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "EV-02",
            name: "Volt GT",
            type: "Electric",
            price: 89,
            image: "images/hummer_electric_pickup_8k-2560x1440.jpg",
            specs: [["0-60","3.9s"],["Range","320mi"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "EV-03",
            name: "Volt GT",
            type: "Electric",
            price: 89,
            image: "images/images (8).jpg",
            specs: [["0-60","3.9s"],["Range","320mi"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "EV-04",
            name: "Volt GT",
            type: "Electric",
            price: 89,
            image: "images/images (2).jpg",
            specs: [["0-60","3.9s"],["Range","320mi"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "EV-05",
            name: "Volt GT",
            type: "Electric",
            price: 89,
            image: "images/images.jpg",
            specs: [["0-60","3.9s"],["Range","320mi"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "EV-06",
            name: "Current Wagon",
            type: "Electric",
            price: 99,
            image: "images/mercedes_benz_eq_electric_suv_4k-2560x1440.jpg",
            specs: [["0-60","4.8s"],["Range","280mi"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "SP-01",
            name: "Apex Coupe",
            type: "Sports",
            price: 159,
            image: "images/images (1).jpg",
            specs: [["0-60","3.2s"],["Top","190mph"],["Seats","2"],["Trans","Manual"]]
        },
        {
            plate: "SP-02",
            name: "Redline Spyder",
            type: "Sports",
            price: 189,
            image: "images/images (5).jpg",
            specs: [["0-60","2.9s"],["Top","198mph"],["Seats","2"],["Trans","Auto"]]
        },
        {
            plate: "SP-03",
            name: "Redline Spyder",
            type: "Sports",
            price: 189,
            image: "images/bugatti-tourbillon-2560x1440-17195.jpg",
            specs: [["0-60","2.9s"],["Top","198mph"],["Seats","2"],["Trans","Auto"]]
        },
        {
            plate: "SP-04",
            name: "Redline Spyder",
            type: "Sports",
            price: 189,
            image: "images/images (9).jpg",
            specs: [["0-60","2.9s"],["Top","198mph"],["Seats","2"],["Trans","Auto"]]
        },
        {
            plate: "SV-03",
            name: "Ranger XL",
            type: "SUV",
            price: 112,
            image: "images/121176-car-mercedes_amg-street-transport-mercedes_benz-2560x1440.jpg",
            specs: [["0-60","6.1s"],["Drive","AWD"],["Seats","7"],["Trans","Auto"]]
        },
        {
            plate: "CL-04",
            name: "Heritage 240",
            type: "Classic",
            price: 134,
            image: "images/images (7).jpg",
            specs: [["0-60","7.4s"],["Roof","Soft-top"],["Seats","2"],["Trans","Manual"]]
        },
        {
            plate: "LX-05",
            name: "Sterling Sedan",
            type: "Luxury",
            price: 145,
            image: "images/images (3).jpg",
            specs: [["0-60","4.5s"],["Seats","5"],["Trans","Auto"],["Extra","Massage"]]
        },
        {
            plate: "SV-07",
            name: "Basecamp 4x4",
            type: "SUV",
            price: 128,
            image: "images/images (4).jpg",
            specs: [["0-60","6.8s"],["Drive","4WD"],["Seats","5"],["Trans","Auto"]]
        },
        {
            plate: "LX-09",
            name: "Regent Coupe",
            type: "Luxury",
            price: 168,
            image: "images/HD-wallpaper-rolls-royce-ghost-extended-2021-cars.jpg",
            specs: [["0-60","4.1s"],["Seats","4"],["Trans","Auto"],["Extra","Heated"]]
        }
    ];

    const grid = document.getElementById('fleetGrid');

    function render(filter) {
        grid.innerHTML = '';
        fleet
            .filter(c => filter === 'all' || c.type === filter)
            .forEach(car => {
                const card = document.createElement('div');
                card.className = 'card';
                card.innerHTML = `
                <span class="plate">${car.plate} &middot; ${car.type.toUpperCase()}</span>
                <div class="car-image-container">
                    <img src="${car.image}" alt="${car.name}" class="car-image">
                </div>
                <h3>${car.name}</h3>
                <div class="type">${car.type}</div>
                <div class="specs">
                    ${car.specs.map(s => `
                        <div class="spec">
                            <div class="k">${s[0]}</div>
                            <div class="v">${s[1]}</div>
                        </div>
                    `).join('')}
                </div>
                <div class="card-foot">
                    <div class="price">$${car.price}<span>/day</span></div>
                    <a href="booking.aspx">Reserve &rarr;</a>
                </div>`;
                grid.appendChild(card);
            });
    }

    render('all');

    document.getElementById('chipRow').addEventListener('click', function(e) {
        const chip = e.target.closest('.chip');
        if (!chip) return;
        document.querySelectorAll('.chip').forEach(c => c.classList.remove('active'));
        chip.classList.add('active');
        render(chip.dataset.filter);
    });

</script>
<script src="main.js"></script>
</body>
</html>
