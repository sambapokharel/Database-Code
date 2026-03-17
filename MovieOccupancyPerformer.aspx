<%@ Page Title="Occupancy Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieOccupancyPerformer.aspx.cs" Inherits="CinemaBookingSystem.MovieOccupancyPerformer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-chart-bar"></i> Occupancy Performance Report
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Top 3 Theater Occupancy Performers</h2>
        <p>View the top 3 theater/city halls with highest seat occupancy for a selected movie (PAID tickets only)</p>
    </div>

    <!-- Filter -->
    <div class="filter-section">
        <label><i class="fas fa-film"></i> Select Movie:</label>
        <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMovie_SelectedIndexChanged" />
    </div>

    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <!-- Movie Info -->
        <div class="card">
            <div class="card-title"><i class="fas fa-info-circle"></i> Movie Information</div>
            <div class="user-info-panel">
                <div class="info-item">
                    <span class="info-label">Movie Title</span>
                    <span class="info-value"><asp:Label ID="lblMovieTitle" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Genre</span>
                    <span class="info-value"><asp:Label ID="lblGenre" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Language</span>
                    <span class="info-value"><asp:Label ID="lblLanguage" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Duration</span>
                    <span class="info-value"><asp:Label ID="lblDuration" runat="server" /></span>
                </div>
            </div>
        </div>

        <!-- Top 3 Performers -->
        <div class="card">
            <div class="card-title"><i class="fas fa-trophy"></i> Top 3 Theater/City Hall Performers by Seat Occupancy</div>
            <div class="grid-container">
                <asp:GridView ID="gvOccupancy" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                    EmptyDataText="No occupancy data found for this movie."
                    OnRowDataBound="gvOccupancy_RowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="Rank">
                            <ItemTemplate>
                                <span class='<%# "rank-badge rank-" + (Container.DataItemIndex + 1) %>'>
                                    <%# Container.DataItemIndex + 1 %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater" />
                        <asp:BoundField DataField="CITY_NAME" HeaderText="City" />
                        <asp:BoundField DataField="HALL_NAME" HeaderText="Hall" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" />
                        <asp:BoundField DataField="PAID_TICKETS" HeaderText="Paid Tickets" />
                        <asp:TemplateField HeaderText="Occupancy %">
                            <ItemTemplate>
                                <div class="occupancy-bar-container">
                                    <div class="occupancy-bar" style='width: <%# Math.Min(Convert.ToDouble(Eval("OCCUPANCY_PERCENT")), 100) %>%'>
                                        <%# string.Format("{0:F1}%", Eval("OCCUPANCY_PERCENT")) %>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
