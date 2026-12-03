
package com.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dao.TheatreDAO;
import com.model.Theatre;
import com.util.DBConnection;

public class TheatreDAOImpl implements TheatreDAO {

    // Add Theatre
    @Override
    public boolean addTheatre(Theatre theatre) {

        String sql = "INSERT INTO theatres (theatre_name, location, total_seats) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, theatre.getTheatreName());
            ps.setString(2, theatre.getLocation());
            ps.setInt(3, theatre.getTotalSeats());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }


    // Get All Theatres
    @Override
    public List<Theatre> getAllTheatres() {

        List<Theatre> theatres = new ArrayList<>();

        String sql = "SELECT * FROM theatres";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Theatre theatre = new Theatre();

                theatre.setTheatreId(rs.getInt("theatre_id"));
                theatre.setTheatreName(rs.getString("theatre_name"));
                theatre.setLocation(rs.getString("location"));
                theatre.setTotalSeats(rs.getInt("total_seats"));

                theatres.add(theatre);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return theatres;
    }


    // Get Theatre By ID
    @Override
    public Theatre getTheatreById(int theatreId) {

        Theatre theatre = null;

        String sql = "SELECT * FROM theatres WHERE theatre_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, theatreId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    theatre = new Theatre();

                    theatre.setTheatreId(rs.getInt("theatre_id"));
                    theatre.setTheatreName(rs.getString("theatre_name"));
                    theatre.setLocation(rs.getString("location"));
                    theatre.setTotalSeats(rs.getInt("total_seats"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return theatre;
    }


    // Update Theatre
    @Override
    public boolean updateTheatre(Theatre theatre) {

        String sql = "UPDATE theatres SET theatre_name = ?, location = ?, total_seats = ? WHERE theatre_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, theatre.getTheatreName());
            ps.setString(2, theatre.getLocation());
            ps.setInt(3, theatre.getTotalSeats());
            ps.setInt(4, theatre.getTheatreId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }


    // Delete Theatre
    @Override
    public boolean deleteTheatre(int theatreId) {

        String sql = "DELETE FROM theatres WHERE theatre_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, theatreId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
