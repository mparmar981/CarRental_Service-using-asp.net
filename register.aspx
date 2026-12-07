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

<div class="auth-wrap">
  <div class="auth-card reveal" style="max-width:520px;">
    <span class="eyebrow">NEW ACCOUNT</span>
    <h1 style="margin-top:18px;">Create account.</h1>
    <p class="sub">Join CARBON and start booking premium vehicles.</p>

    <form id="form1" runat="server">

      <!-- Name -->
      <div class="form-group">
        <label>Full Name</label>
        <input id="txtnm" name="txtnm" type="text" placeholder="e.g. Alex Morgan" required>
      </div>

      <!-- Gender -->
      <div class="form-group">
        <label>Gender</label>
        <select id="ddlgender" name="ddlgender" required>
          <option value="">-- Select Gender --</option>
          <option value="Male">Male</option>
          <option value="Female">Female</option>
          <option value="Other">Other</option>
        </select>
      </div>

      <!-- Email -->
      <div class="form-group">
        <label>Email Address</label>
        <input id="txtemail" name="txtemail" type="email" placeholder="you@example.com" required>
      </div>

      <!-- Password -->
      <div class="form-group">
        <label>Password</label>
        <input id="txtpwd" name="txtpwd" type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required>
      </div>

      <!-- City -->
      <div class="form-group">
        <label>City</label>
        <select id="ddlcity" name="ddlcity" required>
          <option value="">-- Select City --</option>
          <option value="New York">New York</option>
          <option value="Los Angeles">Los Angeles</option>
          <option value="Chicago">Chicago</option>
          <option value="Houston">Houston</option>
          <option value="Phoenix">Phoenix</option>
          <option value="Philadelphia">Philadelphia</option>
          <option value="San Antonio">San Antonio</option>
          <option value="San Diego">San Diego</option>
          <option value="Dallas">Dallas</option>
          <option value="San Jose">San Jose</option>
        </select>
      </div>

      <!-- Mobile -->
      <div class="form-group">
        <label>Mobile Number</label>
        <input id="txtmobile" name="txtmobile" type="tel" placeholder="(555) 123-4567" required>
      </div>

      <!-- Address -->
      <div class="form-group">
        <label>Address</label>
        <input id="txtaddress" name="txtaddress" type="text" placeholder="Street, ZIP" required>
      </div>

      <!-- Image (optional) -->
      <div class="form-group">
        <label>Profile Photo <span style="color:var(--muted);font-size:11px;">(optional)</span></label>
        <asp:FileUpload ID="flpimg" runat="server" CssClass="form-file-input" />
      </div>

      <div class="form-check">
        <label style="display:flex;align-items:center;gap:9px;">
          <input type="checkbox" required> I agree to the Terms of Service and Privacy Policy
        </label>
      </div>

      <asp:Button ID="btnRegister" runat="server" Text="Create account"
        CssClass="btn btn-brass btn-block" OnClick="create_account" />

      <asp:Label ID="lblMsg" runat="server" Visible="false"
        Style="display:block;margin-top:14px;padding:10px 14px;border-radius:8px;
               background:rgba(201,162,75,0.1);color:var(--ivory);font-size:13px;
               border:1px solid rgba(201,162,75,0.35);" />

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
