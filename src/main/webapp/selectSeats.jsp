<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Show" %>

<%
    Show show = (Show) request.getAttribute("show");
    List<String> bookedSeats =
        (List<String>) request.getAttribute("bookedSeats");

    String[] rows = {"A", "B", "C", "D", "E"};
    int seatsPerRow = 8;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select Seats - CineBook</title>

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
        padding: 30px 15px;
    }

    .container {
        max-width: 850px;
        margin: auto;
        text-align: center;
    }

    h1 {
        color: #f5c518;
        margin-bottom: 10px;
    }

    .details {
        color: #bbb;
        line-height: 1.8;
        margin-bottom: 30px;
    }

    .screen {
        width: 75%;
        margin: 20px auto 45px;
        padding: 12px;
        background: #ddd;
        color: #111;
        border-radius: 50% 50% 8px 8px;
        box-shadow: 0 5px 20px #ffffff40;
        font-weight: bold;
        letter-spacing: 5px;
    }

    .seat-layout {
        display: flex;
        flex-direction: column;
        gap: 15px;
        align-items: center;
    }

    .seat-row {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .row-label {
        width: 20px;
        color: #f5c518;
        font-weight: bold;
    }

    .seat {
        width: 38px;
        height: 35px;
        border: none;
        border-radius: 8px 8px 4px 4px;
        background: #4ade80;
        color: #111;
        cursor: pointer;
        font-weight: bold;
    }

    .seat:hover:not(:disabled) {
        transform: scale(1.1);
    }

    .seat.selected {
        background: #f5c518;
    }

    .seat.booked {
        background: #555;
        color: #aaa;
        cursor: not-allowed;
    }

    .legend {
        display: flex;
        justify-content: center;
        gap: 25px;
        margin: 35px 0;
        flex-wrap: wrap;
    }

    .legend-item {
        display: flex;
        align-items: center;
        gap: 8px;
        color: #ccc;
    }

    .legend-box {
        width: 18px;
        height: 18px;
        border-radius: 4px;
    }

    .available-color {
        background: #4ade80;
    }

    .selected-color {
        background: #f5c518;
    }

    .booked-color {
        background: #555;
    }

    .summary {
        background: #1d1d2e;
        padding: 22px;
        border-radius: 12px;
        margin-top: 25px;
    }

    .summary p {
        margin: 10px 0;
        color: #ccc;
    }

    .summary strong {
        color: #f5c518;
    }

    .continue-btn {
        background: #f5c518;
        color: #111;
        border: none;
        padding: 13px 30px;
        border-radius: 7px;
        font-weight: bold;
        cursor: pointer;
        margin-top: 15px;
    }

    .continue-btn:hover {
        background: #e0b400;
    }

    .continue-btn:disabled {
        background: #777;
        cursor: not-allowed;
    }

    .back-btn {
        display: inline-block;
        margin-top: 25px;
        color: #f5c518;
        text-decoration: none;
    }

    @media(max-width: 500px) {
        .seat {
            width: 29px;
            height: 30px;
            font-size: 11px;
        }

        .seat-row {
            gap: 6px;
        }
    }
</style>
</head>

<body>

<div class="container">

    <h1>Select Your Seats</h1>

    <div class="details">
        <p>Movie: <strong><%= show.getMovieName() == null ? "Selected Movie" : show.getMovieName() %></strong></p>
        <p>Show Date: <%= show.getShowDate() %></p>
        <p>Show Time: <%= show.getShowTime() %></p>
        <p>Ticket Price: ₹<span id="ticketPrice"><%= show.getTicketPrice() %></span></p>
    </div>

    <div class="screen">SCREEN</div>

    <div class="seat-layout">

        <% for (String row : rows) { %>

            <div class="seat-row">

                <span class="row-label"><%= row %></span>

                <% for (int i = 1; i <= seatsPerRow; i++) {
                    String seatNumber = row + i;
                    boolean isBooked = bookedSeats != null &&
                                       bookedSeats.contains(seatNumber);
                %>

                    <button type="button"
                            class="seat <%= isBooked ? "booked" : "" %>"
                            data-seat="<%= seatNumber %>"
                            <%= isBooked ? "disabled" : "" %>>
                        <%= i %>
                    </button>

                <% } %>

            </div>

        <% } %>

    </div>

    <div class="legend">

        <div class="legend-item">
            <span class="legend-box available-color"></span>
            Available
        </div>

        <div class="legend-item">
            <span class="legend-box selected-color"></span>
            Selected
        </div>

        <div class="legend-item">
            <span class="legend-box booked-color"></span>
            Booked
        </div>

    </div>

    <div class="summary">

        <p>Selected Seats: <strong id="selectedSeats">None</strong></p>

        <p>Total Amount: ₹<strong id="totalAmount">0</strong></p>

        <button type="button" class="continue-btn" id="continueBtn" disabled>
            Continue
        </button>

    </div>

    <a href="viewShows?movieId=<%= show.getMovieId() %>" class="back-btn">
        ← Back to Shows
    </a>

</div>

<script>


const seats = document.querySelectorAll(".seat:not(.booked)");
const selectedSeatsElement = document.getElementById("selectedSeats");
const totalAmountElement = document.getElementById("totalAmount");
const continueBtn = document.getElementById("continueBtn");

const ticketPrice = Number(
    document.getElementById("ticketPrice").textContent
);

const showId = <%= show.getShowId() %>;

let selectedSeats = [];

seats.forEach(seat => {

    seat.addEventListener("click", function() {

        const seatNumber = this.dataset.seat;

        if (selectedSeats.includes(seatNumber)) {

            selectedSeats = selectedSeats.filter(
                seat => seat !== seatNumber
            );

            this.classList.remove("selected");

        } else {

            selectedSeats.push(seatNumber);
            this.classList.add("selected");

        }

        updateSummary();

    });

});

function updateSummary() {

    selectedSeatsElement.textContent =
        selectedSeats.length > 0
            ? selectedSeats.join(", ")
            : "None";

    totalAmountElement.textContent =
        (selectedSeats.length * ticketPrice).toFixed(2);

    continueBtn.disabled = selectedSeats.length === 0;

}

continueBtn.addEventListener("click", function() {

    if (selectedSeats.length === 0) {
        alert("Please select at least one seat.");
        return;
    }

    const seatsParameter = selectedSeats.join(",");

    window.location.href =
        "bookingReview?showId=" + showId +
        "&seats=" + encodeURIComponent(seatsParameter);

});


</script>

</body>
</html>
