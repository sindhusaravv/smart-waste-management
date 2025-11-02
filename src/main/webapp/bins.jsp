<%@ page import="com.wasteapp.WasteBin" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Bins - Smart Waste Management</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🗑️ All Waste Bins</h1>
            <nav>
                <a href="index.html" class="nav-link">Home</a>
                <a href="dashboard.jsp" class="nav-link">Dashboard</a>
                <a href="waste?action=getBins" class="nav-link active">All Bins</a>
            </nav>
        </header>

        <%
            List<WasteBin> bins = (List<WasteBin>) request.getAttribute("bins");
        %>

        <div class="bins-table">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Location</th>
                        <th>Capacity</th>
                        <th>Current Level</th>
                        <th>Fill %</th>
                        <th>Status</th>
                        <th>Last Updated</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (WasteBin bin : bins) { %>
                    <tr>
                        <td><%= bin.getId() %></td>
                        <td><%= bin.getLocation() %></td>
                        <td><%= bin.getCapacity() %>L</td>
                        <td><%= bin.getCurrentLevel() %>L</td>
                        <td>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: <%= bin.getFillPercentage() %>%; 
                                    background-color: 
                                    <% if (bin.getFillPercentage() >= 95) { %>#ff4444
                                    <% } else if (bin.getFillPercentage() >= 80) { %>#ffaa00
                                    <% } else if (bin.getFillPercentage() >= 20) { %>#44ff44
                                    <% } else { %>#4444ff<% } %>">
                                </div>
                                <span class="progress-text"><%= String.format("%.1f", bin.getFillPercentage()) %>%</span>
                            </div>
                        </td>
                        <td>
                            <span class="status-badge <%= bin.getStatus().toLowerCase() %>">
                                <%= bin.getStatus() %>
                            </span>
                        </td>
                        <td><%= bin.getLastUpdated() %></td>
                        <td>
                            <button class="btn btn-update" onclick="updateBinLevel(<%= bin.getId() %>)">
                                Update Level
                            </button>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <div id="updateModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h2>Update Bin Level</h2>
            <form id="updateForm">
                <input type="hidden" id="binId" name="binId">
                <div class="form-group">
                    <label for="newLevel">New Level (Liters):</label>
                    <input type="number" id="newLevel" name="newLevel" min="0" max="100" step="0.1" required>
                </div>
                <button type="submit" class="btn btn-primary">Update</button>
            </form>
        </div>
    </div>

    <script src="script.js"></script>
</body>
</html>
