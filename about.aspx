<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="CarRental_Service2.about" %>

<!DOCTYPE html>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us — CARBON</title>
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
                      <a href="admin_deshboard.aspx">Admin Login <span class="tag">07</span></a>

        </div>
      </div>
      <a href="cars.aspx">Fleet</a>
      <a href="about.aspx" class="active">About us</a>
    </div>
    <div class="navcta">
      <a href="login.aspx" class="btn btn-ghost">Sign in</a>
      <a href="booking.aspx" class="btn btn-brass">Book now</a>
                <a href="admin_login.aspx" class="btn btn-brass">Admin login</a>

      <button class="menu-btn" aria-label="Menu">&#9776;</button>
    </div>
  </nav>
</header>

<section class="page-hero">
  <div class="wrap reveal">
    <div class="breadcrumb"><a href="index.html">Home</a> / About us</div>
    <span class="eyebrow">SINCE 2019</span>
    <h1 style="margin-top:16px;">Built by people who were<br>tired of renting cars.</h1>
    <p>CARBON started as a two-city experiment: what if picking up a rental felt like picking up your own car? No counters, no upsells, no forty-minute wait behind a family of six. Six years later, we run the same promise across 42 cities.</p>
  </div>
</section>

<section class="section">
  <div class="wrap">
    <div class="about-split reveal">
      <div>
        <span class="eyebrow">OUR STORY</span>
        <h2 style="margin-top:18px;font-size:clamp(24px,3vw,34px);">From one lot in Austin to a fleet of 1,200.</h2>
        <p style="margin-top:18px;color:var(--muted);line-height:1.7;font-size:15px;">
          Our founders spent a combined nine years working rental counters before starting CARBON. They kept a running list of everything that made the experience worse than it needed to be &mdash; and built the opposite of it. Every car is verified and unlocked from your phone, every price is shown before you commit, and every plate in the fleet is under five years old.
        </p>
        <p style="margin-top:14px;color:var(--muted);line-height:1.7;font-size:15px;">
          Today the fleet spans electric commuters, weekend sports cars, and family SUVs, all inspected on a rolling schedule instead of once a year.
        </p>
      </div>
      <div class="timeline">
        <div>
          <div class="yr">2019</div>
          <h4>First lot opens in Austin</h4>
          <p>12 cars, one app, zero counters.</p>
        </div>
        <div>
          <div class="yr">2021</div>
          <h4>Expanded to 15 cities</h4>
          <p>Added electric vehicles to the fleet.</p>
        </div>
        <div>
          <div class="yr">2023</div>
          <h4>Phone-key unlock launched</h4>
          <p>Average pickup time dropped to 9 minutes.</p>
        </div>
        <div>
          <div class="yr">2026</div>
          <h4>42 cities, 1,200+ cars</h4>
          <p>Still run by people who hated the old way.</p>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section" style="padding-top:0;">
  <div class="wrap">
    <div class="section-head reveal">
      <h2>What we optimize for.</h2>
      <p>Three things guide every decision, from fleet purchasing to app design.</p>
    </div>
    <div class="value-grid reveal">
      <div class="value-card">
        <div class="num mono">SPEED</div>
        <h3>Minutes, not hours</h3>
        <p>From booking to driving off the lot averages nine minutes. If a step doesn't need to exist, we remove it.</p>
      </div>
      <div class="value-card">
        <div class="num mono">TRANSPARENCY</div>
        <h3>The price you see, you pay</h3>
        <p>No surprise fees at the counter. Insurance, mileage, and taxes are shown before you confirm.</p>
      </div>
      <div class="value-card">
        <div class="num mono">CONDITION</div>
        <h3>A fleet that's actually maintained</h3>
        <p>Every car is inspected after each rental, not on an annual cycle. Average fleet age: 2.1 years.</p>
      </div>
    </div>
  </div>
</section>

<section class="cta-final">
  <div class="wrap reveal">
    <h2>Come see the fleet for yourself.</h2>
    <a href="cars.aspx" class="btn btn-brass">Browse the fleet</a>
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
<script src="main.js"></script>
</body>
</html>

