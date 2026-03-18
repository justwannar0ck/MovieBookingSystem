<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterDetails.aspx.cs" Inherits="MovieBookingSystem.TheaterDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theater Details</title>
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
            <h2 class="mb-4 text-secondary">Theater Management</h2>
            
            <div class="table-responsive bg-white p-3 rounded shadow-sm mb-5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="THEATER_ID" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary m-1" />
                        <asp:BoundField DataField="THEATER_ID" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="THEATER_NAME" HeaderText="NAME" />
                        <asp:BoundField DataField="THEATER_ADDRESS" HeaderText="ADDRESS" />
                        <asp:BoundField DataField="THEATER_CONTACT" HeaderText="CONTACT" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="card shadow-sm" style="max-width: 500px;">
                <div class="card-header bg-dark text-white">Add New Theater</div>
                <div class="card-body">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATER_ID" DataSourceID="SqlDataSource1" Width="100%">
                        <InsertItemTemplate>
                            <div class="mb-3"><label class="form-label fw-bold">ID</label><asp:TextBox ID="THEATER_IDTextBox" runat="server" Text='<%# Bind("THEATER_ID") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Name</label><asp:TextBox ID="THEATER_NAMETextBox" runat="server" Text='<%# Bind("THEATER_NAME") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Address</label><asp:TextBox ID="THEATER_ADDRESSTextBox" runat="server" Text='<%# Bind("THEATER_ADDRESS") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Contact</label><asp:TextBox ID="THEATER_CONTACTTextBox" runat="server" Text='<%# Bind("THEATER_CONTACT") %>' CssClass="form-control" /></div>
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Save Theater" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </InsertItemTemplate>
                        <ItemTemplate><asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="+ Add New Theater" CssClass="btn btn-primary" /></ItemTemplate>
                    </asp:FormView>
                </div>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;THEATER_ID&quot;, &quot;THEATER_NAME&quot;, &quot;THEATER_ADDRESS&quot;, &quot;THEATER_CONTACT&quot; FROM &quot;THEATER&quot;" DeleteCommand="DELETE FROM &quot;THEATER&quot; WHERE &quot;THEATER_ID&quot; = :THEATER_ID" InsertCommand="INSERT INTO &quot;THEATER&quot; (&quot;THEATER_ID&quot;, &quot;THEATER_NAME&quot;, &quot;THEATER_ADDRESS&quot;, &quot;THEATER_CONTACT&quot;) VALUES (:THEATER_ID, :THEATER_NAME, :THEATER_ADDRESS, :THEATER_CONTACT)" UpdateCommand="UPDATE &quot;THEATER&quot; SET &quot;THEATER_NAME&quot; = :THEATER_NAME, &quot;THEATER_ADDRESS&quot; = :THEATER_ADDRESS, &quot;THEATER_CONTACT&quot; = :THEATER_CONTACT WHERE &quot;THEATER_ID&quot; = :THEATER_ID">
                <DeleteParameters><asp:Parameter Name="THEATER_ID" Type="String" /></DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="THEATER_ID" Type="String" />
                    <asp:Parameter Name="THEATER_NAME" Type="String" />
                    <asp:Parameter Name="THEATER_ADDRESS" Type="String" />
                    <asp:Parameter Name="THEATER_CONTACT" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="THEATER_NAME" Type="String" />
                    <asp:Parameter Name="THEATER_ADDRESS" Type="String" />
                    <asp:Parameter Name="THEATER_CONTACT" Type="String" />
                    <asp:Parameter Name="THEATER_ID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>