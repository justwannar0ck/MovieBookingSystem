<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookingDetails.aspx.cs" Inherits="MovieBookingSystem.BookingDetails" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Booking Details</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" /></head>
<body class="bg-light">
    <form id="form1" runat="server">
        
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container-fluid">
        <a class="navbar-brand" href="Dashboard.aspx">🎥 MovieAdmin</a>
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
            <h2 class="mb-4 text-secondary">Booking Management</h2>
            <div class="table-responsive bg-white p-3 rounded shadow-sm mb-5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="BOOKING_ID" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary m-1" />
                        <asp:BoundField DataField="BOOKING_ID" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="BOOKING_TIME" HeaderText="TIME" />
                        <asp:BoundField DataField="BOOKING_STATUS" HeaderText="STATUS" />
                        <asp:BoundField DataField="SEAT_NO" HeaderText="SEAT" />
                        <asp:BoundField DataField="SEAT_TYPE" HeaderText="TYPE" />
                        <asp:BoundField DataField="SEAT_STATUS" HeaderText="SEAT STATUS" />
                        <asp:BoundField DataField="ROW_NUMBER" HeaderText="ROW" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="card shadow-sm" style="max-width: 600px;">
                <div class="card-header bg-dark text-white">Add New Booking</div>
                <div class="card-body">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="BOOKING_ID" DataSourceID="SqlDataSource1" Width="100%">
                        <InsertItemTemplate>
                            <div class="mb-3"><label class="form-label fw-bold">ID</label><asp:TextBox ID="BOOKING_IDTextBox" runat="server" Text='<%# Bind("BOOKING_ID") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Time</label><asp:TextBox ID="BOOKING_TIMETextBox" runat="server" Text='<%# Bind("BOOKING_TIME") %>' CssClass="form-control" type="datetime-local" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Booking Status</label><asp:TextBox ID="BOOKING_STATUSTextBox" runat="server" Text='<%# Bind("BOOKING_STATUS") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Seat No</label><asp:TextBox ID="SEAT_NOTextBox" runat="server" Text='<%# Bind("SEAT_NO") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Seat Type</label><asp:TextBox ID="SEAT_TYPETextBox" runat="server" Text='<%# Bind("SEAT_TYPE") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Seat Status</label><asp:TextBox ID="SEAT_STATUSTextBox" runat="server" Text='<%# Bind("SEAT_STATUS") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Row Number</label><asp:TextBox ID="ROW_NUMBERTextBox" runat="server" Text='<%# Bind("ROW_NUMBER") %>' CssClass="form-control" /></div>
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Save Booking" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </InsertItemTemplate>
                        <ItemTemplate><asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="+ Add New Booking" CssClass="btn btn-primary" /></ItemTemplate>
                    </asp:FormView>
                </div>
            </div>

            <asp:SqlDataSource 
                ID="SqlDataSource1" 
                runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
                SelectCommand="SELECT &quot;BOOKING_ID&quot;, &quot;BOOKING_TIME&quot;, &quot;BOOKING_STATUS&quot;, &quot;SEAT_NO&quot;, &quot;SEAT_TYPE&quot;, &quot;SEAT_STATUS&quot;, &quot;ROW_NUMBER&quot; FROM &quot;BOOKING&quot;" 
                DeleteCommand="DELETE FROM &quot;BOOKING&quot; WHERE &quot;BOOKING_ID&quot; = :BOOKING_ID" 
                InsertCommand="INSERT INTO &quot;BOOKING&quot; (&quot;BOOKING_ID&quot;, &quot;BOOKING_TIME&quot;, &quot;BOOKING_STATUS&quot;, &quot;SEAT_NO&quot;, &quot;SEAT_TYPE&quot;, &quot;SEAT_STATUS&quot;, &quot;ROW_NUMBER&quot;) VALUES (:BOOKING_ID, :BOOKING_TIME, :BOOKING_STATUS, :SEAT_NO, :SEAT_TYPE, :SEAT_STATUS, :ROW_NUMBER)" 
                UpdateCommand="UPDATE &quot;BOOKING&quot; SET &quot;BOOKING_TIME&quot; = :BOOKING_TIME, &quot;BOOKING_STATUS&quot; = :BOOKING_STATUS, &quot;SEAT_NO&quot; = :SEAT_NO, &quot;SEAT_TYPE&quot; = :SEAT_TYPE, &quot;SEAT_STATUS&quot; = :SEAT_STATUS, &quot;ROW_NUMBER&quot; = :ROW_NUMBER WHERE &quot;BOOKING_ID&quot; = :BOOKING_ID">
            <DeleteParameters><asp:Parameter Name="BOOKING_ID" Type="String" /></DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="BOOKING_ID" Type="String" />
                    <asp:Parameter Name="BOOKING_TIME" Type="DateTime" />
                    <asp:Parameter Name="BOOKING_STATUS" Type="String" />
                    <asp:Parameter Name="SEAT_NO" Type="String" />
                    <asp:Parameter Name="SEAT_TYPE" Type="String" />
                    <asp:Parameter Name="SEAT_STATUS" Type="String" />
                    <asp:Parameter Name="ROW_NUMBER" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="BOOKING_TIME" Type="DateTime" />
                    <asp:Parameter Name="BOOKING_STATUS" Type="String" />
                    <asp:Parameter Name="SEAT_NO" Type="String" />
                    <asp:Parameter Name="SEAT_TYPE" Type="String" />
                    <asp:Parameter Name="SEAT_STATUS" Type="String" />
                    <asp:Parameter Name="ROW_NUMBER" Type="String" />
                    <asp:Parameter Name="BOOKING_ID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>