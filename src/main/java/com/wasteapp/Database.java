package com.wasteapp;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class Database {
    private static final String URL = "jdbc:mysql://localhost:3306/waste_management";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "12345678";
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found", e);
        }
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
    
    public static List<WasteBin> getAllBins() {
        List<WasteBin> bins = new ArrayList<>();
        String sql = "SELECT * FROM waste_bins ORDER BY last_updated DESC";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                WasteBin bin = new WasteBin(
                    rs.getInt("id"),
                    rs.getString("location"),
                    rs.getDouble("capacity"),
                    rs.getDouble("current_level"),
                    rs.getString("status"),
                    rs.getTimestamp("last_updated")
                );
                bins.add(bin);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bins;
    }
    
    public static boolean updateBinLevel(int binId, double newLevel) {
        String status = getStatusFromLevel(newLevel);
        String sql = "UPDATE waste_bins SET current_level = ?, status = ?, last_updated = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setDouble(1, newLevel);
            stmt.setString(2, status);
            stmt.setInt(3, binId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private static String getStatusFromLevel(double level) {
        if (level >= 95) return "OVERFLOW";
        else if (level >= 80) return "FULL";
        else if (level >= 20) return "PARTIAL";
        else return "EMPTY";
    }
}
