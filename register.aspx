<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="CarRental_Service2.WebForm2" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Account — CARBON</title>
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
        </div>
      </div>
      <a href="cars.aspx">Fleet</a>
      <a href="about.aspx">About us</a>
    </div>
    <div class="navcta">
      <a href="login.aspx" class="btn btn-ghost">Sign in</a>
      <a href="booking.aspx" class="btn btn-brass">Book now</a>
      <button class="menu-btn" aria-label="Menu">&#9776;</button>
    </div>
  </nav>
</header>

<form id="form1" runat="server" onsubmit="return true;">
  <div class="form-row">
    <div class="form-group">
      <label>First name</label>
      <input id="fntxt" name="fntxt" type="text" placeholder="Jordan" required>
    </div>
    <div class="form-group">
      <label>Last name</label>
      <input id="lntxt" name="lntxt" type="text" placeholder="Reyes" required>
    </div>
  </div>
  <div class="form-group">
    <label>Email address</label>
    <input id="emltxt" name="emltxt" type="email" placeholder="you@example.com" required>
  </div>
  <div class="form-group">
    <label>Phone number</label>
    <input id="phntxt" name="phntxt" type="tel" placeholder="(555) 123-4567" required>
  </div>
  <div class="form-row">
    <div class="form-group">
      <label>Password</label>
      <input id="pwdtxt" name="pwdtxt" type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required>
    </div>
    <div class="form-group">
      <label>Confirm password</label>
      <input id="cpwdtxt" name="cpwdtxt" type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required>
    </div>
  </div>
  <div class="form-check">
    <input type="checkbox" required> I agree to the Terms of Service and Privacy Policy
  </div>
  <asp:Button ID="btnRegister" runat="server" Text="Create account" CssClass="btn btn-brass btn-block" OnClick="create_account" />
</form>

    <div class="divider-or">OR SIGN UP WITH</div>
    <div class="social-row">
      <button class="social-btn">Google</button>
      <button class="social-btn">Apple</button>
    </div>

    <div class="form-foot">Already have an account? <a href="login.aspx">Sign in</a></div>
  </div>
</div>

<footer>
  <div class="wrap">
    <div class="foot-bottom" style="margin-top:0;border-top:none;">
      <span>&copy; 2026 Carbon Rentals. All rights reserved.</span>
      <span>Terms &middot; Privacy &middot; Cookies</span>
    </div>
  </div>
</footer>
<script src="main.js"></script>
</body>
</html>

