<%@ Page Title="Showtimes Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowtimesDetails.aspx.cs" Inherits="CinemaBookingSystem.ShowtimesDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-clock"></i> Showtimes Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Showtimes Management</h2>
        <p>Manage show schedules — link movies to halls and time slots</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg-success" Visible="false" />

    <!-- Insert New Show -->
    <div class="card">
        <div class="card-title"><i class="fas fa-plus-circle"></i> Add New Showtime</div>
        <div class="insert-form">
            <div class="form-group">
                <label>Movie</label>
                <asp:DropDownList ID="ddlMovieInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Hall</label>
                <asp:DropDownList ID="ddlHallInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Time Slot</label>
                <asp:DropDownList ID="ddlTimeSlotInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Show Date</label>
                <asp:TextBox ID="txtShowDate" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="form-group">
                <label>Ticket Price (£)</label>
                <asp:TextBox ID="txtTicketPrice" runat="server" CssClass="form-control" placeholder="e.g. 12.50" />
            </div>
            <div class="form-group">
                <label>Holiday?</label>
                <asp:DropDownList ID="ddlHolidayInsert" runat="server" CssClass="form-control">
                    <asp:ListItem Text="No" Value="N" />
                    <asp:ListItem Text="Yes" Value="Y" />
                </asp:DropDownList>
            </div>
            <div class="btn-group">
                <asp:Button ID="btnInsert" runat="server" Text="Add Showtime" CssClass="btn btn-success" OnClick="btnInsert_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Show List -->
    <div class="card">
        <div class="card-title"><i class="fas fa-list"></i> Showtimes List</div>
        <div class="grid-container">
            <asp:GridView ID="gvShows" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                DataKeyNames="SHOW_ID" OnRowEditing="gvShows_RowEditing" OnRowUpdating="gvShows_RowUpdating"
                OnRowCancelingEdit="gvShows_RowCancelingEdit" OnRowDeleting="gvShows_RowDeleting"
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvShows_PageIndexChanging"
                EmptyDataText="No showtimes found.">
                <Columns>
                    <asp:BoundField DataField="SHOW_ID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Movie">
                        <ItemTemplate>
                            <asp:Label ID="lblMovie" runat="server" Text='<%# Eval("MOVIE_TITLE") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlMovieEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hall">
                        <ItemTemplate>
                            <asp:Label ID="lblHall" runat="server" Text='<%# Eval("HALL_NAME") + " (" + Eval("THEATRE_NAME") + ")" %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlHallEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Time Slot">
                        <ItemTemplate>
                            <asp:Label ID="lblTimeSlot" runat="server" Text='<%# Eval("TIME_LABEL") + " (" + Eval("START_TIME") + " - " + Eval("END_TIME") + ")" %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlTimeSlotEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price (£)" DataFormatString="{0:F2}" />
                    <asp:BoundField DataField="HOLIDAY_FLAG" HeaderText="Holiday" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-warning btn-sm" />
                            <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-danger btn-sm"
                                OnClientClick="return confirm('Delete this showtime?');" />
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
