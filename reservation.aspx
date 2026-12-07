
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reservation.aspx.cs" Inherits="CarRental_Service2.reservation" ResponseEncoding="utf-8" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Reservation Confirmed - CARBON</title>

    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet" />

    <link rel="stylesheet" href="styles.css" />

    <style>
        body {
            background: #111;
            color: #f5f1e9;
            font-family: 'Inter', sans-serif;
            margin: 0;
        }

        .confirm-wrapper {
            max-width: 850px;
            margin: 65px auto;
            padding: 20px;
        }

        .confirm-card {
            background: #1c1c1c;
            border: 1px solid #514329;
            border-radius: 16px;
            padding: 40px;
        }

        .success-icon {
            width: 75px;
            height: 75px;
            background: rgba(197,161,91,.15);
            border: 2px solid #c5a15b;
            color: #c5a15b;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 38px;
            margin: 0 auto 22px;
        }

        .heading {
            text-align: center;
            font-family: 'Space Grotesk', sans-serif;
        }

        .heading h1 {
            font-size: 34px;
            margin: 10px 0;
        }

        .gold {
            color: #c5a15b;
        }

        .muted {
            color: #aaa;
            line-height: 1.7;
        }

        .reference {
            background: #29251d;
            border: 1px dashed #c5a15b;
            padding: 18px;
            border-radius: 9px;
            text-align: center;
            margin: 28px 0;
        }

        .reference strong {
            display: block;
            font-size: 23px;
            color: #c5a15b;
            margin-top: 8px;
        }

        .details-title {
            font-family: 'Space Grotesk';
            font-size: 21px;
            margin: 28px 0 15px;
        }

        .details {
            border: 1px solid #393329;
            border-radius: 10px;
            overflow: hidden;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            padding: 15px 18px;
            border-bottom: 1px solid #393329;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-row span:first-child {
            color: #aaa;
        }

        .detail-row span:last-child {
            text-align: right;
            font-weight: 600;
        }

        .total-row {
            background: #29251d;
            color: #c5a15b;
            font-size: 19px;
            font-weight: 700;
        }

        .buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 30px;
        }

        .buttons a {
            text-decoration: none;
            padding: 14px 25px;
            border-radius: 5px;
            font-weight: 600;
        }

        .home-btn {
            background: #c5a15b;
            color: #111;
        }

        .fleet-btn {
            border: 1px solid #c5a15b;
            color: #c5a15b;
        }

        .notice {
            text-align: center;
            color: #999;
            font-size: 13px;
            margin-top: 25px;
        }

        @media(max-width:600px) {
            .confirm-card {
                padding: 22px;
            }

            .heading h1 {
                font-size: 27px;
            }

            .detail-row {
                font-size: 13px;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <header style="padding:20px 6%;border-bottom:1px solid #393329;">
        <a href="index.aspx" style="text-decoration:none;color:#c5a15b;font-size:25px;font-weight:700;">
            CARBON
        </a>
    </header>

    <main class="confirm-wrapper">

        <div class="confirm-card">

            <div class="heading">

                <div class="success-icon">&#10003;</div>

                <span class="gold">CARBON RENTALS</span>

                <h1>Reservation Confirmed!</h1>

                <p class="muted">
                    Thank you for choosing CARBON.
                    Your reservation details are shown below.
                </p>

            </div>

            <div class="reference">
                <span class="muted">BOOKING REFERENCE</span>

                <strong>
                    <asp:Label ID="lblBookingId" runat="server" />
                </strong>
            </div>

            <h2 class="details-title">Vehicle Details</h2>

            <div class="details">

                <div class="detail-row">
                    <span>Selected Car</span>
                    <span><asp:Label ID="lblCar" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Daily Rental Price</span>
                    <span><asp:Label ID="lblRate" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Rental Duration</span>
                    <span><asp:Label ID="lblDuration" runat="server" /></span>
                </div>

            </div>

            <h2 class="details-title">Trip Details</h2>

            <div class="details">

                <div class="detail-row">
                    <span>Pickup Location</span>
                    <span><asp:Label ID="lblPickup" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Return Location</span>
                    <span><asp:Label ID="lblReturn" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Pickup Date</span>
                    <span><asp:Label ID="lblPickupDate" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Return Date</span>
                    <span><asp:Label ID="lblReturnDate" runat="server" /></span>
                </div>

            </div>

            <h2 class="details-title">Driver Details</h2>

            <div class="details">

                <div class="detail-row">
                    <span>Driver Name</span>
                    <span><asp:Label ID="lblDriver" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Driving License</span>
                    <span><asp:Label ID="lblLicense" runat="server" /></span>
                </div>

            </div>

            <h2 class="details-title">Payment Summary</h2>

            <div class="details">

                <div class="detail-row">
                    <span>Rental Subtotal</span>
                    <span><asp:Label ID="lblSubtotal" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Insurance</span>
                    <span><asp:Label ID="lblInsurance" runat="server" /></span>
                </div>

                <div class="detail-row">
                    <span>Taxes &amp; Fees</span>
                    <span><asp:Label ID="lblTax" runat="server" /></span>
                </div>

                <div class="detail-row total-row">
                    <span>Total Due</span>
                    <span><asp:Label ID="lblTotal" runat="server" /></span>
                </div>

            </div>

            <div class="buttons">

                <a href="index.aspx" class="home-btn">
                    Back to Home
                </a>

                <a href="cars.aspx" class="fleet-btn">
                    Explore More Cars
                </a>

            </div>

            <p class="notice">
                Thank you for booking with CARBON Rentals.
                Please keep your booking reference for future communication.
            </p>

        </div>

    </main>

    <footer style="text-align:center;padding:25px;color:#888;border-top:1px solid #393329;">
        &copy; 2026 CARBON Rentals. All Rights Reserved.
    </footer>

</form>

</body>
</html>

