<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="admin_deshboard.aspx.cs" Inherits="CarRental_Service2.admin_dashboard" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CARBON | Admin Dashboard</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
<style>
*{ margin:0; padding:0; box-sizing:border-box; }
:root{
  --bg:#111; --sidebar:#171717; --card:#1d1d1d; --card-hi:#252525;
  --brass:#c6a46a; --brass-hi:#dfbd85; --text:#f5f2ec;
  --muted:#929292; --border:#34312b; --danger:#c0392b;
}
body{ font-family:'Inter',sans-serif; background:var(--bg); color:var(--text); }
a{ text-decoration:none; color:inherit; }

/* SIDEBAR */
.sidebar{ position:fixed; left:0; top:0; width:250px; height:100vh;
  background:var(--sidebar); border-right:1px solid var(--border);
  padding:28px 16px; overflow-y:auto; z-index:10; }
.brand{ font-family:'Space Grotesk',sans-serif; font-size:26px; font-weight:700;
  letter-spacing:4px; color:var(--brass); text-align:center; }
.brand-sub{ font-family:'JetBrains Mono',monospace; font-size:9px; text-align:center;
  letter-spacing:3px; color:var(--muted); margin-top:6px; margin-bottom:36px; }
.menu-label{ color:#666; font-family:'JetBrains Mono',monospace; font-size:9px;
  letter-spacing:2px; margin:22px 10px 10px; text-transform:uppercase; }
.menu a{ display:flex; align-items:center; gap:12px; color:#aaa; padding:12px 13px;
  border-radius:6px; font-size:13px; margin-bottom:4px; transition:.2s; }
