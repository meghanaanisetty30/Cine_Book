
package com.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dao.MovieDAO;
import com.model.Movie;
import com.util.DBConnection;

public class MovieDAOImpl implements MovieDAO {

    @Override
    public boolean addMovie(Movie movie) {

        String sql = "INSERT INTO movies (movie_name, genre, language, duration, release_date) VALUES (?, ?, ?, ?, ?)";
                 
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, movie.getMovieName());
            ps.setString(2, movie.getGenre());
            ps.setString(3, movie.getLanguage());
            ps.setInt(4, movie.getDuration());
            ps.setDate(5, movie.getReleaseDate());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public List<Movie> getAllMovies() {

        List<Movie> movies = new ArrayList<>();

        String sql = "SELECT * FROM movies";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Movie movie = new Movie();

                movie.setMovieId(rs.getInt("movie_id"));
                movie.setMovieName(rs.getString("movie_name"));
                movie.setGenre(rs.getString("genre"));
                movie.setLanguage(rs.getString("language"));
                movie.setDuration(rs.getInt("duration"));
                movie.setReleaseDate(rs.getDate("release_date"));

                movies.add(movie);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return movies;
    }

    @Override
    public Movie getMovieById(int movieId) {

        String sql = "SELECT * FROM movies WHERE movie_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, movieId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Movie movie = new Movie();

                    movie.setMovieId(rs.getInt("movie_id"));
                    movie.setMovieName(rs.getString("movie_name"));
                    movie.setGenre(rs.getString("genre"));
                    movie.setLanguage(rs.getString("language"));
                    movie.setDuration(rs.getInt("duration"));
                    movie.setReleaseDate(rs.getDate("release_date"));

                    return movie;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public boolean updateMovie(Movie movie) {

        String sql = "UPDATE movies SET movie_name = ?, genre = ?, "
                   + "language = ?, duration = ?, release_date = ? "
                   + "WHERE movie_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, movie.getMovieName());
            ps.setString(2, movie.getGenre());
            ps.setString(3, movie.getLanguage());
            ps.setInt(4, movie.getDuration());
            ps.setDate(5, movie.getReleaseDate());
            ps.setInt(6, movie.getMovieId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean deleteMovie(int movieId) {

        String sql = "DELETE FROM movies WHERE movie_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, movieId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
