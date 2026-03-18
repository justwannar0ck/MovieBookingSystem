<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterMovieShow.aspx.cs" Inherits="MovieBookingSystem.TheaterMovieShow" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Theater Schedules</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" /></head>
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
            <h2 class="mb-4 text-info">Theater Schedules (Movie & Showtime Detail)</h2>
            
            <div class="card mb-4 shadow-sm">
                <div class="card-body">
                    <label class="form-label fw-bold">Select a Theater:</label>
                    <asp:DropDownList ID="ddlTheaters" runat="server" AutoPostBack="True" DataSourceID="SqlDataTheaters" DataTextField="THEATER_NAME" DataValueField="THEATER_ID" CssClass="form-select w-50" AppendDataBoundItems="true">
                        <asp:ListItem Text="-- Select a Theater --" Value="" />
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataTheaters" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;THEATER_ID&quot;, &quot;THEATER_NAME&quot; FROM &quot;THEATER&quot; ORDER BY &quot;THEATER_NAME&quot;"></asp:SqlDataSource>
                </div>
            </div>

            <div class="table-responsive bg-white p-3 rounded shadow-sm">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle" EmptyDataText="Please select a theater, or no schedules found.">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:BoundField DataField="THEATER_NAME" HeaderText="THEATER" />
                        <asp:BoundField DataField="HALL_NUMBER" HeaderText="HALL" />
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE TITLE" />
                        <asp:BoundField DataField="MOVIE_DURATION" HeaderText="DURATION (mins)" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="DATE" DataFormatString="{0:d}" />
                        <asp:BoundField DataField="SHOW_TIME" HeaderText="TIME" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET PRICE" DataFormatString="{0:N2}" />
                    </Columns>
                </asp:GridView>
            </div>
            
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
                SelectCommand="SELECT DISTINCT T.&quot;THEATER_NAME&quot;, H.&quot;HALL_NUMBER&quot;, M.&quot;MOVIE_TITLE&quot;, M.&quot;MOVIE_DURATION&quot;, S.&quot;SHOW_DATE&quot;, S.&quot;SHOW_TIME&quot;, S.&quot;TICKET_PRICE&quot; FROM &quot;THEATER&quot; T INNER JOIN &quot;USER_MOVIE_THEATER_HALL_SHOW&quot; UMTHS ON T.&quot;THEATER_ID&quot; = UMTHS.&quot;THEATER_ID&quot; INNER JOIN &quot;HALL&quot; H ON UMTHS.&quot;HALL_ID&quot; = H.&quot;HALL_ID&quot; INNER JOIN &quot;MOVIE&quot; M ON UMTHS.&quot;MOVIE_ID&quot; = M.&quot;MOVIE_ID&quot; INNER JOIN &quot;SHOW&quot; S ON UMTHS.&quot;SHOW_ID&quot; = S.&quot;SHOW_ID&quot; WHERE T.&quot;THEATER_ID&quot; = :THEATER_ID ORDER BY S.&quot;SHOW_DATE&quot;, S.&quot;SHOW_TIME&quot;">
                <SelectParameters>
                    <asp:ControlParameter ControlID="ddlTheaters" Name="THEATER_ID" PropertyName="SelectedValue" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>