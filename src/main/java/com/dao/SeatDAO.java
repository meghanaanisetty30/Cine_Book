package com.dao;

import java.util.List;

public interface SeatDAO {
	 List<String> getBookedSeats(int showId);
}
