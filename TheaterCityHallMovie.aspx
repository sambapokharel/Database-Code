<%@ Page Title="Theater Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="CinemaBookingSystem.TheaterCityHallMovie" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-theater-masks"></i> Theater Movies &amp; Showtimes
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Theater Movies &amp; Showtimes</h2>
        <p>View movies and showtimes for a selected theater/city hall</p>
    </div>

    <!-- Filter -->
    <div class="filter-section">
        <label><i class="fas fa-building"></i> Select Theater:</label>
        <asp:DropDownList ID="ddlTheatre" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTheatre_SelectedIndexChanged" />
    </div>

    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <!-- Theater Info -->
        <div class="card">
            <div class="card-title"><i class="fas fa-info-circle"></i> Theater Information</div>
            <div class="user-info-panel">
                <div class="info-item">
                    <span class="info-label">Theater Name</span>
                    <span class="info-value"><asp:Label ID="lblTheatreName" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Phone</span>
                    <span class="info-value"><asp:Label ID="lblTheatrePhone" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Total Halls</span>
                    <span class="info-value"><asp:Label ID="lblTotalHalls" runat="server" /></span>
                </div>
            </div>
        </div>

        <!-- Movies & Showtimes Grid -->
        <div class="card">
            <div class="card-title"><i class="fas fa-film"></i> Movies &amp; Showtimes Schedule</div>
            <div class="grid-container">
                <asp:GridView ID="gvMovieShowtimes" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                    AllowPaging="true" PageSize="15" OnPageIndexChanging="gvMovieShowtimes_PageIndexChanging"
                    EmptyDataText="No movies or showtimes scheduled for this theater.">
                    <Columns>
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie" />
                        <asp:BoundField DataField="GENRE_NAME" HeaderText="Genre" />
                        <asp:BoundField DataField="LANGUAGE_NAME" HeaderText="Language" />
                        <asp:BoundField DataField="MOVIE_DURATION" HeaderText="Duration (min)" />
                        <asp:BoundField DataField="HALL_NAME" HeaderText="Hall" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:BoundField DataField="TIME_LABEL" HeaderText="Time Slot" />
                        <asp:BoundField DataField="START_TIME" HeaderText="Start" />
                        <asp:BoundField DataField="END_TIME" HeaderText="End" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price (£)" DataFormatString="{0:F2}" />
                        <asp:BoundField DataField="HOLIDAY_FLAG" HeaderText="Holiday" />
                    </Columns>
                    <PagerStyle CssClass="pager" />
                </asp:GridView>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
