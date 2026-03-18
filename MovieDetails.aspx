<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="MovieBookingSystem.MovieDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
    <form id="form1" runat="server">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container-fluid">
        <a class="navbar-brand" href="Dashboard.aspx">MovieAdmin</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="UserDetails.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="MovieDetails.aspx">Movies</a></li>
                <li class="nav-item"><a class="nav-link" href="TheaterDetails.aspx">Theaters</a></li>
                <li class="nav-item"><a class="nav-link" href="HallDetails.aspx">Halls</a></li>
                <li class="nav-item"><a class="nav-link" href="ShowDetails.aspx">Showtimes</a></li>
                <li class="nav-item"><a class="nav-link" href="BookingDetails.aspx">Bookings</a></li>
            </ul>
            <span class="navbar-text">
                <a href="TheaterMovieShow.aspx" class="text-info text-decoration-none me-3">Theater Showing</a>
                <a href="MovieOccupancy.aspx" class="text-info text-decoration-none me-3">Occupancy</a>
                <a href="UserTickets.aspx" class="text-info text-decoration-none">Tickets</a>
            </span>
        </div>
    </div>
</nav>

        <div class="container">
            <h2 class="mb-4 text-secondary">Movie Management</h2>
            
            <div class="table-responsive bg-white p-3 rounded shadow-sm mb-5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary m-1" />
                        <asp:BoundField DataField="MOVIE_ID" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="TITLE" />
                        <asp:BoundField DataField="MOVIE_DESCRIPTION" HeaderText="DESCRIPTION" />
                        <asp:BoundField DataField="MOVIE_STATUS" HeaderText="STATUS" />
                        <asp:BoundField DataField="MOVIE_DURATION" HeaderText="DURATION" />
                        <asp:BoundField DataField="MOVIE_LANGUAGE" HeaderText="LANGUAGE" />
                        <asp:BoundField DataField="MOVIE_GENRE" HeaderText="GENRE" />
                        <asp:BoundField DataField="RELEASE_DATE" HeaderText="RELEASE" DataFormatString="{0:d}" />
                        <asp:BoundField DataField="MOVIE_RATING" HeaderText="RATING" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="card shadow-sm" style="max-width: 600px;">
                <div class="card-header bg-dark text-white">Add New Movie</div>
                <div class="card-body">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" Width="100%">
                        <InsertItemTemplate>
                            <div class="mb-3"><label class="form-label fw-bold">ID</label><asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Title</label><asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Description</label><asp:TextBox ID="MOVIE_DESCRIPTIONTextBox" runat="server" Text='<%# Bind("MOVIE_DESCRIPTION") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Status</label><asp:TextBox ID="MOVIE_STATUSTextBox" runat="server" Text='<%# Bind("MOVIE_STATUS") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Duration (mins)</label><asp:TextBox ID="MOVIE_DURATIONTextBox" runat="server" Text='<%# Bind("MOVIE_DURATION") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Language</label><asp:TextBox ID="MOVIE_LANGUAGETextBox" runat="server" Text='<%# Bind("MOVIE_LANGUAGE") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Genre</label><asp:TextBox ID="MOVIE_GENRETextBox" runat="server" Text='<%# Bind("MOVIE_GENRE") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Release Date</label><asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' CssClass="form-control" type="date" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Rating</label><asp:TextBox ID="MOVIE_RATINGTextBox" runat="server" Text='<%# Bind("MOVIE_RATING") %>' CssClass="form-control" /></div>
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Save Movie" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </InsertItemTemplate>
                        <ItemTemplate>
                            <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="+ Add New Movie" CssClass="btn btn-primary" />
                        </ItemTemplate>
                    </asp:FormView>
                </div>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot;, &quot;MOVIE_DESCRIPTION&quot;, &quot;MOVIE_STATUS&quot;, &quot;MOVIE_DURATION&quot;, &quot;MOVIE_LANGUAGE&quot;, &quot;MOVIE_GENRE&quot;, &quot;RELEASE_DATE&quot;, &quot;MOVIE_RATING&quot; FROM &quot;MOVIE&quot;" DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID" InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot;, &quot;MOVIE_DESCRIPTION&quot;, &quot;MOVIE_STATUS&quot;, &quot;MOVIE_DURATION&quot;, &quot;MOVIE_LANGUAGE&quot;, &quot;MOVIE_GENRE&quot;, &quot;RELEASE_DATE&quot;, &quot;MOVIE_RATING&quot;) VALUES (:MOVIE_ID, :MOVIE_TITLE, :MOVIE_DESCRIPTION, :MOVIE_STATUS, :MOVIE_DURATION, :MOVIE_LANGUAGE, :MOVIE_GENRE, :RELEASE_DATE, :MOVIE_RATING)" UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIE_TITLE&quot; = :MOVIE_TITLE, &quot;MOVIE_DESCRIPTION&quot; = :MOVIE_DESCRIPTION, &quot;MOVIE_STATUS&quot; = :MOVIE_STATUS, &quot;MOVIE_DURATION&quot; = :MOVIE_DURATION, &quot;MOVIE_LANGUAGE&quot; = :MOVIE_LANGUAGE, &quot;MOVIE_GENRE&quot; = :MOVIE_GENRE, &quot;RELEASE_DATE&quot; = :RELEASE_DATE, &quot;MOVIE_RATING&quot; = :MOVIE_RATING WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
                <DeleteParameters><asp:Parameter Name="MOVIE_ID" Type="String" /></DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MOVIE_ID" Type="String" />
                    <asp:Parameter Name="MOVIE_TITLE" Type="String" />
                    <asp:Parameter Name="MOVIE_DESCRIPTION" Type="String" />
                    <asp:Parameter Name="MOVIE_STATUS" Type="String" />
                    <asp:Parameter Name="MOVIE_DURATION" Type="Int32" />
                    <asp:Parameter Name="MOVIE_LANGUAGE" Type="String" />
                    <asp:Parameter Name="MOVIE_GENRE" Type="String" />
                    <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
                    <asp:Parameter Name="MOVIE_RATING" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="MOVIE_TITLE" Type="String" />
                    <asp:Parameter Name="MOVIE_DESCRIPTION" Type="String" />
                    <asp:Parameter Name="MOVIE_STATUS" Type="String" />
                    <asp:Parameter Name="MOVIE_DURATION" Type="Int32" />
                    <asp:Parameter Name="MOVIE_LANGUAGE" Type="String" />
                    <asp:Parameter Name="MOVIE_GENRE" Type="String" />
                    <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
                    <asp:Parameter Name="MOVIE_RATING" Type="String" />
                    <asp:Parameter Name="MOVIE_ID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>