<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="MovieBookingSystem.UserDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Details</title>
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

        <div class="container mt-4">
            <h2 class="mb-4 text-secondary">User Management</h2>
            
            <div class="table-responsive bg-white p-3 rounded shadow-sm mb-5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" 
                              CssClass="table table-striped table-hover table-bordered align-middle">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary m-1" />
                        <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" ReadOnly="True" />
                        <asp:BoundField DataField="USER_NAME" HeaderText="NAME" />
                        <asp:BoundField DataField="USER_ADDRESS" HeaderText="ADDRESS" />
                        <asp:BoundField DataField="USER_EMAIL" HeaderText="EMAIL" />
                        <asp:BoundField DataField="PHONE_NUMBER" HeaderText="PHONE" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="card shadow-sm" style="max-width: 500px;">
                <div class="card-header bg-dark text-white">Add New User</div>
                <div class="card-body">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" Width="100%">
                        <InsertItemTemplate>
                            <div class="mb-3">
                                <label class="form-label fw-bold">User ID</label>
                                <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" />
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Name</label>
                                <asp:TextBox ID="USER_NAMETextBox" runat="server" Text='<%# Bind("USER_NAME") %>' CssClass="form-control" />
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Address</label>
                                <asp:TextBox ID="USER_ADDRESSTextBox" runat="server" Text='<%# Bind("USER_ADDRESS") %>' CssClass="form-control" />
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Email</label>
                                <asp:TextBox ID="USER_EMAILTextBox" runat="server" Text='<%# Bind("USER_EMAIL") %>' CssClass="form-control" />
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Phone Number</label>
                                <asp:TextBox ID="PHONE_NUMBERTextBox" runat="server" Text='<%# Bind("PHONE_NUMBER") %>' CssClass="form-control" />
                            </div>
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Save User" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </InsertItemTemplate>
                        <ItemTemplate>
                            <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="+ Add New User" CssClass="btn btn-primary" />
                        </ItemTemplate>
                    </asp:FormView>
                </div>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
                SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USER_NAME&quot;, &quot;USER_ADDRESS&quot;, &quot;USER_EMAIL&quot;, &quot;PHONE_NUMBER&quot; FROM &quot;USERS&quot;" 
                DeleteCommand="DELETE FROM &quot;USERS&quot; WHERE &quot;USER_ID&quot; = :USER_ID" 
                InsertCommand="INSERT INTO &quot;USERS&quot; (&quot;USER_ID&quot;, &quot;USER_NAME&quot;, &quot;USER_ADDRESS&quot;, &quot;USER_EMAIL&quot;, &quot;PHONE_NUMBER&quot;) VALUES (:USER_ID, :USER_NAME, :USER_ADDRESS, :USER_EMAIL, :PHONE_NUMBER)" 
                UpdateCommand="UPDATE &quot;USERS&quot; SET &quot;USER_NAME&quot; = :USER_NAME, &quot;USER_ADDRESS&quot; = :USER_ADDRESS, &quot;USER_EMAIL&quot; = :USER_EMAIL, &quot;PHONE_NUMBER&quot; = :PHONE_NUMBER WHERE &quot;USER_ID&quot; = :USER_ID">
                <DeleteParameters><asp:Parameter Name="USER_ID" Type="Decimal" /></DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="USER_ID" Type="Decimal" />
                    <asp:Parameter Name="USER_NAME" Type="String" />
                    <asp:Parameter Name="USER_ADDRESS" Type="String" />
                    <asp:Parameter Name="USER_EMAIL" Type="String" />
                    <asp:Parameter Name="PHONE_NUMBER" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="USER_NAME" Type="String" />
                    <asp:Parameter Name="USER_ADDRESS" Type="String" />
                    <asp:Parameter Name="USER_EMAIL" Type="String" />
                    <asp:Parameter Name="PHONE_NUMBER" Type="String" />
                    <asp:Parameter Name="USER_ID" Type="Decimal" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>