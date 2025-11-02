<%@ page import="com.wasteapp.WasteBin" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Smart Waste Management</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>📊 Waste Management Dashboard</h1>
            <nav>
                <a href="index.html" class="nav-link">Home</a>
                <a href="dashboard.jsp" class="nav-link active">Dashboard</a>
                <a href="waste?action=getBins" class="nav-link">All Bins</a>
            </nav>
        </header>

        <%
            List<WasteBin> bins = (List<WasteBin>) request.getAttribute("bins");
            if (bins == null) {
                response.sendRedirect("waste");
                return;
            }
        %>

        <div class="stats-overview">
            <div class="stat-card">
                <h3>Total Bins</h3>
                <p class="stat-number"><%= bins.size() %></p>
            </div>
            <div class="stat-card">
                <h3>Full Bins</h3>
                <p class="stat-number">
                    <%= bins.stream().filter(b -> b.getStatus().equals("FULL") || b.getStatus().equals("OVERFLOW")).count() %>
                </p>
            </div>
            <div class="stat-card">
                <h3>Need Attention</h3>
                <p class="stat-number warning">
                    <%= bins.stream().filter(b -> b.getStatus().equals("OVERFLOW")).count() %>
                </p>
            </div>
        </div>

        <div class="bins-grid">
            <h2>Bin Status Overview</h2>
            <div class="grid">
                <% for (WasteBin bin : bins) { %>
                <div class="bin-card <%= bin.getStatus().toLowerCase() %>">
                    <h3><%= bin.getLocation() %></h3>
                    <div class="fill-level">
                        <div class="level-bar">
                            <div class="level-fill" style="width: <%= bin.getFillPercentage() %>%; 
                                background-color: 
                                <% if (bin.getStatus().equals("OVERFLOW")) { %>#ff4444
                                <% } else if (bin.getStatus().equals("FULL")) { %>#ffaa00
                                <% } else if (bin.getStatus().equals("PARTIAL")) { %>#44ff44
                                <% } else { %>#4444ff<% } %>">
                            </div>
                        </div>
                        <span class="level-text"><%= String.format("%.1f", bin.getFillPercentage()) %>%</span>
                    </div>
                    <p class="status">Status: <span class="status-badge <%= bin.getStatus().toLowerCase() %>">
                        <%= bin.getStatus() %>
                    </span></p>
                    <p class="last-updated">Updated: <%= bin.getLastUpdated() %></p>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>
