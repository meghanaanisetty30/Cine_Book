
package com.model;

import java.sql.Timestamp;

public class Booking {

    private int bookingId;
    private int userId;
    private int showId;
    private String seatNumber;
    private double totalAmount;
    private Timestamp bookingDate;
    private String status;
    private String movieName;
    private String theatreName;
    private String theatreLocation;
    private java.sql.Date showDate;
    private java.sql.Time showTime;
    
    private String customerName;
    private String customerEmail;

    
    

    // Default constructor
    public Booking() {
    }

    // Parameterized constructor
    public Booking(int bookingId, int userId, int showId,
                   String seatNumber, double totalAmount,
                   Timestamp bookingDate, String status) {

        this.bookingId = bookingId;
        this.userId = userId;
        this.showId = showId;
        this.seatNumber = seatNumber;
        this.totalAmount = totalAmount;
        this.bookingDate = bookingDate;
        this.status = status;
    }

    // Getters and Setters
    public int getBookingId() {
        return bookingId;
    }

    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getShowId() {
        return showId;
    }

    public void setShowId(int showId) {
        this.showId = showId;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Timestamp getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(Timestamp bookingDate) {
        this.bookingDate = bookingDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getMovieName() {
        return movieName;
    }

    public void setMovieName(String movieName) {
        this.movieName = movieName;
    }

    public String getTheatreName() {
        return theatreName;
    }

    public void setTheatreName(String theatreName) {
        this.theatreName = theatreName;
    }

    public String getTheatreLocation() {
        return theatreLocation;
    }

    public void setTheatreLocation(String theatreLocation) {
        this.theatreLocation = theatreLocation;
    }

    public java.sql.Date getShowDate() {
        return showDate;
    }

    public void setShowDate(java.sql.Date showDate) {
        this.showDate = showDate;
    }

    public java.sql.Time getShowTime() {
        return showTime;
    }

    public void setShowTime(java.sql.Time showTime) {
        this.showTime = showTime;
    }
    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        this.customerEmail = customerEmail;
    }
	
    
    
}
