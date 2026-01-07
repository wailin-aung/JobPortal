package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import databasesetup.DBConnection;
import entities.Job;
import entities.User;
import entities.User.Role;


public class JobDAO {
    private Connection connection;
    
    public JobDAO(Connection connection) {
        this.connection = connection;
    }
    
    // Get job by ID
    public Job getJobById(Long jobId) throws SQLException {
        String sql = "SELECT * FROM jobs WHERE jobId = ?";
        Job job = null;
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                job = extractJobFromResultSet(rs);
            }
        }
        return job;
    }
    
    public List<Job> getAllJobs() throws SQLException {
        List<Job> jobs = new ArrayList<>();
		Connection connection = DBConnection.getConnection();
        String sql = "SELECT * FROM jobs";
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            while (rs.next()) {
                jobs.add(extractJobFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return jobs;
    }
    
    public List<Job> getJobsByCompany(Long companyId) throws SQLException {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT j.*, c.companyName " +
                     "FROM jobs j " +
                     "LEFT JOIN company c ON j.companyId = c.companyId " +
                     "WHERE j.companyId = ? " +
                     "ORDER BY j.postedDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Job job = new Job();
                job.setJobId(rs.getLong("jobId"));
                job.setCompanyId(rs.getLong("companyId"));
                job.setTitle(rs.getString("title"));
                job.setDescription(rs.getString("description"));
                job.setLocation(rs.getString("location"));
                job.setSalary(rs.getDouble("salary"));
                job.setPostedDate(rs.getDate("postedDate"));
                job.setStatus(rs.getString("status"));
                job.setJobType(rs.getString("jobType"));
                job.setCompanyName(rs.getString("companyName")); // Set company name
                
                jobs.add(job);
            }
        }
        return jobs;
    }
    
    
    public List<Job> getRecentJobs(int limit) throws SQLException {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT * FROM jobs ORDER BY postedDate DESC LIMIT ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, limit);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                jobs.add(extractJobFromResultSet(rs));
            }
        }
        return jobs;
    }
    
    // Get all jobs for a company
    public List<Job> getJobsByCompanyId(Long companyId) throws SQLException {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT * FROM jobs WHERE companyId = ? ORDER BY postedDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                jobs.add(extractJobFromResultSet(rs));
            }
        }
        return jobs;
    }
    
    // Get jobs by status for a company
    public List<Job> getJobsByCompanyAndStatus(Long companyId, String status) throws SQLException {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT * FROM jobs WHERE companyId = ? AND status = ? ORDER BY postedDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            stmt.setString(2, status);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                jobs.add(extractJobFromResultSet(rs));
            }
        }
        return jobs;
    }
    
    // Create new job
    public int createJob(Job job) throws SQLException {
        String sql = "INSERT INTO jobs (companyId, title, description, location, salary, " +
                     "postedDate, status, jobType) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setLong(1, job.getCompanyId());
            stmt.setString(2, job.getTitle());
            stmt.setString(3, job.getDescription());
            stmt.setString(4, job.getLocation());
            stmt.setDouble(5, job.getSalary());
            stmt.setDate(6, new java.sql.Date(job.getPostedDate().getTime()));
            stmt.setString(7, job.getStatus());
            stmt.setString(8, job.getJobType());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1); // Return generated jobId
                }
            }
            return -1;
        }
    }
    
    // Update job
    public boolean updateJob(Job job) throws SQLException {
        String sql = "UPDATE jobs SET title = ?, description = ?, location = ?, salary = ?, " +
                     "status = ?, jobType = ? WHERE jobId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, job.getTitle());
            stmt.setString(2, job.getDescription());
            stmt.setString(3, job.getLocation());
            stmt.setDouble(4, job.getSalary());
            stmt.setString(5, job.getStatus());
            stmt.setString(6, job.getJobType());
            stmt.setLong(7, job.getJobId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Update job status only
    public boolean updateJobStatus(Long jobId, String status) throws SQLException {
        String sql = "UPDATE jobs SET status = ? WHERE jobId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setLong(2, jobId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Delete job
    public boolean deleteJob(Long jobId) throws SQLException {
        String sql = "DELETE FROM jobs WHERE jobId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Search jobs for company
    public List<Job> searchJobs(Long companyId, String keyword) throws SQLException {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT * FROM jobs WHERE companyId = ? AND " +
                     "(title LIKE ? OR description LIKE ? OR location LIKE ?) " +
                     "ORDER BY postedDate DESC";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            String searchPattern = "%" + keyword + "%";
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            stmt.setString(4, searchPattern);
            
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                jobs.add(extractJobFromResultSet(rs));
            }
        }
        return jobs;
    }
    
    // Get count of active jobs for a company
    public int getActiveJobsCount(Long companyId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM jobs WHERE companyId = ? AND status = 'opened'";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("count");
            }
            return 0;
        }
    }
    
    public List<Job> searchJobsWithFilters(String keyword, String location, String category, 
            String jobType, String minSalary, String sortBy,
            int offset, int limit) throws SQLException {
	List<Job> jobs = new ArrayList<>();
	
	StringBuilder sql = new StringBuilder(
	"SELECT j.*, c.company_name FROM jobs j " +
	"LEFT JOIN companies c ON j.company_id = c.company_id " +
	"WHERE j.status = 'opened' "
	);
	
	List<Object> params = new ArrayList<>();
	
	// Apply filters
	if (keyword != null && !keyword.trim().isEmpty()) {
	sql.append("AND (j.title LIKE ? OR j.description LIKE ? OR c.company_name LIKE ?) ");
	String searchPattern = "%" + keyword + "%";
	params.add(searchPattern);
	params.add(searchPattern);
	params.add(searchPattern);
	}
	
	if (location != null && !location.trim().isEmpty()) {
	sql.append("AND j.location LIKE ? ");
	params.add("%" + location + "%");
	}
	
	if (category != null && !category.trim().isEmpty()) {
	sql.append("AND j.category = ? ");
	params.add(category);
	}
	
	if (jobType != null && !jobType.trim().isEmpty()) {
	sql.append("AND j.job_type = ? ");
	params.add(jobType);
	}
	
	if (minSalary != null && !minSalary.trim().isEmpty()) {
	sql.append("AND j.salary >= ? ");
	params.add(Double.parseDouble(minSalary));
	}
	
	// Apply sorting
	switch (sortBy) {
	case "salaryDesc":
	sql.append("ORDER BY j.salary DESC ");
	break;
	case "salaryAsc":
	sql.append("ORDER BY j.salary ASC ");
	break;
	case "date":
	default:
	sql.append("ORDER BY j.posted_date DESC ");
	break;
	}
	
	// Add pagination
	sql.append("LIMIT ? OFFSET ?");
	params.add(limit);
	params.add(offset);
	
	try (PreparedStatement stmt = connection.prepareStatement(sql.toString())) {
	for (int i = 0; i < params.size(); i++) {
	stmt.setObject(i + 1, params.get(i));
	}
	
	ResultSet rs = stmt.executeQuery();
	while (rs.next()) {
	jobs.add(extractJobFromResultSet(rs));
	}
	}
	return jobs;
}
    
    public List<String> getAllCategories() throws SQLException {
        List<String> categories = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM jobs WHERE category IS NOT NULL ORDER BY category";
        
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                categories.add(rs.getString("category"));
            }
        }
        return categories;
    }
    
    public List<Job> searchJobsForJobSeeker(String keyword, String location, String jobType, 
            Double minSalary, String sortBy, int offset, int limit) 
            throws SQLException {

				StringBuilder sql = new StringBuilder(
				"SELECT j.*, c.companyName FROM jobs j " +
				"LEFT JOIN companies c ON j.companyId = c.companyId " +
				"WHERE j.status = 'opened' "
				);
				
				List<Object> params = new ArrayList<>();
				
				if (keyword != null && !keyword.trim().isEmpty()) {
				sql.append(" AND (j.title LIKE ? OR j.description LIKE ?) ");
				String searchTerm = "%" + keyword + "%";
				params.add(searchTerm);
				params.add(searchTerm);
				}
				
				if (location != null && !location.trim().isEmpty()) {
				sql.append(" AND j.location LIKE ? ");
				params.add("%" + location + "%");
				}
				
				if (jobType != null && !jobType.trim().isEmpty()) {
				sql.append(" AND j.job_type = ? ");
				params.add(jobType);
				}
				
				if (minSalary != null) {
				sql.append(" AND j.salary >= ? ");
				params.add(minSalary);
				}
				
				// Add sorting
				if (sortBy != null && !sortBy.trim().isEmpty()) {
				switch(sortBy) {
				case "salaryDesc":
				sql.append(" ORDER BY j.salary DESC ");
				break;
				case "salaryAsc":
				sql.append(" ORDER BY j.salary ASC ");
				break;
				case "date":
				default:
				sql.append(" ORDER BY j.postedDate DESC ");
				break;
				}
				} else {
				sql.append(" ORDER BY j.postedDate DESC ");
				}
				
				// Add pagination
				sql.append(" LIMIT ? OFFSET ? ");
				params.add(limit);
				params.add(offset);
				
				try (PreparedStatement stmt = connection.prepareStatement(sql.toString())) {
				for (int i = 0; i < params.size(); i++) {
				stmt.setObject(i + 1, params.get(i));
				}
				
				ResultSet rs = stmt.executeQuery();
				List<Job> jobs = new ArrayList<>();
				while (rs.next()) {
				jobs.add(mapResultSetToJob(rs));
				}
				return jobs;
				}
				}
				
				public int countSearchResults(String keyword, String location, String jobType, Double minSalary) 
				   throws SQLException {
				
				StringBuilder sql = new StringBuilder(
				"SELECT COUNT(*) FROM jobs j WHERE j.status = 'opened' "
				);
				
				List<Object> params = new ArrayList<>();
				
				if (keyword != null && !keyword.trim().isEmpty()) {
				sql.append(" AND (j.title LIKE ? OR j.description LIKE ?) ");
				String searchTerm = "%" + keyword + "%";
				params.add(searchTerm);
				params.add(searchTerm);
				}
				
				if (location != null && !location.trim().isEmpty()) {
				sql.append(" AND j.location LIKE ? ");
				params.add("%" + location + "%");
				}
				
				if (jobType != null && !jobType.trim().isEmpty()) {
				sql.append(" AND j.job_type = ? ");
				params.add(jobType);
				}
				
				if (minSalary != null) {
				sql.append(" AND j.salary >= ? ");
				params.add(minSalary);
				}
				
				try (PreparedStatement stmt = connection.prepareStatement(sql.toString())) {
				for (int i = 0; i < params.size(); i++) {
				stmt.setObject(i + 1, params.get(i));
				}
				
				ResultSet rs = stmt.executeQuery();
				if (rs.next()) {
				return rs.getInt(1);
				}
				return 0;
				}
				}
    
				private Job mapResultSetToJob(ResultSet rs) throws SQLException {
			        Job job = new Job();
			        
			        job.setJobId(rs.getLong("jobId"));
			        job.setCompanyId(rs.getLong("companyId"));
			        job.setTitle(rs.getString("title"));
			        job.setDescription(rs.getString("description"));
			        job.setLocation(rs.getString("location"));
			        job.setSalary(rs.getDouble("salary"));
			        job.setJobType(rs.getString("jobType"));
			        job.setStatus(rs.getString("status"));
			        job.setPostedDate(rs.getDate("postedDate"));
			        
			        // Try to get company_name if it exists in the result set (from JOIN)
			        try {
			            job.setCompanyName(rs.getString("companyName"));
			        } catch (SQLException e) {
			            // Column doesn't exist in this query, it's okay
			        }
			        
			        return job;
			    }
    public Job getJobDetails(Long jobId) throws SQLException {
        String sql = "SELECT j.*, c.companyName, c.address ,c.contact,c.industry " +
                    "FROM jobs j LEFT JOIN companies c ON j.companyid = c.companyId " +
                    "WHERE j.jobId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, jobId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Job job = extractJobFromResultSet(rs);
                // Set company details if available
                job.setCompanyName(rs.getString("companyName"));
                return job;
            }
        }
        return null;
    }
    
    // Helper method to extract Job from ResultSet
    private Job extractJobFromResultSet(ResultSet rs) throws SQLException {
        return new Job(
            rs.getLong("jobId"),
            rs.getLong("companyId"),
            rs.getString("title"),
            rs.getString("description"),
            rs.getString("location"),
            rs.getDouble("salary"),
            rs.getDate("postedDate"),
            rs.getString("status"),
            rs.getString("jobType")
        );
    }

	
}