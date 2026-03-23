package com.moviebooking.model;

import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

public class Show {
    private int showId;
    private int movieId;
    private int theatreId;
    private Date showDate;
    private Time showTime;
    private double basePrice;
    private int availableSeats;
    private boolean isActive;
    private Timestamp createdAt;

    // Joined fields
    private String movieTitle;
    private String theatreName;
    private String theatreCity;

    public Show() {}

    public int getShowId() { return showId; }
    public void setShowId(int showId) { this.showId = showId; }
    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }
    public int getTheatreId() { return theatreId; }
    public void setTheatreId(int theatreId) { this.theatreId = theatreId; }
    public Date getShowDate() { return showDate; }
    public void setShowDate(Date showDate) { this.showDate = showDate; }
    public Time getShowTime() { return showTime; }
    public void setShowTime(Time showTime) { this.showTime = showTime; }
    public double getBasePrice() { return basePrice; }
    public void setBasePrice(double basePrice) { this.basePrice = basePrice; }
    public int getAvailableSeats() { return availableSeats; }
    public void setAvailableSeats(int availableSeats) { this.availableSeats = availableSeats; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public String getMovieTitle() { return movieTitle; }
    public void setMovieTitle(String movieTitle) { this.movieTitle = movieTitle; }
    public String getTheatreName() { return theatreName; }
    public void setTheatreName(String theatreName) { this.theatreName = theatreName; }
    public String getTheatreCity() { return theatreCity; }
    public void setTheatreCity(String theatreCity) { this.theatreCity = theatreCity; }

    public String getFormattedTime() {
        if (showTime == null) return "";
        int h = showTime.toLocalTime().getHour();
        int m = showTime.toLocalTime().getMinute();
        String ampm = h >= 12 ? "PM" : "AM";
        h = h % 12;
        if (h == 0) h = 12;
        return String.format("%d:%02d %s", h, m, ampm);
    }
}
