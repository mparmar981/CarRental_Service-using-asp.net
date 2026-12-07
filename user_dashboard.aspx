
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="user_dashboard.aspx.cs" Inherits="CarRental_Service2.user_dashboard" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Dashboard - CARBON</title>

    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="styles.css" />

    <style>
        body {
            background: #111111;
            color: #f5f1e9;
            font-family: 'Inter', sans-serif;
            margin: 0;
        }

        .dashboard {
            max-width: 1250px;
            margin: auto;
            padding: 45px 25px;
        }

        .welcome {
            background: linear-gradient(120deg, #25221c, #171717);
            border: 1px solid #57472b;
            border-radius: 14px;
            padding: 35px;
            margin-bottom: 35px;
        }

        .welcome h1 {
            font-family: 'Space Grotesk';
            font-size: 34px;
            margin: 12px 0;
        }

        .welcome p {
            color: #aaa;
        }

        .gold { color: #c5a15b; }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: #1c1c1c;
            border: 1px solid #393329;
            padding: 25px;
            border-radius: 12px;
        }

        .stat-card h3 {
            color: #aaa;
            font-size: 14px;
        }

        .stat-card h2 {
            color: #c5a15b;
            font-size: 30px;
            margin: 10px 0;
        }

        .section-title {
            font-family: 'Space Grotesk';
            font-size: 25px;
            margin-bottom: 20px;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .dash-card {
            background: #1c1c1c;
            border: 1px solid #393329;
            border-radius: 12px;
            padding: 25px;
            transition: .3s;
        }

        .dash-card:hover {
            border-color: #c5a15b;
            transform: translateY(-4px);
        }

        .dash-card .symbol {
            font-size: 30px;
            color: #c5a15b;
        }

        .dash-card h3 {
            margin: 18px 0 8px;
        }

        .dash-card p {
            color: #aaa;
            font-size: 14px;
            line-height: 1.6;
        }

        .dash-card a {
            display: inline-block;
            color: #c5a15b;
            text-decoration: none;
            margin-top: 12px;
        }

        .profile {
            margin-top: 35px;
            background: #1c1c1c;
            border: 1px solid #393329;
            padding: 25px;
            border-radius: 12px;
        }

        .profile p {
            color: #bbb;
        }

        .logout {
            background: #c5a15b;
            color: #111;
            border: none;
            padding: 12px 25px;
            border-radius: 5px;
            font-weight: 700;
            cursor: pointer;
        }

        .logout:hover {
            background: #e0bd78;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 5%;
            border-bottom: 1px solid #393329;
        }

        .logo {
            color: #c5a15b;
            font-family: 'Space Grotesk';
            font-size: 25px;
            font-weight: 700;
            text-decoration: none;
        }

        @media(max-width: 750px) {
            .stats, .dashboard-grid {
                grid-template-columns: 1fr;
            }

            .welcome h1 {
                font-size: 27px;
            }

            .topbar {
                gap: 12px;
            }
            .symbol {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(197, 161, 91, 0.12);
    border: 1px solid #8c7040;
    border-radius: 10px;
    color: #c5a15b;
    font-size: 16px;
    font-weight: 700;
    font-family: 'Space Grotesk', sans-serif;
}
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <header class="topbar">
        <a href="index.aspx" class="logo">CARBON</a>

        <asp:Button
            ID="btnLogout"
            runat="server"
            Text="Logout"
            CssClass="logout"
            OnClick="btnLogout_Click"
            CausesValidation="false" />
    </header>

    <main class="dashboard">

        <!-- Welcome Section -->
        <section class="welcome">
            <span class="gold">CUSTOMER DASHBOARD</span>

            <h1>
                Welcome back,
                <asp:Label ID="lblUserName" runat="server" Text="Member" />!
            </h1>

            <p>
                Manage your bookings, explore our fleet and enjoy
                your next journey with CARBON Rentals.
            </p>
        </section>

        <!-- Statistics -->
        <section class="stats">

            <div class="stat-card">
                <h3>Total Bookings</h3>
                <h2>
                    <asp:Label ID="lblTotalBookings" runat="server" Text="0" />
                </h2>
                <p>Your booking history</p>
            </div>

            <div class="stat-card">
                <h3>Active Bookings</h3>
                <h2>
                    <asp:Label ID="lblActiveBookings" runat="server" Text="0" />
                </h2>
                <p>Your current reservations</p>
            </div>

            <div class="stat-card">
                <h3>Account Status</h3>
                <h2>Active</h2>
                <p>Welcome to CARBON</p>
            </div>

        </section>

       
<div class="dashboard-grid">

    <div class="dash-card">
        <div class="symbol">01</div>
        <h3>Explore Cars</h3>
        <p>Discover our premium car collection and choose your next ride.</p>
        <a href="cars.aspx">Explore Fleet </a>
    </div>

    <div class="dash-card">
        <div class="symbol">02</div>
        <h3>Book a Car</h3>
        <p>Reserve your preferred vehicle for your next journey.</p>
        <a href="booking.aspx">Book Now </a>
    </div>

    <div class="dash-card">
        <div class="symbol">03</div>
        <h3>My Bookings</h3>
        <p>View your previous and current car rental reservations.</p>
        <a href="my_bookings.aspx">View Bookings </a>
    </div>

    <div class="dash-card">
        <div class="symbol">04</div>
        <h3>My Profile</h3>
        <p>Manage your personal account information.</p>
        <a href="my_profile.aspx">View Profile </a>
    </div>

    <div class="dash-card">
        <div class="symbol">05</div>
        <h3>Booking History</h3>
        <p>Track your previous rental transactions.</p>
        <a href="booking_history.aspx">View History </a>
    </div>

    <div class="dash-card">
        <div class="symbol">06</div>
        <h3>Customer Support</h3>
        <p>Contact our team for assistance with your rental.</p>
        <a href="about.aspx">Contact Us </a>
    </div>

</div>

        <!-- Profile Information -->
        <section class="profile">
            <h2 class="section-title">Account Information</h2>

            <p>
                <strong class="gold">Email Address:</strong>
                <asp:Label ID="lblEmail" runat="server" />
            </p>

            <p>
                <strong class="gold">Customer ID:</strong>
                <asp:Label ID="lblUserId" runat="server" />
            </p>
        </section>

    </main>

    <footer style="text-align:center;padding:25px;color:#888;border-top:1px solid #393329;">
        © 2026 CARBON Rentals. All Rights Reserved.
    </footer>

</form>

</body>
</html>
