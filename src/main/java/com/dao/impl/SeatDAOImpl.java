
package com.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dao.SeatDAO;
import com.util.DBConnection;

public class SeatDAOImpl implements SeatDAO {

    @Override
    public List<String> getBookedSeats(int showId) {

        List<String> bookedSeats = new ArrayList<>();

        String sql = "SELECT seat_number FROM bookings "
                   + "WHERE show_id = ? AND status = 'BOOKED'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, showId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    bookedSeats.add(rs.getString("seat_number"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bookedSeats;
    }
}
