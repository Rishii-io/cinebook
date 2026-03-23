package com.moviebooking.model;

public class Seat {
    private int seatId;
    private int showId;
    private String seatRow;
    private int seatNumber;
    private String seatType; // REGULAR, PREMIUM, VIP
    private double price;
    private boolean isBooked;

    public Seat() {}

    public int getSeatId() { return seatId; }
    public void setSeatId(int seatId) { this.seatId = seatId; }
    public int getShowId() { return showId; }
    public void setShowId(int showId) { this.showId = showId; }
    public String getSeatRow() { return seatRow; }
    public void setSeatRow(String seatRow) { this.seatRow = seatRow; }
    public int getSeatNumber() { return seatNumber; }
    public void setSeatNumber(int seatNumber) { this.seatNumber = seatNumber; }
    public String getSeatType() { return seatType; }
    public void setSeatType(String seatType) { this.seatType = seatType; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public boolean isBooked() { return isBooked; }
    public void setBooked(boolean booked) { isBooked = booked; }

    public String getSeatLabel() {
        return seatRow + seatNumber;
    }
}
