package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import entities.Application;
import entities.Application.Status;

public class ApplicationDAO {
    private Connection connection;
    
    public ApplicationDAO(Connection connection) {
        this.connection = connection;
    }
    
    // Get application by ID
    public Application getApplicationById(long applicationId) throws SQLException {
        String sql = "SELECT * FROM applications WHERE applicationId = ?";
        Application application = null;
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, applicationId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                application = extractApplicationFromResultSet(rs);
            }
        }
        return application;
    }
    
    // Get all applications for a job
    public List<Application> getApplicationsByJobId(long id) throws SQLException {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT * FROM applications WHERE jobId = ? ORDER BY applyDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, id);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                applications.add(extractApplicationFromResultSet(rs));
            }
        }
        return applications;
    }
    
    // Get all applications for a company (through jobs)
    public List<Application> getApplicationsByCompanyId(Long companyId) throws SQLException {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.* FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "WHERE j.companyId = ? " +
                     "ORDER BY a.applyDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                applications.add(extractApplicationFromResultSet(rs));
            }
        }
        return applications;
    }
    
    // Get applications by status for a company
    public List<Application> getApplicationsByCompanyAndStatus(Long companyId, String status) throws SQLException {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.* FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "WHERE j.companyId = ? AND a.status = ? " +
                     "ORDER BY a.applyDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            stmt.setString(2, status);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                applications.add(extractApplicationFromResultSet(rs));
            }
        }
        return applications;
    }
    
    // Create new application
    public int createApplication(Application application) throws SQLException {
        String sql = "INSERT INTO applications (jobId, jobseekerId, applyDate, status) " +
                     "VALUES (?, ?, ?, ?)";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setLong(1, application.getJobId());
            stmt.setLong(2, application.getJobSeekerId());
            stmt.setTimestamp(3, new Timestamp(application.getApplyDate().getTime())); // Changed to Timestamp
            stmt.setString(4, application.getStatus().name());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1); // Return generated applicationId
                }
            }
            return -1;
        }
    }
    
    // Check if user already applied for a job
    public boolean hasAlreadyApplied(Long jobId, Long jobseekerId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM applications " +
                     "WHERE jobId = ? AND jobseekerId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobId);
            stmt.setLong(2, jobseekerId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("count") > 0;
            }
            return false;
        }
    }
    
    // Update application status
    public boolean updateApplicationStatus(Long applicationId, String status) throws SQLException {
        String sql = "UPDATE applications SET status = ? WHERE applicationId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setLong(2, applicationId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Update application
    public boolean updateApplication(Application application) throws SQLException {
        String sql = "UPDATE applications SET jobId = ?, jobseekerId = ?, " +
                     "applyDate = ?, status = ? WHERE applicationId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, application.getJobId());
            stmt.setLong(2, application.getJobSeekerId());
            stmt.setTimestamp(3, new Timestamp(application.getApplyDate().getTime())); // Changed to Timestamp
            stmt.setString(4, application.getStatus().name());
            stmt.setLong(5, application.getApplicationId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Delete application
    public boolean deleteApplication(Long applicationId) throws SQLException {
        String sql = "DELETE FROM applications WHERE applicationId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, applicationId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Get count of applications by status for a company
    public int getApplicationsCountByStatus(Long companyId, String status) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "WHERE j.companyId = ? AND a.status = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            stmt.setString(2, status);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            return 0;
        }
    }
    
    // Get total applications count for a company
    public int getTotalApplicationsCount(Long companyId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "WHERE j.companyId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            return 0;
        }
    }
    
    // Get applications by job seeker ID with job details - FIXED SQL
    public List<Application> getApplicationsByJobSeekerId(Long jobSeekerId) throws SQLException {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, j.title as job_title, j.companyId, c.companyName " + // Added space
                     "FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "LEFT JOIN companies c ON j.companyId = c.companyId " + // Changed companies to company
                     "WHERE a.jobseekerId = ? " + // Changed jobSeekerId to jobseekerId (match your column name)
                     "ORDER BY a.applyDate DESC";
        
        System.out.println("DEBUG: Executing SQL: " + sql);
        System.out.println("DEBUG: jobSeekerId parameter: " + jobSeekerId);
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobSeekerId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    applications.add(mapResultSetToApplication(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("DEBUG: SQL Error in getApplicationsByJobSeekerId: " + e.getMessage());
            throw e;
        }
        return applications;
    }
    
    // Get applications by job seeker ID and status - FIXED SQL
    public List<Application> getApplicationsByJobSeekerIdAndStatus(Long jobSeekerId, String status) 
            throws SQLException {
        List<Application> applications = new ArrayList<>();
        String sql = "SELECT a.*, j.title as job_title, j.companyId, c.companyName " + // Added space
                     "FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "LEFT JOIN companies c ON j.companyId = c.companyId " + // Changed companies to company
                     "WHERE a.jobseekerId = ? AND a.status = ? " + // Changed jobSeekerId to jobseekerId
                     "ORDER BY a.applyDate DESC";
        
        System.out.println("DEBUG: Executing SQL: " + sql);
        System.out.println("DEBUG: jobSeekerId: " + jobSeekerId + ", status: " + status);
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobSeekerId);
            stmt.setString(2, status);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    applications.add(mapResultSetToApplication(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("DEBUG: SQL Error in getApplicationsByJobSeekerIdAndStatus: " + e.getMessage());
            throw e;
        }
        return applications;
    }
    
    // Get application by ID with job details - FIXED SQL
    public Application getApplicationWithJobDetails(Long applicationId) throws SQLException {
        String sql = "SELECT a.*, j.title as job_title, j.companyId, j.description, " +
                     "j.location, j.salary, j.jobType, c.companyName " +
                     "FROM applications a " +
                     "JOIN jobs j ON a.jobId = j.jobId " +
                     "LEFT JOIN companies c ON j.companyId = c.companyId " + // Changed companies to company
                     "WHERE a.applicationId = ?";
        
        System.out.println("DEBUG: Executing SQL for getApplicationWithJobDetails: " + sql);
        System.out.println("DEBUG: applicationId: " + applicationId);
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, applicationId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToApplication(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("DEBUG: SQL Error in getApplicationWithJobDetails: " + e.getMessage());
            throw e;
        }
        return null;
    }
    
    // Get count methods - FIXED column name
    public int getApplicationCountByJobSeeker(Long jobSeekerId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM applications WHERE jobseekerId = ?"; // Changed jobSeekerId to jobseekerId
        return getCount(sql, jobSeekerId);
    }
    
    public int getApplicationCountByJobSeekerAndStatus(Long jobSeekerId, String status) throws SQLException {
        String sql = "SELECT COUNT(*) FROM applications WHERE jobseekerId = ? AND status = ?"; // Fixed column name
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobSeekerId);
            stmt.setString(2, status);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    private int getCount(String sql, Long jobSeekerId) throws SQLException {
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobSeekerId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    // Get jobseeker details for application
    public Map<String, Object> getJobseekerDetails(Long jobseekerId) throws SQLException {
        Map<String, Object> result = new HashMap<>();
        String sql = "SELECT u.userId, u.fullName, u.email, " +
                     " js.skills " +
                     "FROM users u " +
                     "LEFT JOIN job_seeker js ON u.userId = js.user_id " +
                     "WHERE u.userId = ? AND u.role = 'JOBSEEKER'"; // Fixed table name and added resume path
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobseekerId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                result.put("fullName", rs.getString("fullName"));
                result.put("email", rs.getString("email"));
                result.put("skills", rs.getString("skills"));
            }
        }
        return result;
    }
    
    // Map ResultSet to Application object with job details
    private Application mapResultSetToApplication(ResultSet rs) throws SQLException {
        Application application = new Application();
        application.setApplicationId(rs.getLong("applicationId"));
        application.setJobId(rs.getLong("jobId"));
        application.setJobSeekerId(rs.getLong("jobseekerId")); // Match your column name
        application.setApplyDate(rs.getTimestamp("applyDate"));
        
        // Handle status conversion safely
        String statusStr = rs.getString("status");
        if (statusStr != null) {
            try {
                application.setStatus(Application.Status.valueOf(statusStr));
            } catch (IllegalArgumentException e) {
                System.err.println("DEBUG: Invalid status value: " + statusStr);
                application.setStatus(Application.Status.Applied); // Default
            }
        }
        
        // Additional job details
        application.setJobTitle(rs.getString("job_title"));
        application.setCompanyName(rs.getString("companyName"));
        
        return application;
    }
    
    // Helper method to extract Application from ResultSet (for simple queries)
    private Application extractApplicationFromResultSet(ResultSet rs) throws SQLException {
        Application application = new Application();
        application.setApplicationId(rs.getLong("applicationId"));
        application.setJobId(rs.getLong("jobId"));
        application.setJobSeekerId(rs.getLong("jobseekerId")); // Match your column name
        application.setApplyDate(rs.getTimestamp("applyDate"));
        
        String statusStr = rs.getString("status");
        if (statusStr != null) {
            try {
                application.setStatus(Application.Status.valueOf(statusStr));
            } catch (IllegalArgumentException e) {
                application.setStatus(Application.Status.Applied);
            }
        }
        
        return application;
    }
    
    // Additional helper method for debugging
    public void printTableStructure() throws SQLException {
        String[] tables = {"applications", "jobs", "companies", "job_seeker", "users"};
        
        for (String table : tables) {
            System.out.println("\nDEBUG: Structure of table '" + table + "':");
            try {
                DatabaseMetaData metaData = connection.getMetaData();
                ResultSet columns = metaData.getColumns(null, null, table, "%");
                while (columns.next()) {
                    String columnName = columns.getString("COLUMN_NAME");
                    String columnType = columns.getString("TYPE_NAME");
                    int columnSize = columns.getInt("COLUMN_SIZE");
                    System.out.println("  " + columnName + " (" + columnType + "(" + columnSize + "))");
                }
                columns.close();
            } catch (SQLException e) {
                System.err.println("DEBUG: Could not get structure for table '" + table + "': " + e.getMessage());
            }
        }
    }
}