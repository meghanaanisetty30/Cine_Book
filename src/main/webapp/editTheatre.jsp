<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.model.Theatre" %>

<%
    Theatre theatre = (Theatre) request.getAttribute("theatre");

    if (theatre == null) {
        response.sendRedirect("theatres");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CineBook - Edit Theatre</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
    }

    body {
        background: #10101c;
        color: white;
        padding: 35px;
    }

    .container {
        max-width: 650px;
        margin: 50px auto;
    }

    .card {
        background: #1c1c2b;
        padding: 30px;
        border-radius: 12px;
        border: 1px solid #303044;
    }

    h1 {
        color: #c084fc;
        margin-bottom: 10px;
    }

    p {
        color: #aaa;
        margin-bottom: 25px;
    }

    .form-group {
        display: flex;
        flex-direction: column;
        margin-bottom: 20px;
    }

    label {
        margin-bottom: 8px;
        color: #ddd;
    }

    input {
        padding: 12px;
        border-radius: 6px;
        border: 1px solid #444;
        background: #10101c;
        color: white;
        outline: none;
    }

    input:focus {
        border-color: #9333ea;
    }

    .update-btn {
        padding: 12px 25px;
        background: linear-gradient(90deg, #9333ea, #db2777);
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-weight: bold;
    }

    .cancel-btn {
        display: inline-block;
        margin-left: 10px;
        color: #c084fc;
        text-decoration: none;
    }
</style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>Edit Theatre</h1>
        <p>Update the theatre information below.</p>

        <form action="updateTheatre" method="post">

            <input type="hidden"
                   name="theatreId"
                   value="<%= theatre.getTheatreId() %>">

            <div class="form-group">
                <label>Theatre Name</label>

                <input type="text"
                       name="theatreName"
                       value="<%= theatre.getTheatreName() %>"
                       required>
            </div>

            <div class="form-group">
                <label>Location</label>

                <input type="text"
                       name="location"
                       value="<%= theatre.getLocation() %>"
                       required>
            </div>

            <div class="form-group">
                <label>Total Seats</label>

                <input type="number"
                       name="totalSeats"
                       value="<%= theatre.getTotalSeats() %>"
                       min="1"
                       required>
            </div>

            <button type="submit" class="update-btn">
                Update Theatre
            </button>

            <a href="theatres" class="cancel-btn">
                Cancel
            </a>

        </form>

    </div>

</div>

</body>
</html>
