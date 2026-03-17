<%@ Page Title="User Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="CinemaBookingSystem.UserDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-users"></i> User Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Customer Management</h2>
        <p>View, add, edit and delete customer information</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg-success" Visible="false" />

    <!-- Insert New Customer -->
    <div class="card">
        <div class="card-title"><i class="fas fa-user-plus"></i> Add New Customer</div>
        <div class="insert-form">
            <div class="form-group">
                <label>Customer Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter full name" />
            </div>
            <div class="form-group">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email" />
            </div>
            <div class="form-group">
                <label>Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone" />
            </div>
            <div class="form-group">
                <label>Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Enter address" />
            </div>
            <div class="form-group">
                <label>Join Date</label>
                <asp:TextBox ID="txtJoinDate" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="btn-group">
                <asp:Button ID="btnInsert" runat="server" Text="Add Customer" CssClass="btn btn-success" OnClick="btnInsert_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Customer List -->
    <div class="card">
        <div class="card-title"><i class="fas fa-list"></i> Customer List</div>
        <div class="grid-container">
            <asp:GridView ID="gvCustomers" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                DataKeyNames="CUSTOMER_ID" OnRowEditing="gvCustomers_RowEditing" OnRowUpdating="gvCustomers_RowUpdating"
                OnRowCancelingEdit="gvCustomers_RowCancelingEdit" OnRowDeleting="gvCustomers_RowDeleting"
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvCustomers_PageIndexChanging"
                EmptyDataText="No customers found.">
                <Columns>
                    <asp:BoundField DataField="CUSTOMER_ID" HeaderText="ID" ReadOnly="true" />
                    <asp:BoundField DataField="CUSTOMER_NAME" HeaderText="Name" />
                    <asp:BoundField DataField="CUSTOMER_EMAIL" HeaderText="Email" />
                    <asp:BoundField DataField="CUSTOMER_PHONE" HeaderText="Phone" />
                    <asp:BoundField DataField="CUSTOMER_ADDRESS" HeaderText="Address" />
                    <asp:BoundField DataField="CUSTOMER_JOIN_DATE" HeaderText="Join Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-warning btn-sm" />
                            <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-danger btn-sm"
                                OnClientClick="return confirm('Are you sure you want to delete this customer?');" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Save" CssClass="btn btn-success btn-sm" />
                            <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary btn-sm" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <HeaderStyle CssClass="grid-header" />
                <PagerStyle CssClass="pager" />
            </asp:GridView>
        </div>
    </div>
</asp:Content>
