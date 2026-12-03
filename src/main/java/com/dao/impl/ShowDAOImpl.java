
package com.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dao.ShowDAO;
import com.model.Show;
import com.util.DBConnection;

public class ShowDAOImpl implements ShowDAO {

    // Add Show
    @Override
    public boolean addShow(Show show) {

        String sql = "INSERT INTO shows "
                   + "(movie_id, theatre_id, show_date, show_time, ticket_price) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, show.getMovieId());
            ps.setInt(2, show.getTheatreId());
            ps.setDate(3, show.getShowDate());
            ps.setTime(4, show.getShowTime());
            ps.setDouble(5, show.getTicketPrice());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Get All Shows

@Override
public List<Show> getAllShows() {

    List<Show> shows = new ArrayList<>();

    String sql = "SELECT s.*, m.movie_name, t.theatre_name "
               + "FROM shows s "
               + "JOIN movies m ON s.movie_id = m.movie_id "
               + "JOIN theatres t ON s.theatre_id = t.theatre_id";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            Show show = new Show();

            show.setShowId(rs.getInt("show_id"));
            show.setMovieId(rs.getInt("movie_id"));
            show.setTheatreId(rs.getInt("theatre_id"));
            show.setShowDate(rs.getDate("show_date"));
            show.setShowTime(rs.getTime("show_time"));
            show.setTicketPrice(rs.getDouble("ticket_price"));

            // Getting movie and theatre names
            show.setMovieName(rs.getString("movie_name"));
            show.setTheatreName(rs.getString("theatre_name"));

            shows.add(show);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return shows;
}


    // Get Show By ID
    @Override
    public Show getShowById(int showId) {

        String sql = "SELECT * FROM shows WHERE show_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, showId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Show show = new Show();

                    show.setShowId(rs.getInt("show_id"));
                    show.setMovieId(rs.getInt("movie_id"));
                    show.setTheatreId(rs.getInt("theatre_id"));
                    show.setShowDate(rs.getDate("show_date"));
                    show.setShowTime(rs.getTime("show_time"));
                    show.setTicketPrice(rs.getDouble("ticket_price"));

                    return show;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // Update Show
    @Override
    public boolean updateShow(Show show) {

        String sql = "UPDATE shows SET movie_id = ?, theatre_id = ?, "
                   + "show_date = ?, show_time = ?, ticket_price = ? "
                   + "WHERE show_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, show.getMovieId());
            ps.setInt(2, show.getTheatreId());
            ps.setDate(3, show.getShowDate());
            ps.setTime(4, show.getShowTime());
            ps.setDouble(5, show.getTicketPrice());
            ps.setInt(6, show.getShowId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete Show
    @Override
    public boolean deleteShow(int showId) {

        String sql = "DELETE FROM shows WHERE show_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, showId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
    @Override
    public List<Show> getShowsByMovieId(int movieId) {

        List<Show> shows = new ArrayList<>();

        String sql = "SELECT s.*, m.movie_name, t.theatre_name "
                   + "FROM shows s "
                   + "JOIN movies m ON s.movie_id = m.movie_id "
                   + "JOIN theatres t ON s.theatre_id = t.theatre_id "
                   + "WHERE s.movie_id = ? "
                   + "ORDER BY s.show_date, s.show_time";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, movieId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Show show = new Show();

                    show.setShowId(rs.getInt("show_id"));
                    show.setMovieId(rs.getInt("movie_id"));
                    show.setTheatreId(rs.getInt("theatre_id"));
                    show.setShowDate(rs.getDate("show_date"));
                    show.setShowTime(rs.getTime("show_time"));
                    show.setTicketPrice(rs.getDouble("ticket_price"));

                    show.setMovieName(rs.getString("movie_name"));
                    show.setTheatreName(rs.getString("theatre_name"));

                    shows.add(show);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return shows;
    }
}
