package dao;

import entities.JobSeeker;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import databasesetup.DBConnection;

public class JobSeekerDAO {
	
private Connection connection;
	
	public JobSeekerDAO(Connection connection) {
        this.connection = connection;
    }
    
    public Long createJobSeeker(JobSeeker jobSeeker) {
        String sql = "INSERT INTO job_seeker (user_id, full_name, skills, profile_photo, email) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setLong(1, jobSeeker.getUserId());
            pstmt.setString(2, jobSeeker.getFullName());
            pstmt.setString(3, jobSeeker.getSkills());
            pstmt.setString(4, jobSeeker.getProfilePhoto());
            pstmt.setString(5, jobSeeker.getEmail());
            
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
    
    public JobSeeker getJobSeekerById(Long profileId) {
        String sql = "SELECT * FROM job_seeker WHERE profile_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setLong(1, profileId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                JobSeeker jobSeeker = new JobSeeker();
                jobSeeker.setProfileId(rs.getLong("profile_id"));
                jobSeeker.setUserId(rs.getLong("user_id"));
                jobSeeker.setFullName(rs.getString("full_name"));
                jobSeeker.setSkills(rs.getString("skills"));
                jobSeeker.setProfilePhoto(rs.getString("profile_photo"));
                jobSeeker.setEmail(rs.getString("email"));
                return jobSeeker;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public JobSeeker getJobSeekerByUserId(Long userId) {
        String sql = "SELECT * FROM job_seeker WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setLong(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                JobSeeker jobSeeker = new JobSeeker();
                jobSeeker.setProfileId(rs.getLong("profile_id"));
                jobSeeker.setUserId(rs.getLong("user_id"));
                jobSeeker.setFullName(rs.getString("full_name"));
                jobSeeker.setSkills(rs.getString("skills"));
                jobSeeker.setProfilePhoto(rs.getString("profile_photo"));
                jobSeeker.setEmail(rs.getString("email"));
                return jobSeeker;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean updateJobSeeker(JobSeeker jobSeeker) {
        String sql = "UPDATE job_seeker SET full_name = ?, skills = ?, profile_photo = ?, email = ? WHERE profile_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, jobSeeker.getFullName());
            pstmt.setString(2, jobSeeker.getSkills());
            pstmt.setString(3, jobSeeker.getProfilePhoto());
            pstmt.setString(4, jobSeeker.getEmail());
            pstmt.setLong(5, jobSeeker.getProfileId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean deleteJobSeeker(Long profileId) {
        String sql = "DELETE FROM job_seeker WHERE profile_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setLong(1, profileId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public List<JobSeeker> getAllJobSeekers() {
        List<JobSeeker> jobSeekers = new ArrayList<>();
        String sql = "SELECT * FROM job_seeker ORDER BY full_name";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                JobSeeker jobSeeker = new JobSeeker();
                jobSeeker.setProfileId(rs.getLong("profile_id"));
                jobSeeker.setUserId(rs.getLong("user_id"));
                jobSeeker.setFullName(rs.getString("full_name"));
                jobSeeker.setSkills(rs.getString("skills"));
                jobSeeker.setProfilePhoto(rs.getString("profile_photo"));
                jobSeeker.setEmail(rs.getString("email"));
                jobSeekers.add(jobSeeker);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return jobSeekers;
    }
}