
package com.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dao.BookingDAO;
import com.model.Booking;
import com.util.DBConnection;

public class BookingDAOImpl implements BookingDAO {

    @Override
    public boolean bookTickets(List<Booking> bookings) {

        String sql = "INSERT INTO bookings "
                   + "(user_id, show_id, seat_number, total_amount) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                for (Booking booking : bookings) {

                    ps.setInt(1, booking.getUserId());
                    ps.setInt(2, booking.getShowId());
                    ps.setString(3, booking.getSeatNumber());
                    ps.setDouble(4, booking.getTotalAmount());

                    ps.addBatch();
                }

                ps.executeBatch();
                con.commit();

                return true;

            } catch (Exception e) {

                con.rollback();
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }


@Override
public List<Booking> getBookingsByUserId(int userId) {

    List<Booking> bookings = new ArrayList<>();

    String sql = "SELECT b.*, m.movie_name, t.theatre_name, "
               + "t.location, s.show_date, s.show_time "
               + "FROM bookings b "
               + "JOIN shows s ON b.show_id = s.show_id "
               + "JOIN movies m ON s.movie_id = m.movie_id "
               + "JOIN theatres t ON s.theatre_id = t.theatre_id "
               + "WHERE b.user_id = ? "
               + "ORDER BY b.booking_date DESC";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, userId);

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Booking booking = new Booking();

                booking.setBookingId(rs.getInt("booking_id"));
                booking.setUserId(rs.getInt("user_id"));
                booking.setShowId(rs.getInt("show_id"));
                booking.setSeatNumber(rs.getString("seat_number"));
                booking.setTotalAmount(rs.getDouble("total_amount"));
                booking.setBookingDate(
                    rs.getTimestamp("booking_date")
                );
                booking.setStatus(rs.getString("status"));

                booking.setMovieName(rs.getString("movie_name"));
                booking.setTheatreName(rs.getString("theatre_name"));
                booking.setTheatreLocation(rs.getString("location"));
                booking.setShowDate(rs.getDate("show_date"));
                booking.setShowTime(rs.getTime("show_time"));

                bookings.add(booking);
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return bookings;
}

    @Override
    public boolean cancelBooking(int bookingId, int userId) {

        String sql = "UPDATE bookings SET status = 'CANCELLED' "
                   + "WHERE booking_id = ? AND user_id = ? "
                   + "AND status = 'BOOKED'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

@Override
public List<Booking> getAllBookings() {

    List<Booking> bookings = new ArrayList<>();

    String sql = "SELECT b.*, u.name, u.email, " +
                 "m.movie_name, t.theatre_name, t.location, " +
                 "s.show_date, s.show_time " +
                 "FROM bookings b " +
                 "JOIN users u ON b.user_id = u.user_id " +
                 "JOIN shows s ON b.show_id = s.show_id " +
                 "JOIN movies m ON s.movie_id = m.movie_id " +
                 "JOIN theatres t ON s.theatre_id = t.theatre_id " +
                 "ORDER BY b.booking_date DESC";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            Booking booking = new Booking();

            booking.setBookingId(rs.getInt("booking_id"));
            booking.setUserId(rs.getInt("user_id"));
            booking.setShowId(rs.getInt("show_id"));
            booking.setSeatNumber(rs.getString("seat_number"));
            booking.setTotalAmount(rs.getDouble("total_amount"));
            booking.setBookingDate(rs.getTimestamp("booking_date"));
            booking.setStatus(rs.getString("status"));

            booking.setCustomerName(rs.getString("name"));
            booking.setCustomerEmail(rs.getString("email"));

            booking.setMovieName(rs.getString("movie_name"));
            booking.setTheatreName(rs.getString("theatre_name"));
            booking.setTheatreLocation(rs.getString("location"));
            booking.setShowDate(rs.getDate("show_date"));
            booking.setShowTime(rs.getTime("show_time"));

            bookings.add(booking);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return bookings;
}

}
