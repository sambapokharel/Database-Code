<%@ Page Title="Theater/Hall Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallDetails.aspx.cs" Inherits="CinemaBookingSystem.TheaterCityHallDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-building"></i> Theater / City Hall Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Theater &amp; Hall Management</h2>
        <p>Manage theater halls with their associated theaters and locations</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg-success" Visible="false" />

    <!-- Insert New Hall -->
    <div class="card">
        <div class="card-title"><i class="fas fa-plus-circle"></i> Add New Hall</div>
        <div class="insert-form">
            <div class="form-group">
                <label>Theater</label>
                <asp:DropDownList ID="ddlTheatreInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Location</label>
                <asp:DropDownList ID="ddlLocationInsert" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group">
                <label>Hall Name</label>
                <asp:TextBox ID="txtHallName" runat="server" CssClass="form-control" placeholder="e.g. IMAX Hall" />
            </div>
            <div class="form-group">
                <label>Hall Number</label>
                <asp:TextBox ID="txtHallNumber" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 1" />
            </div>
            <div class="form-group">
                <label>Hall Capacity</label>
                <asp:TextBox ID="txtHallCapacity" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 200" />
            </div>
            <div class="btn-group">
                <asp:Button ID="btnInsert" runat="server" Text="Add Hall" CssClass="btn btn-success" OnClick="btnInsert_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Hall List -->
    <div class="card">
        <div class="card-title"><i class="fas fa-list"></i> Halls List</div>
        <div class="grid-container">
            <asp:GridView ID="gvHalls" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                DataKeyNames="HALL_ID" OnRowEditing="gvHalls_RowEditing" OnRowUpdating="gvHalls_RowUpdating"
                OnRowCancelingEdit="gvHalls_RowCancelingEdit" OnRowDeleting="gvHalls_RowDeleting"
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvHalls_PageIndexChanging"
                EmptyDataText="No halls found.">
                <Columns>
                    <asp:BoundField DataField="HALL_ID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Theater">
                        <ItemTemplate>
                            <asp:Label ID="lblTheatre" runat="server" Text='<%# Eval("THEATRE_NAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlTheatreEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Location">
                        <ItemTemplate>
                            <asp:Label ID="lblLocation" runat="server" Text='<%# Eval("CITY_NAME") + ", " + Eval("STATE_NAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlLocationEdit" runat="server" CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="HALL_NAME" HeaderText="Hall Name" />
                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="Hall No." />
                    <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-warning btn-sm" />
                            <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-danger btn-sm"
                                OnClientClick="return confirm('Are you sure you want to delete this hall?');" />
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
