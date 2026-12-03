
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Theatre" %>

<%
    List<Theatre> theatres =
        (List<Theatre>) request.getAttribute("theatres");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Theatre Management - CineBook</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #10101c;
            color: white;
        }

        .navbar {
            background: #1b1b2d;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: #c084fc;
            font-size: 25px;
            font-weight: bold;
        }

        .back-btn {
            background: #7c3aed;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 6px;
        }

        .back-btn:hover {
            background: #6d28d9;
        }

        .container {
            padding: 40px;
        }

        h1 {
            color: #c084fc;
            text-align: center;
            margin-bottom: 30px;
        }

        .card {
            background: #1b1b2d;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 30px;
        }

        .card h2 {
            color: #c084fc;
            margin-bottom: 25px;
            font-size: 22px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 8px;
            color: #d4d4d8;
            font-size: 14px;
        }

        .form-group input {
            padding: 13px;
            border: 1px solid #383850;
            border-radius: 8px;
            background: #10101c;
            color: white;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus {
            border-color: #c084fc;
        }

        .submit-btn {
            margin-top: 25px;
            padding: 12px 22px;
            background: #7c3aed;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .submit-btn:hover {
            background: #6d28d9;
        }

        .message {
            padding: 13px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .success {
            background: #14532d;
            color: #bbf7d0;
        }

        .error {
            background: #7f1d1d;
            color: #fecaca;
        }

        .table-container {
            overflow-x: auto;
            background: #1b1b2d;
            padding: 20px;
            border-radius: 12px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 750px;
        }

        th {
            background: #292943;
            color: #c084fc;
            padding: 15px;
            text-align: left;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #383850;
            color: #e2e8f0;
        }

        tr:hover {
            background: #292943;
        }

        .action-btn {
            display: inline-block;
            padding: 8px 12px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-size: 13px;
            border: none;
            cursor: pointer;
        }

        .update-btn {
            background: #7c3aed;
        }

        .delete-btn {
            background: #dc2626;
        }

        .action-btn:hover {
            opacity: 0.8;
        }

        .delete-form {
            display: inline;
        }

        .empty {
            text-align: center;
            padding: 30px;
            color: #cbd5e1;
        }

        @media(max-width: 650px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .container {
                padding: 20px;
            }

            .navbar {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">CineBook Admin</div>

        <a href="adminDashboard" class="back-btn">
            Dashboard
        </a>
    </div>

    <div class="container">

        <h1>Theatre Management</h1>

        <!-- Add Theatre Section -->
        <div class="card">

            <h2>+ Add New Theatre</h2>

            <%
                String success = request.getParameter("success");
                String error = request.getParameter("error");

                if ("added".equals(success)) {
            %>
                <div class="message success">
                    Theatre added successfully!
                </div>
            <%
                } else if ("updated".equals(success)) {
            %>
                <div class="message success">
                    Theatre updated successfully!
                </div>
            <%
                } else if ("deleted".equals(success)) {
            %>
                <div class="message success">
                    Theatre deleted successfully!
                </div>
            <%
                }

                if ("failed".equals(error)) {
            %>
                <div class="message error">
                    Failed to add theatre. Please try again.
                </div>
            <%
                } else if ("updateFailed".equals(error)) {
            %>
                <div class="message error">
                    Failed to update theatre.
                </div>
            <%
                } else if ("deleteFailed".equals(error)) {
            %>
                <div class="message error">
                    Failed to delete theatre.
                </div>
            <%
                }
            %>

            <form action="theatres" method="post">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Theatre Name</label>

                        <input type="text"
                               name="theatreName"
                               placeholder="Enter theatre name"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Location</label>

                        <input type="text"
                               name="location"
                               placeholder="Enter location"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Total Seats</label>

                        <input type="number"
                               name="totalSeats"
                               min="1"
                               placeholder="Enter total seats"
                               required>
                    </div>

                </div>

                <button type="submit" class="submit-btn">
                    Add Theatre
                </button>

            </form>

        </div>

        <!-- Available Theatres Section -->
        <div class="card">

            <h2>Available Theatres</h2>

            <div class="table-container">

                <table>

                    <tr>
                        <th>ID</th>
                        <th>Theatre Name</th>
                        <th>Location</th>
                        <th>Total Seats</th>
                        <th>Actions</th>
                    </tr>

                    <%
                        if (theatres != null && !theatres.isEmpty()) {

                            for (Theatre theatre : theatres) {
                    %>

                    <tr>

                        <td><%= theatre.getTheatreId() %></td>

                        <td><%= theatre.getTheatreName() %></td>

                        <td><%= theatre.getLocation() %></td>

                        <td><%= theatre.getTotalSeats() %></td>

                        <td>

                            <a href="editTheatre?id=<%= theatre.getTheatreId() %>"
                               class="action-btn update-btn">
                                Edit
                            </a>

                            <form action="deleteTheatre"
                                  method="post"
                                  class="delete-form"
                                  onsubmit="return confirm('Are you sure you want to delete this theatre?');">

                                <input type="hidden"
                                       name="theatreId"
                                       value="<%= theatre.getTheatreId() %>">

                                <button type="submit"
                                        class="action-btn delete-btn">
                                    Delete
                                </button>

                            </form>

                        </td>

                    </tr>

                    <%
                            }

                        } else {
                    %>

                    <tr>
                        <td colspan="5" class="empty">
                            No theatres available.
                        </td>
                    </tr>

                    <%
                        }
                    %>

                </table>

            </div>

        </div>

    </div>

</body>
</html>
