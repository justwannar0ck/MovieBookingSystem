<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserTickets.aspx.cs" Inherits="MovieBookingSystem.UserTickets" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>User Tickets</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" /></head>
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
            <h2 class="mb-4 text-info">User Ticket History (Past 6 Months)</h2>
            
            <div class="card mb-4 shadow-sm">
                <div class="card-body">
                    <label class="form-label fw-bold">Select a User:</label>
                    <asp:DropDownList ID="ddlUsers" runat="server" AutoPostBack="True" DataSourceID="SqlDataUsers" DataTextField="USER_NAME" DataValueField="USER_ID" CssClass="form-select w-50" AppendDataBoundItems="true">
                        <asp:ListItem Text="-- Select a User --" Value="" />
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataUsers" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USER_NAME&quot; FROM &quot;USERS&quot; ORDER BY &quot;USER_NAME&quot;"></asp:SqlDataSource>
                </div>
            </div>

            <div class="table-responsive bg-white p-3 rounded shadow-sm">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle" EmptyDataText="No tickets found for this user in the past 6 months.">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:BoundField DataField="USER_NAME" HeaderText="USER" />
                        <asp:BoundField DataField="USER_EMAIL" HeaderText="EMAIL" />
                        <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING ID" />
                        <asp:BoundField DataField="BOOKING_TIME" HeaderText="BOOKING DATE" />
                        <asp:BoundField DataField="SEAT_NO" HeaderText="SEAT" />
                        <asp:BoundField DataField="BOOKING_STATUS" HeaderText="STATUS" />
                    </Columns>
                </asp:GridView>
            </div>
            
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
                SelectCommand="SELECT U.&quot;USER_NAME&quot;, U.&quot;USER_EMAIL&quot;, B.&quot;BOOKING_ID&quot;, B.&quot;BOOKING_TIME&quot;, B.&quot;SEAT_NO&quot;, B.&quot;BOOKING_STATUS&quot; FROM &quot;USERS&quot; U INNER JOIN &quot;U_M_T_H_S_BOOKING&quot; UBOOK ON U.&quot;USER_ID&quot; = UBOOK.&quot;USER_ID&quot; INNER JOIN &quot;BOOKING&quot; B ON UBOOK.&quot;BOOKING_ID&quot; = B.&quot;BOOKING_ID&quot; WHERE B.&quot;BOOKING_TIME&quot; &gt;= ADD_MONTHS(SYSDATE, -6) AND U.&quot;USER_ID&quot; = :USER_ID ORDER BY B.&quot;BOOKING_TIME&quot; DESC">
                <SelectParameters>
                    <asp:ControlParameter ControlID="ddlUsers" Name="USER_ID" PropertyName="SelectedValue" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>