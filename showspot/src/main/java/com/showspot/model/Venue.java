package com.showspot.model;

public class Venue {

    private int venueId;
    private String venueName;
    private int totalRows;
    private int seatsPerRow;
    private int totalCapacity;

    // 🔹 Default Constructor
    public Venue() {
    }

    // 🔹 Parameterized Constructor
    public Venue(int venueId, String venueName, int totalRows, int seatsPerRow, int totalCapacity) {
        this.venueId = venueId;
        this.venueName = venueName;
        this.totalRows = totalRows;
        this.seatsPerRow = seatsPerRow;
        this.totalCapacity = totalCapacity;
    }

    // 🔹 Getters and Setters

    public int getVenueId() {
        return venueId;
    }

    public void setVenueId(int venueId) {
        this.venueId = venueId;
    }

    public String getVenueName() {
        return venueName;
    }

    public void setVenueName(String venueName) {
        this.venueName = venueName;
    }

    public int getTotalRows() {
        return totalRows;
    }

    public void setTotalRows(int totalRows) {
        this.totalRows = totalRows;
    }

    public int getSeatsPerRow() {
        return seatsPerRow;
    }

    public void setSeatsPerRow(int seatsPerRow) {
        this.seatsPerRow = seatsPerRow;
    }

    public int getTotalCapacity() {
        return totalCapacity;
    }

    public void setTotalCapacity(int totalCapacity) {
        this.totalCapacity = totalCapacity;
    }

    // 🔹 Important: This makes ComboBox show venue name
    @Override
    public String toString() {
        return venueName;
    }
}
