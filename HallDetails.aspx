<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HallDetails.aspx.cs" Inherits="MovieBookingSystem.HallDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hall Details</title>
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
            <h2 class="mb-4 text-secondary">Hall Management</h2>
            <div class="table-responsive bg-white p-3 rounded shadow-sm mb-5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="HALL_ID" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary m-1" />
                        <asp:BoundField DataField="HALL_ID" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="CAPACITY" />
                        <asp:BoundField DataField="HALL_NUMBER" HeaderText="NUMBER" />
                        <asp:BoundField DataField="HALL_TYPE" HeaderText="TYPE" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="card shadow-sm" style="max-width: 500px;">
                <div class="card-header bg-dark text-white">Add New Hall</div>
                <div class="card-body">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="HALL_ID" DataSourceID="SqlDataSource1" Width="100%">
                        <InsertItemTemplate>
                            <div class="mb-3"><label class="form-label fw-bold">ID</label><asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Capacity</label><asp:TextBox ID="HALL_CAPACITYTextBox" runat="server" Text='<%# Bind("HALL_CAPACITY") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Hall Number</label><asp:TextBox ID="HALL_NUMBERTextBox" runat="server" Text='<%# Bind("HALL_NUMBER") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Hall Type</label><asp:TextBox ID="HALL_TYPETextBox" runat="server" Text='<%# Bind("HALL_TYPE") %>' CssClass="form-control" /></div>
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Save Hall" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </InsertItemTemplate>
                        <ItemTemplate><asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="+ Add New Hall" CssClass="btn btn-primary" /></ItemTemplate>
                    </asp:FormView>
                </div>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;HALL_ID&quot;, &quot;HALL_CAPACITY&quot;, &quot;HALL_NUMBER&quot;, &quot;HALL_TYPE&quot; FROM &quot;HALL&quot;" DeleteCommand="DELETE FROM &quot;HALL&quot; WHERE &quot;HALL_ID&quot; = :HALL_ID" InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALL_ID&quot;, &quot;HALL_CAPACITY&quot;, &quot;HALL_NUMBER&quot;, &quot;HALL_TYPE&quot;) VALUES (:HALL_ID, :HALL_CAPACITY, :HALL_NUMBER, :HALL_TYPE)" UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALL_CAPACITY&quot; = :HALL_CAPACITY, &quot;HALL_NUMBER&quot; = :HALL_NUMBER, &quot;HALL_TYPE&quot; = :HALL_TYPE WHERE &quot;HALL_ID&quot; = :HALL_ID">
                <DeleteParameters><asp:Parameter Name="HALL_ID" Type="String" /></DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="HALL_ID" Type="String" />
                    <asp:Parameter Name="HALL_CAPACITY" Type="Int32" />
                    <asp:Parameter Name="HALL_NUMBER" Type="Int32" />
                    <asp:Parameter Name="HALL_TYPE" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="HALL_CAPACITY" Type="Int32" />
                    <asp:Parameter Name="HALL_NUMBER" Type="Int32" />
                    <asp:Parameter Name="HALL_TYPE" Type="String" />
                    <asp:Parameter Name="HALL_ID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>