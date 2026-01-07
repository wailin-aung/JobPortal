package dao;

import entities.WorkExperience;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import databasesetup.DBConnection;

public class WorkExperienceDAO {
	private Connection connection;
	
	public WorkExperienceDAO(Connection connection) {
        this.connection = connection;
    }
    
    public Long createWorkExperience(WorkExperience experience) {
        String sql = "INSERT INTO work_experience (job_seeker_id, job_title, company_name, company_location, " +
                    "employment_type, start_date, end_date, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setLong(1, experience.getJobSeekerId());
            pstmt.setString(2, experience.getJobTitle());
            pstmt.setString(3, experience.getCompanyName());
            pstmt.setString(4, experience.getCompanyLocation());
            pstmt.setString(5, experience.getEmploymentType());
            pstmt.setDate(6, new java.sql.Date(experience.getStartDate().getTime()));
            pstmt.setDate(7, experience.getEndDate() != null ? 
                new java.sql.Date(experience.getEndDate().getTime()) : null);
            pstmt.setString(8, experience.getDescription());
            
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
    
    public List<WorkExperience> getExperiencesByJobSeekerId(Long jobSeekerId) {
        List<WorkExperience> experiences = new ArrayList<>();
        String sql = "SELECT * FROM work_experience WHERE job_seeker_id = ? ORDER BY start_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setLong(1, jobSeekerId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                WorkExperience experience = new WorkExperience();
                experience.setId(rs.getLong("id"));
                experience.setJobSeekerId(rs.getLong("job_seeker_id"));
                experience.setJobTitle(rs.getString("job_title"));
                experience.setCompanyName(rs.getString("company_name"));
                experience.setCompanyLocation(rs.getString("company_location"));
                experience.setEmploymentType(rs.getString("employment_type"));
                experience.setStartDate(rs.getDate("start_date"));
                experience.setEndDate(rs.getDate("end_date"));
                experience.setDescription(rs.getString("description"));
                experience.setCreatedAt(rs.getDate("created_at"));
                experiences.add(experience);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return experiences;
    }
    
    public boolean deleteExperience(Long experienceId) {
        String sql = "DELETE FROM work_experience WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setLong(1, experienceId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean updateExperience(WorkExperience experience) {
        String sql = "UPDATE work_experience SET job_title = ?, company_name = ?, company_location = ?, " +
                    "employment_type = ?, start_date = ?, end_date = ?, description = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, experience.getJobTitle());
            pstmt.setString(2, experience.getCompanyName());
            pstmt.setString(3, experience.getCompanyLocation());
            pstmt.setString(4, experience.getEmploymentType());
            pstmt.setDate(5, new java.sql.Date(experience.getStartDate().getTime()));
            pstmt.setDate(6, experience.getEndDate() != null ? 
                new java.sql.Date(experience.getEndDate().getTime()) : null);
            pstmt.setString(7, experience.getDescription());
            pstmt.setLong(8, experience.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}