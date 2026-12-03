
package com.dao;

import java.util.List;
import com.model.Theatre;

public interface TheatreDAO {

    boolean addTheatre(Theatre theatre);

    List<Theatre> getAllTheatres();

    Theatre getTheatreById(int theatreId);

    boolean updateTheatre(Theatre theatre);

    boolean deleteTheatre(int theatreId);
}
