<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="CarRental_Service2.login" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sign In — CARBON</title>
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
      <a href="register.aspx" class="btn btn-ghost">Create account</a>
      <a href="booking.aspx" class="btn btn-brass">Book now</a>
                <a href="admin_deshboard.aspx" class="btn btn-brass" id="btnadmin">Admin</a>

      <button class="menu-btn" aria-label="Menu">&#9776;</button>
    </div>
  </nav>
</header>

<div class="auth-wrap">
  <div class="auth-card reveal">
    <span class="eyebrow">MEMBER SIGN IN</span>
    <h1 style="margin-top:18px;">Welcome back.</h1>
    <p class="sub">Sign in to manage your bookings and keep renting keyless.</p>
    <form id="form1" runat="server">
      <div class="form-group">
    <label>Email address</label>

    <asp:TextBox
        ID="emltxt"
        runat="server"
        TextMode="Email"
        CssClass="form-control"
        placeholder="you@example.com">
    </asp:TextBox>
</div>
      
        <div class="form-group">
    <label>Password</label>

    <asp:TextBox
        ID="pwdtxt"
        runat="server"
        TextMode="Password"
        CssClass="form-control"
        placeholder="Enter password">
    </asp:TextBox>
</div>
      <div class="form-check">
        <label style="display:flex;align-items:center;gap:9px;"><input type="checkbox"> Keep me signed in</label>
        <a href="#" style="margin-left:auto;color:var(--brass-hi);">Forgot password?</a>
      </div>
        <asp:Button
    ID="btnLogin"
    runat="server"
    Text="Sign in"
    CssClass="btn btn-brass btn-block"
    OnClick="btnLogin_Click" />

<asp:Label
    ID="Label1"
    runat="server"
    ForeColor="Red">
</asp:Label>
      <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
    </form>
    <div class="divider-or">OR CONTINUE WITH</div>
    <div class="social-row">
      <button class="social-btn">Google</button>
      <button class="social-btn">Apple</button>
    </div>
    <div class="form-foot">Don't have an account? <a href="register.aspx">Create one</a></div>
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
