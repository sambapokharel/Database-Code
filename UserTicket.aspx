<%@ Page Title="User Tickets" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="CinemaBookingSystem.UserTicket" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-receipt"></i> User Tickets Report
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>User Ticket History</h2>
        <p>View customer details and tickets purchased in the last 6 months</p>
    </div>

    <!-- Filter -->
    <div class="filter-section">
        <label><i class="fas fa-user"></i> Select Customer:</label>
        <asp:DropDownList ID="ddlCustomer" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlCustomer_SelectedIndexChanged" />
    </div>

    <!-- User Info Panel -->
    <asp:Panel ID="pnlUserInfo" runat="server" Visible="false">
        <div class="card">
            <div class="card-title"><i class="fas fa-id-card"></i> Customer Information</div>
            <div class="user-info-panel">
                <div class="info-item">
                    <span class="info-label">Customer ID</span>
                    <span class="info-value"><asp:Label ID="lblCustId" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Full Name</span>
                    <span class="info-value"><asp:Label ID="lblCustName" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Email</span>
                    <span class="info-value"><asp:Label ID="lblCustEmail" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Phone</span>
                    <span class="info-value"><asp:Label ID="lblCustPhone" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Address</span>
                    <span class="info-value"><asp:Label ID="lblCustAddress" runat="server" /></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Member Since</span>
                    <span class="info-value"><asp:Label ID="lblCustJoinDate" runat="server" /></span>
                </div>
            </div>
        </div>

        <!-- Ticket History -->
        <div class="card">
            <div class="card-title"><i class="fas fa-ticket-alt"></i> Tickets Purchased (Last 6 Months)</div>
            <div class="grid-container">
                <asp:GridView ID="gvTickets" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                    AllowPaging="true" PageSize="10" OnPageIndexChanging="gvTickets_PageIndexChanging"
                    EmptyDataText="No tickets found for this customer in the last 6 months.">
                    <Columns>
                        <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" />
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie" />
                        <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater" />
                        <asp:BoundField DataField="HALL_NAME" HeaderText="Hall" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:BoundField DataField="TIME_LABEL" HeaderText="Time Slot" />
                        <asp:BoundField DataField="SEAT_ROW" HeaderText="Row" />
                        <asp:BoundField DataField="SEAT_NUMBER" HeaderText="Seat" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price (£)" DataFormatString="{0:F2}" />
                        <asp:BoundField DataField="BOOKING_DATE" HeaderText="Booked On" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='<%# "badge badge-" + Eval("PAYMENT_STATUS").ToString().ToLower() %>'>
                                    <%# Eval("PAYMENT_STATUS") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pager" />
                </asp:GridView>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
