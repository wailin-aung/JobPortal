package dao;

import entities.JobPreferences;
import java.math.BigDecimal;
import java.sql.*;
import java.util.Arrays;
import java.util.List;

import databasesetup.DBConnection;

public class JobPreferencesDAO {
	
private Connection connection;
	
	public JobPreferencesDAO(Connection connection) {
		// TODO Auto-generated constructor stub
		this.connection = connection;
	}
        
    
    
    public Long createJobPreferences(JobPreferences preferences) {
        String sql = "INSERT INTO job_preferences (job_seeker_id, job_title, industry, employment_type, " +
                    "min_salary, max_salary) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            String employmentTypes = preferences.getEmploymentType() != null ? 
                String.join(",", preferences.getEmploymentType()) : "";
            
            pstmt.setLong(1, preferences.getJobSeekerId());
            pstmt.setString(2, preferences.getJobTitle());
            pstmt.setString(3, preferences.getIndustry());
            pstmt.setString(4, employmentTypes);
            pstmt.setBigDecimal(5, preferences.getMinSalary());
            pstmt.setBigDecimal(6, preferences.getMaxSalary());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getLong(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public JobPreferences getPreferencesByJobSeekerId(Long jobSeekerId) {
        String sql = "SELECT * FROM job_preferences WHERE job_seeker_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setLong(1, jobSeekerId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                JobPreferences preferences = new JobPreferences();
                preferences.setId(rs.getLong("id"));
                preferences.setJobSeekerId(rs.getLong("job_seeker_id"));
                preferences.setJobTitle(rs.getString("job_title"));
                preferences.setIndustry(rs.getString("industry"));
                
                String empTypes = rs.getString("employment_type");
                if (empTypes != null && !empTypes.isEmpty()) {
                    preferences.setEmploymentType(Arrays.asList(empTypes.split(",")));
                }
                
                preferences.setMinSalary(rs.getBigDecimal("min_salary"));
                preferences.setMaxSalary(rs.getBigDecimal("max_salary"));
                return preferences;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean updateJobPreferences(JobPreferences preferences) {
        String sql = "UPDATE job_preferences SET job_title = ?, industry = ?, employment_type = ?, " +
                    "min_salary = ?, max_salary = ? WHERE job_seeker_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String employmentTypes = preferences.getEmploymentType() != null ? 
                String.join(",", preferences.getEmploymentType()) : "";
            
            pstmt.setString(1, preferences.getJobTitle());
            pstmt.setString(2, preferences.getIndustry());
            pstmt.setString(3, employmentTypes);
            pstmt.setBigDecimal(4, preferences.getMinSalary());
            pstmt.setBigDecimal(5, preferences.getMaxSalary());
            pstmt.setLong(6, preferences.getJobSeekerId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}