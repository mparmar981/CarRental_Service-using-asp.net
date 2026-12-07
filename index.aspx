<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="CarRental_Service2.index" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CARBON — Premium Car Rentals</title>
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
      <a href="index.aspx" class="active">Home</a>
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
          <a href="admin_deshboard.aspx">Admin<span class="tag">07</span></a>

        </div>
      </div>
      <a href="cars.aspx">Fleet</a>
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

<section class="carbon-hero">

    <div class="carbon-slides">

        <!-- SLIDE 1 -->
        <div class="carbon-slide active"
             style="background-image: url('images/images (6).jpg');">

            <div class="carbon-content">

                <div class="carbon-label">
                    PREMIUM PERFORMANCE
                </div>

                <h1>
                    VOLTA
                    <span>GT</span>
                </h1>

                <div class="carbon-info">
                    <span>2025</span>
                    <span>Automatic</span>
                    <span>2 Seats</span>
                    <span>Petrol</span>
                </div>

                <p>
                    Pure performance meets everyday luxury.
                    Experience the road from a completely different perspective.
                </p>

                <div class="carbon-buttons">
                    <a href="booking.aspx" class="carbon-book">
                        ▶ Book now
                    </a>

                    <a href="cars.aspx" class="carbon-more">
                        More info
                    </a>
                </div>

            </div>
        </div>


        <!-- SLIDE 2 -->
        <div class="carbon-slide"
             style="background-image: url('images/121176-car-mercedes_amg-street-transport-mercedes_benz-2560x1440.jpg');">

            <div class="carbon-content">

                <div class="carbon-label">
                    LUXURY COLLECTION
                </div>

                <h1>
                    RANGER
                    <span>XL</span>
                </h1>

                <div class="carbon-info">
                    <span>2025</span>
                    <span>Automatic</span>
                    <span>5 Seats</span>
                    <span>Diesel</span>
                </div>

                <p>
                    Command the road with confidence.
                    Space, power and premium comfort.
                </p>

                <div class="carbon-buttons">
                    <a href="booking.aspx" class="carbon-book">
                        ▶ Book now
                    </a>

                    <a href="cars.aspx" class="carbon-more">
                        More info
                    </a>
                </div>

            </div>
        </div>


        <!-- SLIDE 3 -->
        <div class="carbon-slide"
             style="background-image: url('images/HD-wallpaper-rolls-royce-ghost-extended-2021-cars.jpg');">

            <div class="carbon-content">

                <div class="carbon-label">
                    ULTRA LUXURY
                </div>

                <h1>
                    REGENT
                    <span>COUPE</span>
                </h1>

                <div class="carbon-info">
                    <span>2025</span>
                    <span>Automatic</span>
                    <span>4 Seats</span>
                    <span>Petrol</span>
                </div>

                <p>
                    Exceptional craftsmanship.
                    Arrive in silence and travel in absolute comfort.
                </p>

                <div class="carbon-buttons">
                    <a href="booking.aspx" class="carbon-book">
                        ▶ Book now
                    </a>

                    <a href="cars.aspx" class="carbon-more">
                        More info
                    </a>
                </div>

            </div>
        </div>

    </div>


    <!-- DARK OVERLAY -->
    <div class="carbon-overlay"></div>


    <!-- SLIDE SELECTOR -->
    <div class="carbon-navigation">

        <button class="carbon-nav active" data-slide="0">
            <b>01</b>
            <span>VOLTA GT</span>
        </button>

        <button class="carbon-nav" data-slide="1">
            <b>02</b>
            <span>RANGER XL</span>
        </button>

        <button class="carbon-nav" data-slide="2">
            <b>03</b>
            <span>REGENT COUPE</span>
        </button>

    </div>


    <!-- PROGRESS -->
    <div class="carbon-progress">
        <div></div>
    </div>

</section>

<div class="stats">
  <div class="wrap">
    <div class="stat"><div class="num">42</div><div class="label">Cities on the map</div></div>
    <div class="stat"><div class="num">1,200+</div><div class="label">Cars in the fleet</div></div>
    <div class="stat"><div class="num">4.9<span style="font-size:16px;">/5</span></div><div class="label">Average rating</div></div>
    <div class="stat"><div class="num">9 min</div><div class="label">Avg. time to keys</div></div>
  </div>
</div>



<section class="section" id="fleet">
  <div class="wrap">
    <div class="section-head reveal">
      <h2>The current lineup.</h2>
      <p>Every car in the fleet is inspected, detailed, and fueled before your plate is assigned.</p>
    </div>

      <section class="section">
  <div class="wrap">
    
    <div class="fleet-grid reveal" id="fleetGrid"></div>
  </div>

</section>
    <div class="fleet-scroll reveal" id="fleetScroll"></div>
    <div style="text-align:center;margin-top:36px;">
      <a href="cars.aspx" class="btn btn-ghost">View the full fleet &rarr;</a>
    </div>
  </div>
</section>

<section class="section" id="how" style="padding-top:20px;">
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
</section>

