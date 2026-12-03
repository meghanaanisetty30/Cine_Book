package com.dao;

import java.util.List;

import com.model.Show;

public interface ShowDAO {

	  // Add Show
    boolean addShow(Show show);

    // Get All Shows
    List<Show> getAllShows();

    // Get Show By ID
    Show getShowById(int showId);

    // Update Show
    boolean updateShow(Show show);

    // Delete Show
    boolean deleteShow(int showId);
    List<Show> getShowsByMovieId(int movieId);
}
