package com.dao;

import java.util.List;

import com.model.Booking;

public interface BookingDAO {

    boolean bookTickets(List<Booking> bookings);

    List<Booking> getBookingsByUserId(int userId);

    boolean cancelBooking(int bookingId, int userId);
    
    List<Booking> getAllBookings();
}