<section class="band" id="reviews">
  <div class="wrap reveal">
    <p class="quote">&ldquo;I landed, walked past the rental counters, and my car was already running in the lot. Twenty minutes total, and it was the nicest car I've ever rented.&rdquo;</p>
    <p class="quote-attr">&mdash; DANA R., MEMBER SINCE 2024</p>
  </div>
</section>

<section class="cta-final" id="locations">
  <div class="wrap reveal">
    <h2>Your next drive is one tap away.</h2>
    <a href="booking.aspx" class="btn btn-brass">Book a car now</a>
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
            specs: [
                ["0-60", "3.9s"],
                ["Range", "320mi"],
                ["Seats", "5"],
                ["Trans", "Auto"]
            ]
        },
       

        {
            plate: "SP-01",
            name: "Apex Coupe",
            type: "Sports",
            price: 159,
            image: "images/images (1).jpg",
            specs: [
                ["0-60", "3.2s"],
                ["Top", "190mph"],
                ["Seats", "2"],
                ["Trans", "Manual"]
            ]
        },
        
        {
            plate: "SV-03",
            name: "Ranger XL",
            type: "SUV",
            price: 112,
            image: "images/121176-car-mercedes_amg-street-transport-mercedes_benz-2560x1440.jpg",
            specs: [
                ["0-60", "6.1s"],
                ["Drive", "AWD"],
                ["Seats", "7"],
                ["Trans", "Auto"]
            ]
        },

        {
            plate: "CL-04",
            name: "Heritage 240",
            type: "Classic",
            price: 134,
            image: "images/images (7).jpg",
            specs: [
                ["0-60", "7.4s"],
                ["Roof", "Soft-top"],
                ["Seats", "2"],
                ["Trans", "Manual"]
            ]
        },

        {
            plate: "SV-07",
            name: "Basecamp 4x4",
            type: "SUV",
            price: 128,
            image: "images/images (4).jpg",
            specs: [
                ["0-60", "6.8s"],
                ["Drive", "4WD"],
                ["Seats", "5"],
                ["Trans", "Auto"]
            ]
        },

        {
            plate: "LX-09",
            name: "Regent Coupe",
            type: "Luxury",
            price: 168,
            image: "images/HD-wallpaper-rolls-royce-ghost-extended-2021-cars.jpg",
            specs: [
                ["0-60", "4.1s"],
                ["Seats", "4"],
                ["Trans", "Auto"],
                ["Extra", "Heated"]
            ]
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

                <span class="plate">
                    ${car.plate} &middot; ${car.type.toUpperCase()}
                </span>

                <div class="car-image-container">

                    <img
                        src="${car.image}"
                        alt="${car.name}"
                        class="car-image"
                    >

                </div>

                <h3>${car.name}</h3>

                <div class="type">
                    ${car.type}
                </div>

                <div class="specs">

                    ${car.specs.map(s => `
                        <div class="spec">
                            <div class="k">${s[0]}</div>
                            <div class="v">${s[1]}</div>
                        </div>
                    `).join('')}

                </div>

                <div class="card-foot">

                    <div class="price">
                        $${car.price}<span>/day</span>
                    </div>

                    <a href="booking.aspx">
                        Reserve &rarr;
                    </a>

                </div>
            `;

                grid.appendChild(card);

            });
    }


    render('all');


    document.getElementById('chipRow').addEventListener('click', function (e) {

        const chip = e.target.closest('.chip');

        if (!chip) return;

        document.querySelectorAll('.chip')
            .forEach(c => c.classList.remove('active'));

        chip.classList.add('active');

        render(chip.dataset.filter);

    });

</script>

    <script>
        document.addEventListener("DOMContentLoaded", function () {

            console.log("CARBON HERO: JavaScript loaded");

            const slides = document.querySelectorAll(".carbon-slide");
            const buttons = document.querySelectorAll(".carbon-nav");
            const progress = document.querySelector(".carbon-progress div");

            if (slides.length === 0) {
                console.error("CARBON HERO: No slides found!");
                return;
            }

            let current = 0;

            const duration = 6000;


            function showSlide(index) {

                slides.forEach(function (slide) {
                    slide.classList.remove("active");
                });

                buttons.forEach(function (button) {
                    button.classList.remove("active");
                });


                slides[index].classList.add("active");

                if (buttons[index]) {
                    buttons[index].classList.add("active");
                }


                if (progress) {
                    progress.style.transform =
                        "translateX(" + (index * 100) + "%)";
                }


                console.log("CARBON HERO: Showing slide " + (index + 1));
            }


            function nextSlide() {

                current++;

                if (current >= slides.length) {
                    current = 0;
                }

                showSlide(current);
            }


            buttons.forEach(function (button, index) {

                button.addEventListener("click", function () {

                    current = index;

                    showSlide(current);

                    restartTimer();
                });

            });


            let timer = setInterval(nextSlide, duration);


            function restartTimer() {

                clearInterval(timer);

                timer = setInterval(nextSlide, duration);
            }


            showSlide(0);

        });
    </script>

<script src="main.js"></script>
</body>
</html>
