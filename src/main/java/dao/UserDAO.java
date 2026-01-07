package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import databasesetup.DBConnection;
import entities.User;
import entities.User.Role;

public class UserDAO {
//	private Connection connection;
//	
//	
//	public UserDAO(Connection connection) {
//        this.connection = connection;
    
	
	public boolean saveUser(User user) {
        String sql = "INSERT INTO users (username,fullName,password,email,role,created_at) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection connection = DBConnection.getConnection();
        	PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getFullName());
            stmt.setString(3, user.getPsw());
            stmt.setString(4, user.getEmail());
            stmt.setString(5, user.getRole().name());
            stmt.setTimestamp(6, new Timestamp(System.currentTimeMillis())); // created_at
            return stmt.executeUpdate()>0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
	}
	
	public User findByUsername(String userName) throws SQLException {
		Connection connection = DBConnection.getConnection();
		String sql = "select * from users where lower(username) like ?";
		PreparedStatement stmt = connection.prepareStatement(sql);
		stmt.setString(1, userName.toLowerCase());
		ResultSet rs = stmt.executeQuery();
		if (rs.next()) {
			return new User(
					rs.getLong("userId"),
					rs.getString("username"),
					rs.getString("fullName"),
					rs.getString("password"),
					rs.getString("email"),
					Role.valueOf(rs.getString("role"))
					);
		}
		return null;
		
	}

	public User getUserById(Long userId) throws SQLException {
	    String sql = "SELECT * FROM users WHERE userId = ?";
	    try (Connection connection = DBConnection.getConnection();
	         PreparedStatement stmt = connection.prepareStatement(sql)) {
	        stmt.setLong(1, userId);
	        ResultSet rs = stmt.executeQuery();
	        if (rs.next()) {
	            return new User(
	                rs.getLong("userId"),
	                rs.getString("username"),
	                rs.getString("fullName"),
	                rs.getString("password"),
	                rs.getString("email"),
	                Role.valueOf(rs.getString("role")),
	                rs.getTimestamp("created_at")
	            );
	        }
	    }
	    return null;
	}

	public boolean deleteUser(Long userId) throws SQLException {
	    String sql = "DELETE FROM users WHERE userId = ?";
	    try (Connection connection = DBConnection.getConnection();
	         PreparedStatement stmt = connection.prepareStatement(sql)) {
	        stmt.setLong(1, userId);
	        return stmt.executeUpdate() > 0;
	        }
	    }

	public User findByEmail(String email) throws SQLException {
		// TODO Auto-generated method stub
		Connection connection = DBConnection.getConnection();
		String sql = "select * from users where lower(email) like ?";
		PreparedStatement stmt = connection.prepareStatement(sql);
		stmt.setString(1, email.toLowerCase());
		ResultSet rs = stmt.executeQuery();
		if (rs.next()) {
			return new User(
					rs.getLong("userId"),
					rs.getString("username"),
					rs.getString("fullName"),
					rs.getString("password"),
					rs.getString("email"),
					Role.valueOf(rs.getString("role"))
					);
		}
		return null;
	}
	
	 public List<User> getAllUsers() throws SQLException {
	        List<User> users = new ArrayList<>();
			Connection connection = DBConnection.getConnection();
	        String sql = "SELECT * FROM users";
	        try (Statement stmt = connection.createStatement()) {
	            ResultSet rs = stmt.executeQuery(sql);
	            while (rs.next()) {
	                users.add(new User(
	                    rs.getLong("userId"),
	                    rs.getString("username"),
	                    rs.getString("fullName"),
	                    rs.getString("password"),
	                    rs.getString("email"),
	                    Role.valueOf(rs.getString("role")),
	                    rs.getTimestamp("created_at")
	                ));
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return users;
	    }
	 
	 public List<User> findByRole(String role) throws SQLException {
		 List<User> users = new ArrayList<>();
	        String sql = "SELECT * FROM users WHERE role = ?";
			Connection connection = DBConnection.getConnection();
			PreparedStatement stmt = connection.prepareStatement(sql);
			stmt.setString(1, role);
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				users.add(new User(
	                    rs.getLong("userId"),
	                    rs.getString("username"),
	                    rs.getString("fullName"),
	                    rs.getString("password"),
	                    rs.getString("email"),
	                    Role.valueOf(rs.getString("role")),
	                    rs.getTimestamp("created_at")
	                ));
			}
	            
	            
	        
			return users;	
	    }
	 
	 public Map<String, Integer> getUserDistribution() throws SQLException {
	        Map<String, Integer> distribution = new LinkedHashMap<>();
	        String sql = "SELECT role, COUNT(*) as count FROM users GROUP BY role";
	        
	        try (Connection connection = DBConnection.getConnection();
	             PreparedStatement stmt = connection.prepareStatement(sql);
	             ResultSet rs = stmt.executeQuery()) {
	            
	            while (rs.next()) {
	                distribution.put(rs.getString("role"), rs.getInt("count"));
	            }
	        }
	        return distribution;
	    }
	 
	 public Map<String, Object> getMonthlyRegistrationTrend(int year) throws SQLException {
		    Map<String, Object> chartData = new HashMap<>();
		    List<String> months = Arrays.asList("Jan", "Feb", "Mar", "Apr", "May", "Jun", 
		                                      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec");
		    
		    // Initialize arrays with zeros
		    int[] jobSeekerData = new int[12];
		    int[] employerData = new int[12];
		    
		    // Updated SQL to match your enum values (JOBSEEKER, not JOB_SEEKER)
		    String sql = """
		        SELECT 
		            MONTH(created_at) as month_num,
		            SUM(CASE WHEN role = 'JOBSEEKER' THEN 1 ELSE 0 END) as job_seekers,
		            SUM(CASE WHEN role = 'EMPLOYER' THEN 1 ELSE 0 END) as employers
		        FROM users 
		        WHERE YEAR(created_at) = ?
		        GROUP BY MONTH(created_at)
		        ORDER BY month_num
		        """;
		    
		    try (Connection connection = DBConnection.getConnection();
		         PreparedStatement stmt = connection.prepareStatement(sql)) {
		        
		        stmt.setInt(1, year);
		        ResultSet rs = stmt.executeQuery();
		        
		        while (rs.next()) {
		            int monthIndex = rs.getInt("month_num") - 1; // Convert to 0-based index
		            jobSeekerData[monthIndex] = rs.getInt("job_seekers");
		            employerData[monthIndex] = rs.getInt("employers");
		        }
		    }
		    
		    chartData.put("months", months);
		    chartData.put("jobSeekerData", jobSeekerData);
		    chartData.put("employerData", employerData);
		    
		    return chartData;
		}
	 
	 public Map<String, Object> getMonthlyRegistrationTrendWithNames() throws SQLException {
		    Map<String, Object> chartData = new HashMap<>();
		    List<String> monthNames = new ArrayList<>();
		    List<Integer> jobSeekerData = new ArrayList<>();
		    List<Integer> employerData = new ArrayList<>();
		    
		    // Updated SQL to match your enum values
		    String sql = """
		        SELECT 
		            DATE_FORMAT(created_at, '%b') as month_name,
		            MONTH(created_at) as month_num,
		            SUM(CASE WHEN role = 'JOBSEEKER' THEN 1 ELSE 0 END) as job_seekers,
		            SUM(CASE WHEN role = 'EMPLOYER' THEN 1 ELSE 0 END) as employers
		        FROM users 
		        WHERE YEAR(created_at) = YEAR(CURDATE())
		        GROUP BY DATE_FORMAT(created_at, '%Y-%m'), month_name, month_num
		        ORDER BY month_num
		        """;
		    
		    try (Connection connection = DBConnection.getConnection();
		         PreparedStatement stmt = connection.prepareStatement(sql);
		         ResultSet rs = stmt.executeQuery()) {
		        
		        while (rs.next()) {
		            monthNames.add(rs.getString("month_name"));
		            jobSeekerData.add(rs.getInt("job_seekers"));
		            employerData.add(rs.getInt("employers"));
		        }
		    }
		    
		    chartData.put("months", monthNames);
		    chartData.put("jobSeekerData", jobSeekerData);
		    chartData.put("employerData", employerData);
		    
		    return chartData;
		}
	 
	 public List<Integer> getAvailableYears() throws SQLException {
	        List<Integer> years = new ArrayList<>();
	        String sql = "SELECT DISTINCT YEAR(created_at) as year FROM users ORDER BY year DESC";
	        
	        try (Connection connection = DBConnection.getConnection();
	             PreparedStatement stmt = connection.prepareStatement(sql);
	             ResultSet rs = stmt.executeQuery()) {
	            
	            while (rs.next()) {
	                years.add(rs.getInt("year"));
	            }
	        }
	        return years;
	    }
	 
	
}
