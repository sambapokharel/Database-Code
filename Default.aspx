<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CinemaBookingSystem.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-home"></i> Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section -->
    <div class="hero-section">
        <h1><i class="fas fa-film"></i> CineBook - Cinema Booking System</h1>
        <p>Welcome to the Cinema Ticket Booking Management System. Manage movies, theaters, showtimes, customers, and tickets all from one centralized dashboard.</p>
    </div>

    <!-- Stats Cards -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon movies"><i class="fas fa-video"></i></div>
            <div class="stat-info">
                <h3><asp:Label ID="lblTotalMovies" runat="server" Text="0" /></h3>
                <p>Total Movies</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon customers"><i class="fas fa-users"></i></div>
            <div class="stat-info">
                <h3><asp:Label ID="lblTotalCustomers" runat="server" Text="0" /></h3>
                <p>Registered Customers</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon tickets"><i class="fas fa-ticket-alt"></i></div>
            <div class="stat-info">
                <h3><asp:Label ID="lblTotalTickets" runat="server" Text="0" /></h3>
                <p>Total Tickets</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon theaters"><i class="fas fa-building"></i></div>
            <div class="stat-info">
                <h3><asp:Label ID="lblTotalTheatres" runat="server" Text="0" /></h3>
                <p>Theaters</p>
            </div>
        </div>
    </div>

    <!-- Quick Links -->
    <div class="card">
        <div class="card-title"><i class="fas fa-th-large"></i> Quick Navigation</div>
        <div class="quick-links">
            <a href="UserDetails.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-users"></i></div>
                <div class="quick-link-text">
                    <h4>User Details</h4>
                    <p>Manage customer records</p>
                </div>
            </a>
            <a href="TheaterCityHallDetails.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-building"></i></div>
                <div class="quick-link-text">
                    <h4>Theater / Hall Details</h4>
                    <p>Manage theater halls &amp; locations</p>
                </div>
            </a>
            <a href="ShowtimesDetails.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-clock"></i></div>
                <div class="quick-link-text">
                    <h4>Showtimes</h4>
                    <p>Schedule movies in halls</p>
                </div>
            </a>
            <a href="MovieDetails.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-video"></i></div>
                <div class="quick-link-text">
                    <h4>Movies</h4>
                    <p>Manage movie library</p>
                </div>
            </a>
            <a href="TicketDetails.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-ticket-alt"></i></div>
                <div class="quick-link-text">
                    <h4>Tickets</h4>
                    <p>View &amp; manage bookings</p>
                </div>
            </a>
            <a href="UserTicket.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-receipt"></i></div>
                <div class="quick-link-text">
                    <h4>User Ticket Report</h4>
                    <p>Customer ticket history (6 months)</p>
                </div>
            </a>
            <a href="TheaterCityHallMovie.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-theater-masks"></i></div>
                <div class="quick-link-text">
                    <h4>Theater Movies</h4>
                    <p>Movies &amp; showtimes per theater</p>
                </div>
            </a>
            <a href="MovieOccupancyPerformer.aspx" class="quick-link-card">
                <div class="quick-link-icon"><i class="fas fa-chart-bar"></i></div>
                <div class="quick-link-text">
                    <h4>Occupancy Report</h4>
                    <p>Top 3 theater performers</p>
                </div>
            </a>
        </div>
    </div>
</asp:Content>
