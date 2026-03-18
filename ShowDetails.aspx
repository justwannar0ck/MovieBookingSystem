<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ShowDetails.aspx.cs" Inherits="MovieBookingSystem.ShowDetails" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Showtimes Details</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" /></head>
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
            <h2 class="mb-4 text-secondary">Showtimes Management</h2>
            <div class="table-responsive bg-white p-3 rounded shadow-sm mb-5">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" CssClass="table table-striped table-hover table-bordered align-middle">
                    <HeaderStyle CssClass="table-dark" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary m-1" />
                        <asp:BoundField DataField="SHOW_ID" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="SHOW_TIME" HeaderText="TIME" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="DATE" DataFormatString="{0:d}" />
                        <asp:BoundField DataField="SHOW_STATUS" HeaderText="STATUS" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="PRICE" DataFormatString="{0:N2}" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="card shadow-sm" style="max-width: 500px;">
                <div class="card-header bg-dark text-white">Add New Showtime</div>
                <div class="card-body">
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" Width="100%">
                        <InsertItemTemplate>
                            <div class="mb-3"><label class="form-label fw-bold">ID</label><asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Time</label><asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' CssClass="form-control" type="time" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Date</label><asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' CssClass="form-control" type="date" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Status</label><asp:TextBox ID="SHOW_STATUSTextBox" runat="server" Text='<%# Bind("SHOW_STATUS") %>' CssClass="form-control" /></div>
                            <div class="mb-3"><label class="form-label fw-bold">Ticket Price</label><asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" /></div>
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Save Show" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </InsertItemTemplate>
                        <ItemTemplate><asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="+ Add New Show" CssClass="btn btn-primary" /></ItemTemplate>
                    </asp:FormView>
                </div>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;SHOW_ID&quot;, &quot;SHOW_TIME&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_STATUS&quot;, &quot;TICKET_PRICE&quot; FROM &quot;SHOW&quot;" DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOW_ID&quot; = :SHOW_ID" InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOW_ID&quot;, &quot;SHOW_TIME&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_STATUS&quot;, &quot;TICKET_PRICE&quot;) VALUES (:SHOW_ID, :SHOW_TIME, :SHOW_DATE, :SHOW_STATUS, :TICKET_PRICE)" UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOW_TIME&quot; = :SHOW_TIME, &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_STATUS&quot; = :SHOW_STATUS, &quot;TICKET_PRICE&quot; = :TICKET_PRICE WHERE &quot;SHOW_ID&quot; = :SHOW_ID">
                <DeleteParameters><asp:Parameter Name="SHOW_ID" Type="String" /></DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="SHOW_ID" Type="String" />
                    <asp:Parameter Name="SHOW_TIME" Type="DateTime" />
                    <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
                    <asp:Parameter Name="SHOW_STATUS" Type="String" />
                    <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="SHOW_TIME" Type="DateTime" />
                    <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
                    <asp:Parameter Name="SHOW_STATUS" Type="String" />
                    <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
                    <asp:Parameter Name="SHOW_ID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>