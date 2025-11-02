package com.wasteapp;

import java.sql.Timestamp;

public class WasteBin {
    private int id;
    private String location;
    private double capacity;
    private double currentLevel;
    private String status;
    private Timestamp lastUpdated;
    
    public WasteBin() {}
    
    public WasteBin(int id, String location, double capacity, double currentLevel, String status, Timestamp lastUpdated) {
        this.id = id;
        this.location = location;
        this.capacity = capacity;
        this.currentLevel = currentLevel;
        this.status = status;
        this.lastUpdated = lastUpdated;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    
    public double getCapacity() { return capacity; }
    public void setCapacity(double capacity) { this.capacity = capacity; }
    
    public double getCurrentLevel() { return currentLevel; }
    public void setCurrentLevel(double currentLevel) { this.currentLevel = currentLevel; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public Timestamp getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(Timestamp lastUpdated) { this.lastUpdated = lastUpdated; }
    
    public double getFillPercentage() {
        return (currentLevel / capacity) * 100;
    }
}
