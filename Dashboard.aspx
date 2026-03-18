<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="MovieBookingSystem.Dashboard" %>
<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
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
            <h2 class="mb-4">System Dashboard</h2>
            
            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="card text-white bg-primary shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Total Movies</h5>
                            <asp:FormView ID="fvMovies" runat="server" DataSourceID="SqlDataMoviesCount">
                                <ItemTemplate><h2 class="display-4 mb-0"><%# Eval("TOTAL") %></h2></ItemTemplate>
                            </asp:FormView>
                            <asp:SqlDataSource ID="SqlDataMoviesCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTAL FROM &quot;MOVIE&quot;"></asp:SqlDataSource>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card text-white bg-success shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Total Theaters</h5>
                            <asp:FormView ID="fvTheaters" runat="server" DataSourceID="SqlDataTheatersCount">
                                <ItemTemplate><h2 class="display-4 mb-0"><%# Eval("TOTAL") %></h2></ItemTemplate>
                            </asp:FormView>
                            <asp:SqlDataSource ID="SqlDataTheatersCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTAL FROM &quot;THEATER&quot;"></asp:SqlDataSource>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card text-white bg-warning shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Total Bookings</h5>
                            <asp:FormView ID="fvBookings" runat="server" DataSourceID="SqlDataBookingsCount">
                                <ItemTemplate><h2 class="display-4 mb-0 text-dark"><%# Eval("TOTAL") %></h2></ItemTemplate>
                            </asp:FormView>
                            <asp:SqlDataSource ID="SqlDataBookingsCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT COUNT(*) AS TOTAL FROM &quot;BOOKING&quot;"></asp:SqlDataSource>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card shadow-sm">
                <div class="card-body">
                    <h5 class="card-title mb-3">Tickets Sold Per Movie</h5>
                    <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlDataChart" Width="1000px" Height="350px">
                        <Series>
                            <asp:Series Name="Series1" XValueMember="MOVIE_TITLE" YValueMembers="TICKETS_SOLD" ChartType="Column" Palette="SeaGreen"></asp:Series>
                        </Series>
                        <ChartAreas>
                            <asp:ChartArea Name="ChartArea1">
                                <AxisX Interval="1"></AxisX>
                            </asp:ChartArea>
                        </ChartAreas>
                    </asp:Chart>
                    <asp:SqlDataSource ID="SqlDataChart" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT M.&quot;MOVIE_TITLE&quot;, COUNT(B.&quot;BOOKING_ID&quot;) AS TICKETS_SOLD FROM &quot;MOVIE&quot; M LEFT JOIN &quot;U_M_T_H_S_BOOKING&quot; UM ON M.&quot;MOVIE_ID&quot; = UM.&quot;MOVIE_ID&quot; LEFT JOIN &quot;BOOKING&quot; B ON UM.&quot;BOOKING_ID&quot; = B.&quot;BOOKING_ID&quot; GROUP BY M.&quot;MOVIE_TITLE&quot;"></asp:SqlDataSource>
                </div>
            </div>
        </div>
    </form>
</body>
</html>