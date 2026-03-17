<%@ Page Title="Ticket Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.cs" Inherits="CinemaBookingSystem.TicketDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-ticket-alt"></i> Ticket Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Ticket Management</h2>
        <p>View, add, edit and delete ticket/booking records</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg-success" Visible="false" />

    <!-- Insert New Ticket -->
    <div class="card">
        <div class="card-title"><i class="fas fa-plus-circle"></i> Book New Ticket</div>
        <div class="insert-form">
            <div class="form-group">
                <label>Customer</label>
                <asp:DropDownList ID="ddlCustomerInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Show</label>
                <asp:DropDownList ID="ddlShowInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Seat Number</label>
                <asp:TextBox ID="txtSeatNumber" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 15" />
            </div>
            <div class="form-group">
                <label>Seat Row</label>
                <asp:TextBox ID="txtSeatRow" runat="server" CssClass="form-control" placeholder="e.g. A" MaxLength="5" />
            </div>
            <div class="form-group">
                <label>Booking Date</label>
                <asp:TextBox ID="txtBookingDate" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="form-group">
                <label>Payment Status</label>
                <asp:DropDownList ID="ddlStatusInsert" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Booked" Value="BOOKED" />
                    <asp:ListItem Text="Paid" Value="PAID" />
                    <asp:ListItem Text="Cancelled" Value="CANCELLED" />
                </asp:DropDownList>
            </div>
            <div class="btn-group">
                <asp:Button ID="btnInsert" runat="server" Text="Book Ticket" CssClass="btn btn-success" OnClick="btnInsert_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Ticket List -->
    <div class="card">
        <div class="card-title"><i class="fas fa-list"></i> Ticket List</div>
        <div class="grid-container">
            <asp:GridView ID="gvTickets" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                DataKeyNames="TICKET_ID" OnRowEditing="gvTickets_RowEditing" OnRowUpdating="gvTickets_RowUpdating"
                OnRowCancelingEdit="gvTickets_RowCancelingEdit" OnRowDeleting="gvTickets_RowDeleting"
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvTickets_PageIndexChanging"
                EmptyDataText="No tickets found.">
                <Columns>
                    <asp:BoundField DataField="TICKET_ID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Customer">
                        <ItemTemplate>
                            <asp:Label ID="lblCustomer" runat="server" Text='<%# Eval("CUSTOMER_NAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlCustomerEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Show">
                        <ItemTemplate>
                            <asp:Label ID="lblShow" runat="server" Text='<%# Eval("MOVIE_TITLE") + " - " + Convert.ToDateTime(Eval("SHOW_DATE")).ToString("dd-MMM-yyyy") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlShowEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="SEAT_NUMBER" HeaderText="Seat #" />
                    <asp:BoundField DataField="SEAT_ROW" HeaderText="Row" />
                    <asp:BoundField DataField="BOOKING_DATE" HeaderText="Booking Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge badge-" + Eval("PAYMENT_STATUS").ToString().ToLower() %>'>
                                <%# Eval("PAYMENT_STATUS") %>
                            </span>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlStatusEdit" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Booked" Value="BOOKED" />
                                <asp:ListItem Text="Paid" Value="PAID" />
                                <asp:ListItem Text="Cancelled" Value="CANCELLED" />
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-warning btn-sm" />
                            <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-danger btn-sm"
                                OnClientClick="return confirm('Delete this ticket?');" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Save" CssClass="btn btn-success btn-sm" />
                            <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary btn-sm" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <PagerStyle CssClass="pager" />
            </asp:GridView>
        </div>
    </div>
</asp:Content>