.menu a:hover, .menu a.active{ background:var(--brass); color:#151515; }
.menu-icon{ font-size:16px; width:20px; text-align:center; }
.sidebar-footer{ border-top:1px solid var(--border); margin-top:30px; padding-top:18px; }

/* MAIN */
.main{ margin-left:250px; padding:30px 36px; min-height:100vh; }

/* TOPBAR */
.topbar{ display:flex; align-items:center; justify-content:space-between;
  gap:16px; margin-bottom:30px; flex-wrap:wrap; }
.topbar h1{ font-family:'Space Grotesk',sans-serif; font-size:26px; font-weight:600; }
.topbar p{ color:var(--muted); font-size:13px; margin-top:6px; }
.admin-profile{ display:flex; align-items:center; gap:12px; background:var(--card);
  border:1px solid var(--border); padding:10px 16px; border-radius:8px; }
.admin-avatar{ width:36px; height:36px; background:#3b3224; color:var(--brass);
  border-radius:50%; display:grid; place-items:center; font-size:16px; }
.admin-info strong{ display:block; font-size:12px; }
.admin-info small{ color:var(--muted); font-size:10px; }

/* WELCOME */
.welcome{ padding:28px 30px; border-radius:10px; margin-bottom:28px;
  background:linear-gradient(110deg,#302719,#1c1c1c 75%);
  border:1px solid #51432e; }
.welcome span{ font-family:'JetBrains Mono',monospace; color:var(--brass);
  font-size:10px; letter-spacing:3px; }
.welcome h2{ font-family:'Space Grotesk',sans-serif; font-size:22px; margin:12px 0; }
.welcome p{ color:#aaa; font-size:13px; line-height:1.7; }

/* STAT CARDS */
.sec-title{ font-family:'Space Grotesk',sans-serif; font-size:16px;
  font-weight:500; margin-bottom:16px; }
.stats{ display:grid; grid-template-columns:repeat(4,1fr); gap:16px; margin-bottom:28px; }
.stat-card{ background:var(--card); border:1px solid var(--border);
  padding:22px; border-radius:9px; transition:.2s; }
.stat-card:hover{ border-color:var(--brass); transform:translateY(-3px); }
.stat-top{ display:flex; justify-content:space-between; align-items:center; margin-bottom:18px; }
.stat-icon{ font-size:20px; color:var(--brass); }
.stat-card h3{ font-size:11px; font-weight:normal; color:var(--muted);
  font-family:'JetBrains Mono',monospace; letter-spacing:.05em; }
.stat-card h2{ font-size:30px; font-family:'JetBrains Mono',monospace;
  margin-top:8px; color:var(--brass-hi); }
.stat-card small{ display:block; color:#777; margin-top:8px; font-size:10px; }

/* PANEL */
.panel{ background:var(--card); border:1px solid var(--border);
  padding:22px; border-radius:9px; margin-bottom:22px; }
.panel-header{ display:flex; justify-content:space-between; align-items:center;
  gap:10px; margin-bottom:20px; }
.panel-header h2{ font-family:'Space Grotesk',sans-serif; font-size:16px; font-weight:500; }
.view-all{ color:var(--brass); font-family:'JetBrains Mono',monospace; font-size:11px; }
.tbl-wrap{ overflow-x:auto; }

/* TABLES */
table.adm-tbl{ width:100%; border-collapse:collapse; font-size:13px; min-width:600px; }
table.adm-tbl th{ color:var(--brass); font-family:'JetBrains Mono',monospace;
  font-size:10px; font-weight:normal; text-align:left; padding:12px 10px;
  border-bottom:1px solid var(--border); letter-spacing:.06em; text-transform:uppercase;
  white-space:nowrap; }
table.adm-tbl td{ color:#bbb; font-size:12px; padding:14px 10px;
  border-bottom:1px solid #2a2825; vertical-align:middle; }
table.adm-tbl tr:last-child td{ border-bottom:none; }
table.adm-tbl tr:hover td{ background:var(--card-hi); }
.mono-cell{ font-family:'JetBrains Mono',monospace; font-size:11px; color:var(--muted); }

/* avatar cell */
.user-cell{ display:flex; align-items:center; gap:10px; }
.user-av{ width:32px; height:32px; border-radius:50%; background:#3b3224;
  color:var(--brass); display:grid; place-items:center; font-size:13px;
  font-weight:700; flex-shrink:0; font-family:'Space Grotesk',sans-serif; }
.user-name{ font-size:13px; color:var(--text); font-weight:500; }
.user-email{ font-size:11px; color:var(--muted); font-family:'JetBrains Mono',monospace;
  margin-top:2px; }

/* delete link */
.del-lnk{ font-family:'JetBrains Mono',monospace; font-size:11px; font-weight:600;
  color:var(--danger) !important; border:1px solid rgba(192,57,43,.35);
  padding:4px 10px; border-radius:5px; transition:background .18s; }
.del-lnk:hover{ background:rgba(192,57,43,.12); border-color:var(--danger); }

/* pager */
.adm-pager td{ padding:12px 10px; text-align:center;
  border-top:1px solid var(--border); }
.adm-pager a, .adm-pager span{ font-family:'JetBrains Mono',monospace;
  font-size:11px; color:var(--brass) !important; margin:0 4px; }

/* search bar */
.search-wrap{ display:flex; gap:10px; align-items:center; flex-wrap:wrap; }
.admin-search{ background:var(--card-hi); border:1px solid var(--border);
  border-radius:7px; padding:9px 14px; color:var(--text); font-size:13px;
  font-family:'Inter',sans-serif; width:240px; transition:border-color .18s; }
.admin-search:focus{ outline:none; border-color:var(--brass); }
.btn-brass-sm, .btn-ghost-sm{ font-family:'Space Grotesk',sans-serif; font-weight:600;
  font-size:12px; letter-spacing:.05em; border-radius:7px; padding:9px 18px;
  cursor:pointer; border:none; transition:background .18s; }
.btn-brass-sm{ background:var(--brass); color:#111; }
.btn-brass-sm:hover{ background:var(--brass-hi); }
.btn-ghost-sm{ background:transparent; color:var(--text);
  border:1px solid var(--border); }
.btn-ghost-sm:hover{ border-color:var(--brass); color:var(--brass-hi); }

/* alert */
.adm-alert{ display:block; padding:11px 16px; border-radius:7px; font-size:13px;
  background:rgba(198,164,106,.1); color:var(--text);
  border:1px solid rgba(198,164,106,.35); margin-bottom:20px; }

/* quick actions */
.quick-grid{ display:grid; grid-template-columns:1fr 1fr; gap:12px; }
.qa{ background:var(--card-hi); border:1px solid var(--border); border-radius:8px;
  padding:18px 10px; text-align:center; color:#ddd; transition:.2s; display:block; }
.qa:hover{ background:var(--brass); color:#111; border-color:var(--brass); }
.qa-icon{ display:block; font-size:22px; margin-bottom:10px; }
.qa span:last-child{ font-size:11px; }

/* content grid */
.content-grid{ display:grid; grid-template-columns:1.6fr 1fr; gap:20px; margin-bottom:22px; }

/* footer */
.adm-footer{ text-align:center; padding:22px; color:#555;
  font-size:11px; border-top:1px solid var(--border); margin-top:14px; }

@media(max-width:1100px){
  .stats{ grid-template-columns:repeat(2,1fr); }
  .content-grid{ grid-template-columns:1fr; }
}
@media(max-width:700px){
  .sidebar{ position:relative; width:100%; height:auto; }
  .main{ margin-left:0; padding:20px 16px; }
}
@media(max-width:420px){
  .stats{ grid-template-columns:1fr; }
}
</style>
</head>
<body>

<form id="form1" runat="server">

<!-- ── SIDEBAR ── -->
<aside class="sidebar">
  <div class="brand">CARBON</div>
  <div class="brand-sub">ADMINISTRATION</div>

  <nav class="menu">
    <div class="menu-label">Main Menu</div>
    <a href="admin_deshboard.aspx" class="active">
      <span class="menu-icon">&#9638;</span> Dashboard
    </a>
    <a href="cars.aspx">
      <span class="menu-icon">&#128663;</span> View Cars
    </a>
    <a href="register.aspx">
      <span class="menu-icon">&#128100;</span> Registrations
    </a>
    <a href="booking.aspx">
      <span class="menu-icon">&#128466;</span> Bookings
    </a>

    <div class="menu-label">Website Pages</div>
    <a href="index.aspx">
      <span class="menu-icon">&#127968;</span> Home
    </a>
    <a href="about.aspx">
      <span class="menu-icon">&#8505;</span> About Us
    </a>
    <a href="cars.aspx">
      <span class="menu-icon">&#128664;</span> Car Section
    </a>
    <a href="login.aspx">
      <span class="menu-icon">&#128274;</span> Login Page
    </a>

    <div class="sidebar-footer">
      <a href="index.aspx">
        <span class="menu-icon">&#8617;</span> Back to Website
      </a>
      <a href="login.aspx" onclick="Session.Abandon()">
        <span class="menu-icon">&#10006;</span> Logout
      </a>
      <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click"
        CausesValidation="false"
        Style="background:transparent;border:none;color:#aaa;cursor:pointer;
               font-size:13px;padding:12px 13px;width:100%;text-align:left;
               display:flex;gap:12px;" />
    </div>
  </nav>
</aside>

<!-- ── MAIN ── -->
<main class="main">

  <!-- TOPBAR -->
  <header class="topbar">
    <div>
      <h1>Dashboard Overview</h1>
      <p>Manage your CARBON car rental business from one place.</p>
    </div>
    <div class="admin-profile">
      <div class="admin-avatar">&#9881;</div>
      <div class="admin-info">
        <strong>Administrator</strong>
        <small>System Admin</small>
      </div>
    </div>
  </header>

  <!-- WELCOME -->
  <section class="welcome">
    <span>CARBON MANAGEMENT SYSTEM</span>
    <h2>Welcome to your Admin Panel.</h2>
    <p>Manage your rental fleet, monitor registrations, and track your
       business performance — all with live database data.</p>
  </section>

  <!-- ALERT -->
  <asp:Label ID="lblMsg" runat="server" CssClass="adm-alert" Visible="false" />

  <!-- STAT CARDS -->
  <h2 class="sec-title">Live Business Overview</h2>
  <section class="stats">
    <div class="stat-card">
      <div class="stat-top">
        <h3>Total Users</h3>
        <span class="stat-icon">&#128100;</span>
      </div>
      <h2><asp:Label ID="lblTotalUsers"   runat="server" Text="0" /></h2>
      <small>Registered customers</small>
    </div>
    <div class="stat-card">
      <div class="stat-top">
        <h3>Male Users</h3>
        <span class="stat-icon">&#9794;</span>
      </div>
      <h2><asp:Label ID="lblMaleCount"    runat="server" Text="0" /></h2>
      <small>Male registrations</small>
    </div>
    <div class="stat-card">
      <div class="stat-top">
        <h3>Female Users</h3>
        <span class="stat-icon">&#9792;</span>
      </div>
      <h2><asp:Label ID="lblFemaleCount"  runat="server" Text="0" /></h2>
      <small>Female registrations</small>
    </div>
    <div class="stat-card">
      <div class="stat-top">
        <h3>Cities</h3>
        <span class="stat-icon">&#127968;</span>
      </div>
      <h2><asp:Label ID="lblCityCount"    runat="server" Text="0" /></h2>
      <small>Distinct cities</small>
    </div>
  </section>

  <!-- CONTENT GRID -->
  <section class="content-grid">

    <!-- ALL USERS TABLE -->
    <div class="panel">
      <div class="panel-header">
        <h2>All Registered Users</h2>
        <div class="search-wrap">
          <asp:TextBox ID="txtSearch" runat="server" CssClass="admin-search"
            placeholder="Search name or email..." />
          <asp:Button ID="btnSearch" runat="server" Text="Search"
            CssClass="btn-brass-sm" OnClick="btnSearch_Click" />
          <asp:Button ID="btnReset"  runat="server" Text="Reset"
            CssClass="btn-ghost-sm"  OnClick="btnReset_Click" CausesValidation="false" />
        </div>
      </div>
      <div class="tbl-wrap">
        <asp:GridView ID="gvUsers" runat="server"
          AutoGenerateColumns="false"
          CssClass="adm-tbl"
          OnRowCommand="gvUsers_RowCommand"
          AllowPaging="true"
          PageSize="8"
          OnPageIndexChanging="gvUsers_PageIndexChanging"
          PagerStyle-CssClass="adm-pager"
          EmptyDataText="No users found.">
          <Columns>
            <asp:BoundField DataField="Id" HeaderText="ID"
              ItemStyle-CssClass="mono-cell" HeaderStyle-Width="45px" />

            <asp:TemplateField HeaderText="User">
              <ItemTemplate>
                <div class="user-cell">
                  <div class="user-av"><%# Eval("Name").ToString().Substring(0,1).ToUpper() %></div>
                  <div>
                    <div class="user-name"><%# Eval("Name") %></div>
                    <div class="user-email"><%# Eval("Email") %></div>
                  </div>
                </div>
              </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="Gender"  HeaderText="Gender" />
            <asp:BoundField DataField="Mobile"  HeaderText="Mobile"
              ItemStyle-CssClass="mono-cell" />
            <asp:BoundField DataField="City"    HeaderText="City" />
            <asp:BoundField DataField="Address" HeaderText="Address"
              ItemStyle-CssClass="mono-cell" />

            <asp:TemplateField HeaderText="Action" HeaderStyle-Width="80px">
              <ItemTemplate>
                <asp:LinkButton runat="server"
                  CommandName="cmd_del"
                  CommandArgument='<%# Eval("Id") %>'
                  CssClass="del-lnk"
                  CausesValidation="false"
                  OnClientClick="return confirm('Delete this user permanently?');">
                  Delete
                </asp:LinkButton>
              </ItemTemplate>
            </asp:TemplateField>
          </Columns>
        </asp:GridView>
      </div>
    </div>

    <!-- QUICK ACTIONS -->
    <div class="panel">
      <div class="panel-header"><h2>Quick Actions</h2></div>
      <div class="quick-grid">
        <a href="register.aspx" class="qa">
          <span class="qa-icon">&#128100;</span>
          <span>Registrations</span>
        </a>
        <a href="cars.aspx" class="qa">
          <span class="qa-icon">&#128663;</span>
          <span>View Cars</span>
        </a>
        <a href="booking.aspx" class="qa">
          <span class="qa-icon">&#128466;</span>
          <span>Bookings</span>
        </a>
        <a href="about.aspx" class="qa">
          <span class="qa-icon">&#8505;</span>
          <span>About Page</span>
        </a>
        <a href="index.aspx" class="qa">
          <span class="qa-icon">&#127968;</span>
          <span>Home Page</span>
        </a>
        <a href="login.aspx" class="qa">
          <span class="qa-icon">&#128274;</span>
          <span>Login Page</span>
        </a>
      </div>
    </div>

  </section>

  <!-- WEBSITE PAGES TABLE -->
  <div class="panel">
    <div class="panel-header"><h2>All Website Pages</h2></div>
    <div class="tbl-wrap">
      <table class="adm-tbl">
        <thead>
          <tr>
            <th>Page</th>
            <th>Description</th>
            <th>Link</th>
          </tr>
        </thead>
        <tbody>
          <tr><td>Home</td><td>Main landing page with hero slider and fleet preview.</td>
              <td><a href="index.aspx"   class="view-all">Open &rarr;</a></td></tr>
          <tr><td>About Us</td><td>Company history, values and timeline.</td>
              <td><a href="about.aspx"   class="view-all">Open &rarr;</a></td></tr>
          <tr><td>Car Section</td><td>Full fleet listing with filter chips.</td>
              <td><a href="cars.aspx"    class="view-all">Open &rarr;</a></td></tr>
          <tr><td>Booking</td><td>Car reservation form and summary card.</td>
              <td><a href="booking.aspx" class="view-all">Open &rarr;</a></td></tr>
          <tr><td>Login</td><td>Customer sign-in page.</td>
              <td><a href="login.aspx"   class="view-all">Open &rarr;</a></td></tr>
          <tr><td>Register</td><td>New customer registration form.</td>
              <td><a href="register.aspx"class="view-all">Open &rarr;</a></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <footer class="adm-footer">
    &copy; 2026 CARBON Car Rental Management System. All Rights Reserved.
  </footer>

</main>
</form>

<script src="main.js"></script>
</body>
</html>
