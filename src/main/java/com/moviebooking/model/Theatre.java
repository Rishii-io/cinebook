package com.moviebooking.model;

public class Theatre {
    private int theatreId;
    private String name;
    private String location;
    private String city;
    private int totalSeats;
    private boolean isActive;

    public Theatre() {}

    public int getTheatreId() { return theatreId; }
    public void setTheatreId(int theatreId) { this.theatreId = theatreId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
}
