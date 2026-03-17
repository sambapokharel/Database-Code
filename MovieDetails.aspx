<%@ Page Title="Movie Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="CinemaBookingSystem.MovieDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    <i class="fas fa-video"></i> Movie Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Movie Management</h2>
        <p>View, add, edit and delete movie information</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg-success" Visible="false" />

    <!-- Insert New Movie -->
    <div class="card">
        <div class="card-title"><i class="fas fa-plus-circle"></i> Add New Movie</div>
        <div class="insert-form">
            <div class="form-group">
                <label>Movie Title</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Enter movie title" />
            </div>
            <div class="form-group">
                <label>Duration (minutes)</label>
                <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 120" />
            </div>
            <div class="form-group">
                <label>Language</label>
                <asp:TextBox ID="txtLanguage" runat="server" CssClass="form-control" placeholder="e.g. English" />
            </div>
            <div class="form-group">
                <label>Genre</label>
                <asp:TextBox ID="txtGenre" runat="server" CssClass="form-control" placeholder="e.g. Action" />
            </div>
            <div class="form-group">
                <label>Release Date</label>
                <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="btn-group">
                <asp:Button ID="btnInsert" runat="server" Text="Add Movie" CssClass="btn btn-success" OnClick="btnInsert_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Movie List -->
    <div class="card">
        <div class="card-title"><i class="fas fa-list"></i> Movie List</div>
        <div class="grid-container">
            <asp:GridView ID="gvMovies" runat="server" AutoGenerateColumns="false" CssClass="data-grid"
                DataKeyNames="MOVIE_ID" OnRowEditing="gvMovies_RowEditing" OnRowUpdating="gvMovies_RowUpdating"
                OnRowCancelingEdit="gvMovies_RowCancelingEdit" OnRowDeleting="gvMovies_RowDeleting"
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvMovies_PageIndexChanging"
                EmptyDataText="No movies found.">
                <Columns>
                    <asp:BoundField DataField="MOVIE_ID" HeaderText="ID" ReadOnly="true" />
                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Title" />
                    <asp:BoundField DataField="MOVIE_DURATION" HeaderText="Duration (min)" />
                    <asp:BoundField DataField="LANGUAGE_NAME" HeaderText="Language" />
                    <asp:BoundField DataField="GENRE_NAME" HeaderText="Genre" />
                    <asp:BoundField DataField="RELEASE_DATE" HeaderText="Release Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-warning btn-sm" />
                            <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-danger btn-sm"
                                OnClientClick="return confirm('Are you sure you want to delete this movie?');" />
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
