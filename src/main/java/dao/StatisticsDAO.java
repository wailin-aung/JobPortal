package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import databasesetup.DBConnection;
import entities.User;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class StatisticsDAO {
    
    // Get total user count
    public int getTotalUsers() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM users";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    // Get active job count
    public int getActiveJobsCount() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM jobs WHERE status = 'opened'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    // Get total applications count
    public int getTotalApplications() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM applications";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    // Get total companies count
    public int getTotalCompanies() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM companies";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    // Get job seeker count
    public int getJobSeekerCount() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM users WHERE role = 'JOBSEEKER'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    // Get employer count
    public int getEmployerCount() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM users WHERE role = 'EMPLOYER'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    // Get recent users (last N)
    public List<User> getRecentUsers(int limit) throws SQLException {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY created_at DESC LIMIT ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, limit);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                User user = new entities.User(
                    rs.getLong("userId"),
                    rs.getString("username"),
                    rs.getString("fullName"),
                    rs.getString("password"),
                    rs.getString("email"),
                    User.Role.valueOf(rs.getString("role")),
                    rs.getTimestamp("created_at")
                );
                users.add(user);
            }
        }
        return users;
    }
    
    // Get application trend (last 30 days)
    public Map<String, Object> getApplicationTrend() throws SQLException {
        Map<String, Object> trend = new HashMap<>();
        List<String> dates = new ArrayList<>();
        List<Integer> counts = new ArrayList<>();
        
        String sql = """
            SELECT DATE(applyDate) as apply_date, COUNT(*) as count 
            FROM applications 
            WHERE applyDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
            GROUP BY DATE(applyDate)
            ORDER BY apply_date
            """;
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                dates.add(rs.getDate("apply_date").toString());
                counts.add(rs.getInt("count"));
            }
        }
        
        trend.put("dates", dates);
        trend.put("counts", counts);
        return trend;
    }
    
    // Calculate percentage changes (you can implement these)
    public int getUserChangePercent() throws SQLException {
        // Get current month count
        String sqlCurrent = """
            SELECT COUNT(*) as count FROM users 
            WHERE MONTH(created_at) = MONTH(CURDATE()) 
            AND YEAR(created_at) = YEAR(CURDATE())
            """;
        
        // Get previous month count
        String sqlPrevious = """
            SELECT COUNT(*) as count FROM users 
            WHERE MONTH(created_at) = MONTH(DATE_SUB(CURDATE(), INTERVAL 1 MONTH))
            AND YEAR(created_at) = YEAR(DATE_SUB(CURDATE(), INTERVAL 1 MONTH))
            """;
        
        try (Connection conn = DBConnection.getConnection()) {
            int currentCount = 0;
            int previousCount = 0;
            
            try (PreparedStatement pstmt = conn.prepareStatement(sqlCurrent);
                 ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) currentCount = rs.getInt("count");
            }
            
            try (PreparedStatement pstmt = conn.prepareStatement(sqlPrevious);
                 ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) previousCount = rs.getInt("count");
            }
            
            if (previousCount == 0) return 0;
            return ((currentCount - previousCount) * 100) / previousCount;
        }
    }
}