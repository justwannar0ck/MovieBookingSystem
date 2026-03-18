<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieOccupancy.aspx.cs" Inherits="MovieBookingSystem.MovieOccupancy" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Occupancy Performer</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" /></head>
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
            <h2 class="mb-4 text-info">Top 3 Theater Halls Occupancy per Movie</h2>
            
            <div class="card mb-4 shadow-sm">
                <div class="card-body">
                    <label class="form-label fw-bold">Select a Movie:</label>
                    <asp:DropDownList ID="ddlMovies" runat="server" AutoPostBack="True" DataSourceID="SqlDataMovies" DataTextField="MOVIE_TITLE" DataValueField="MOVIE_ID" CssClass="form-select w-50" AppendDataBoundItems="true">
                        <asp:ListItem Text="-- Select a Movie --" Value="" />
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataMovies" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot; FROM &quot;MOVIE&quot; ORDER BY &quot;MOVIE_TITLE&quot;"></asp:SqlDataSource>
                </div>
            </div>

            <div class="table-responsive bg-white p-3 rounded shadow-sm">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle" EmptyDataText="Please select a movie, or no confirmed bookings exist.">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE TITLE" />
                        <asp:BoundField DataField="THEATER_NAME" HeaderText="THEATER" />
                        <asp:BoundField DataField="HALL_NUMBER" HeaderText="HALL NO." />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="CAPACITY" />
                        <asp:BoundField DataField="PAID_TICKETS" HeaderText="CONFIRMED TICKETS" />
                        <asp:BoundField DataField="OCCUPANCY_PERCENTAGE" HeaderText="OCCUPANCY (%)" DataFormatString="{0:F2}%" />
                    </Columns>
                </asp:GridView>
            </div>
            
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
                SelectCommand="
                    WITH RankedOccupancy AS (
                        SELECT 
                            M.&quot;MOVIE_TITLE&quot;, 
                            T.&quot;THEATER_NAME&quot;, 
                            H.&quot;HALL_NUMBER&quot;, 
                            H.&quot;HALL_CAPACITY&quot;, 
                            COUNT(B.&quot;BOOKING_ID&quot;) AS PAID_TICKETS, 
                            ROUND((COUNT(B.&quot;BOOKING_ID&quot;) / H.&quot;HALL_CAPACITY&quot;) * 100, 2) AS OCCUPANCY_PERCENTAGE, 
                            ROW_NUMBER() OVER(ORDER BY (COUNT(B.&quot;BOOKING_ID&quot;) / H.&quot;HALL_CAPACITY&quot;) DESC) as RN 
                        FROM &quot;MOVIE&quot; M 
                        INNER JOIN &quot;U_M_T_H_S_BOOKING&quot; UMTHSB ON M.&quot;MOVIE_ID&quot; = UMTHSB.&quot;MOVIE_ID&quot; 
                        INNER JOIN &quot;THEATER&quot; T ON UMTHSB.&quot;THEATER_ID&quot; = T.&quot;THEATER_ID&quot; 
                        INNER JOIN &quot;HALL&quot; H ON UMTHSB.&quot;HALL_ID&quot; = H.&quot;HALL_ID&quot; 
                        INNER JOIN &quot;BOOKING&quot; B ON UMTHSB.&quot;BOOKING_ID&quot; = B.&quot;BOOKING_ID&quot; 
                        WHERE UPPER(B.&quot;BOOKING_STATUS&quot;) = 'CONFIRMED' AND M.&quot;MOVIE_ID&quot; = :MOVIE_ID
                        GROUP BY 
                            M.&quot;MOVIE_TITLE&quot;, 
                            T.&quot;THEATER_NAME&quot;, 
                            H.&quot;HALL_NUMBER&quot;, 
                            H.&quot;HALL_CAPACITY&quot;
                    ) 
                    SELECT 
                        &quot;MOVIE_TITLE&quot;, 
                        &quot;THEATER_NAME&quot;, 
                        &quot;HALL_NUMBER&quot;, 
                        &quot;HALL_CAPACITY&quot;, 
                        &quot;PAID_TICKETS&quot;, 
                        &quot;OCCUPANCY_PERCENTAGE&quot; 
                    FROM RankedOccupancy 
                    WHERE RN &lt;= 3 
                    ORDER BY &quot;OCCUPANCY_PERCENTAGE&quot; DESC
                ">
                <SelectParameters>
                    <asp:ControlParameter ControlID="ddlMovies" Name="MOVIE_ID" PropertyName="SelectedValue" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>