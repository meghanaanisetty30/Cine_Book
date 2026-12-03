package com.dao;

import java.util.List;

import com.model.Movie;

public interface MovieDAO {

	 boolean addMovie(Movie movie);

	    List<Movie> getAllMovies();

	    Movie getMovieById(int movieId);

	    boolean updateMovie(Movie movie);

	    boolean deleteMovie(int movieId);
}
