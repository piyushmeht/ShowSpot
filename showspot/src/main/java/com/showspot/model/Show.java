package com.showspot.model;

public class Show {

    private int showId;
    private String showName;
    private String showTime;
    private String showDate;
    private int venueId;
    private String venueName;
    private String artist;

    public int getShowId() { return showId; }
    public void setShowId(int showId) { this.showId = showId; }

    public String getShowName() { return showName; }
    public void setShowName(String showName) { this.showName = showName; }

    public String getShowTime() { return showTime; }
    public void setShowTime(String showTime) { this.showTime = showTime; }

    public String getShowDate() { return showDate; }
    public void setShowDate(String showDate) { this.showDate = showDate; }

    public int getVenueId() { return venueId; }
    public void setVenueId(int venueId) { this.venueId = venueId; }

    public String getVenueName() { return venueName; }
    public void setVenueName(String venueName) { this.venueName = venueName; }

    public String getArtist() { return artist; }
    public void setArtist(String artist) { this.artist = artist; }
}
