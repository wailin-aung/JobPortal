package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.*;

import dao.ApplicationDAO;
import dao.CompanyDAO;
import dao.JobDAO;
import dao.JobSeekerDAO;
import databasesetup.DBConnection;
import entities.Application;
import entities.Company;
import entities.Job;
import entities.JobSeeker;
import entities.User;

@WebServlet("/jobs")
public class JobController extends HttpServlet {
    
    private JobDAO jobDAO;
    private CompanyDAO companyDAO;
    private Connection connection;
    private ApplicationDAO applicationDAO;
    
    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            jobDAO = new JobDAO(connection);
            companyDAO = new CompanyDAO(connection);
            applicationDAO = new ApplicationDAO(connection);
        } catch (SQLException e) {
            throw new ServletException("Database connection failed", e);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        
        // Check if user is employer
       
        
        // Check if company exists
        Long companyId = (Long) session.getAttribute("companyId");
        
        
        String mode = request.getParameter("mode");
        if (mode == null || mode.isEmpty()) {
            mode = "listJobs";
        }
        
        try {
            switch(mode) {
                case "listForCompany":
                    listJobsForCompany(request, response, companyId);
                    break;
                case "create":
                    showCreateJobForm(request, response);
                    break;
                case "edit":
                    showEditJobForm(request, response);
                    break;
                case "view":
                    viewJobDetails(request, response);
                    break;
           
                case "delete":
                    showDeleteJobConfirmation(request, response);
                    break;
                case "search":  // ADD THIS
                    searchJobsForJobSeeker(request, response);
                    break;
                default:
                    // Check if there are search parameters
                    if (hasSearchParameters(request)) {
                        searchJobsForJobSeeker(request, response);
                    } else {
                        listJobs(request, response, companyId);
                    }
                    break;
               
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
    
 // ========== JOB SEARCH FOR JOB SEEKER ==========
    private void searchJobsForJobSeeker(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Searching jobs for job seeker");
        
        String keyword = request.getParameter("keyword");
        String location = request.getParameter("location");
        String jobType = request.getParameter("jobType");
        String category = request.getParameter("category");
        String minSalaryStr = request.getParameter("minSalary");
        String sortBy = request.getParameter("sortBy");
        
        Double minSalary = null;
        if (minSalaryStr != null && !minSalaryStr.trim().isEmpty()) {
            try {
                minSalary = Double.parseDouble(minSalaryStr);
            } catch (NumberFormatException e) {
                System.out.println("DEBUG: Invalid minSalary format: " + minSalaryStr);
            }
        }
        
        // Get page number
        int page = 1;
        try {
            page = request.getParameter("page") != null ? 
                   Integer.parseInt(request.getParameter("page")) : 1;
        } catch (NumberFormatException e) {
            System.out.println("DEBUG: Invalid page number, defaulting to 1");
        }
        
        int itemsPerPage = 10; // Number of jobs per page
        int offset = (page - 1) * itemsPerPage;
        
        System.out.println("DEBUG: Search parameters - keyword: " + keyword + 
                          ", location: " + location + 
                          ", jobType: " + jobType + 
                          ", minSalary: " + minSalary +
                          ", sortBy: " + sortBy +
                          ", page: " + page);
        
        // Search jobs with filters
        List<Job> jobList;
        int totalJobs;
        
        if ((keyword == null || keyword.trim().isEmpty()) && 
            (location == null || location.trim().isEmpty()) &&
            (jobType == null || jobType.trim().isEmpty()) &&
            minSalary == null) {
            // No filters, get all jobs
            jobList = jobDAO.getAllJobs();
            totalJobs = jobDAO.getAllJobs().size();
        } else {
            // Apply search with filters
            jobList = jobDAO.searchJobsForJobSeeker(keyword, location, jobType, minSalary, sortBy, offset, itemsPerPage);
            totalJobs = jobDAO.countSearchResults(keyword, location, jobType, minSalary);
        }
        
        // Get recent jobs for stats
        List<Job> recentJobsList = jobDAO.getRecentJobs(5);
        List<Company> companies = companyDAO.getAllCompanies();
        
        // Get counts for filters 
        Map<String, Integer> jobs = new HashMap<>();
        Map<String, Integer> companyCount = new HashMap<>();
        
        companyCount.put("all", companies.size());
        jobs.put("all", jobDAO.getAllJobs().size());
        jobs.put("recent", recentJobsList.size());
        
        // Calculate total pages
        int totalPages = (int) Math.ceil((double) totalJobs / itemsPerPage);
        
        // Set request attributes
        request.setAttribute("jobList", jobList);
        request.setAttribute("jobs", jobs);
        request.setAttribute("companyCount", companyCount);
        request.setAttribute("totalJobs", totalJobs);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        
        System.out.println("DEBUG: Found " + jobList.size() + " jobs, total: " + totalJobs + ", pages: " + totalPages);
        
        request.getRequestDispatcher("/WEB-INF/jobSeeker/jobList.jsp").forward(request, response);
    }
    
    private boolean hasSearchParameters(HttpServletRequest request) {
        return request.getParameter("keyword") != null && !request.getParameter("keyword").isEmpty() ||
               request.getParameter("location") != null && !request.getParameter("location").isEmpty() ||
               request.getParameter("jobType") != null && !request.getParameter("jobType").isEmpty() ||
               request.getParameter("minSalary") != null && !request.getParameter("minSalary").isEmpty();
    }
    private void listJobs(HttpServletRequest request, HttpServletResponse response, Long companyId) throws SQLException, ServletException, IOException {
		// TODO Auto-generated method stub
    	System.out.println("DEBUG: Listing jobs " + "ioej");
        
        List<Job> jobList = jobDAO.getAllJobs();
        List<Company> companies = companyDAO.getAllCompanies();
        List<Job> recentJobsList = jobDAO.getRecentJobs(5);
        
        // Get counts for filters 
        Map<String, Integer> jobs = new HashMap<>();
        Map<String, Integer> companyCount = new HashMap<>();
    
        companyCount.put("all", companies.size());
        jobs.put("all", jobList.size());
        jobs.put("recent", recentJobsList.size());
        
        request.setAttribute("jobList", jobList);
        request.setAttribute("jobs", jobs);
        request.setAttribute("companyCount" , companyCount);
        request.getRequestDispatcher("/WEB-INF/jobSeeker/jobList.jsp").forward(request, response);
	}

	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        
        
        
        // Check if company exists
        Long companyId = (Long) session.getAttribute("companyId");
        
        
        String mode = request.getParameter("mode");
        
        try {
            switch(mode) {
                case "create":
                    createJob(request, response, companyId);
                    break;
                case "update":
                    updateJob(request, response);
                    break;
                case "updateStatus":
                    updateJobStatus(request, response);
                    break;
                case "delete":
                    deleteJob(request, response);
                    break;
                case "search":
                    searchJobs(request, response, companyId);
                    break;
                case "apply":
                	applyJob(request , response);
                	break;
                default:
                    response.sendRedirect("jobs?mode=list");
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
    
	private void applyJob(HttpServletRequest request, HttpServletResponse response) throws IOException, SQLException {
	    HttpSession session = request.getSession();
	    response.setContentType("text/html");
	    PrintWriter out = response.getWriter();
	    
	    System.out.println("DEBUG: Starting applyJob");
	    
	    try {
	        Long jobId = Long.parseLong(request.getParameter("jobId"));
	        
	        // Check if job exists and is open
	        Job job = jobDAO.getJobById(jobId);
	        if (job == null || !"opened".equals(job.getStatus())) {
	            out.print(generateAlertHTML("warning", 
	                "Job Not Available", 
	                "This job is no longer available for applications."));
	            return;
	        }
	        
	        // Get user from session
	        User user = (User) session.getAttribute("user");
	        if (user == null) {
	            out.print(generateAlertHTML("danger", 
	                "Login Required", 
	                "Please login to apply for jobs."));
	            return;
	        }
	        
	        // Get job seeker ID
	        Long jobSeekerId = (Long) session.getAttribute("profileId");
	        
	        // If profileId not in session, try to get from database
	        if (jobSeekerId == null) {
	            JobSeekerDAO jobSeekerDAO = new JobSeekerDAO(connection);
	            JobSeeker jobSeeker = jobSeekerDAO.getJobSeekerByUserId(user.getId());
	            
	            if (jobSeeker != null) {
	                jobSeekerId = jobSeeker.getProfileId();
	                session.setAttribute("profileId", jobSeekerId);
	            } else {
	                out.print(generateAlertHTML("danger", 
	                    "Profile Required", 
	                    "Please complete your profile before applying for jobs."));
	                return;
	            }
	        }
	        
	        // Check if already applied
	        if (applicationDAO.hasAlreadyApplied(jobId, jobSeekerId)) {
	            out.print(generateAlertHTML("info", 
	                "Already Applied", 
	                "You have already applied for this position."));
	            return;
	        }
	        
	        // Create application
	        Application application = new Application();
	        application.setJobId(jobId);
	        application.setJobSeekerId(jobSeekerId);
	        application.setApplyDate(new Timestamp(new Date().getTime()));
	        application.setStatus(Application.Status.Applied);
	        
	        // Save application
	        int applicationId = applicationDAO.createApplication(application);
	        
	        if (applicationId > 0) {
	            // Get company name
	            String companyName = job.getCompanyName();
	            if (companyName == null || companyName.isEmpty()) {
	                Company company = companyDAO.getCompanyById(job.getCompanyId());
	                companyName = company != null ? company.getCompanyName() : "Company";
	            }
	            
	            // Success response
	            out.print(generateSuccessHTML(job, companyName, applicationId));
	        } else {
	            out.print(generateAlertHTML("danger", 
	                "Application Failed", 
	                "Failed to submit your application. Please try again."));
	        }
	        
	    } catch (NumberFormatException e) {
	        out.print(generateAlertHTML("danger", 
	            "Invalid Job", 
	            "Invalid job ID provided."));
	    } catch (Exception e) {
	        e.printStackTrace();
	        out.print(generateAlertHTML("danger", 
	            "Server Error", 
	            "An error occurred: " + e.getMessage()));
	    }
	}

	private String generateAlertHTML(String type, String title, String message) {
	    return "<div class='alert alert-" + type + "'>" +
	           "<div class='d-flex align-items-center'>" +
	           "<div class='me-3'>" +
	           getAlertIcon(type) +
	           "</div>" +
	           "<div>" +
	           "<h5 class='alert-heading mb-1'>" + title + "</h5>" +
	           "<p class='mb-0'>" + message + "</p>" +
	           "</div>" +
	           "</div>" +
	           "</div>";
	}

	private String getAlertIcon(String type) {
	    switch(type) {
	        case "success": return "<i class='fas fa-check-circle fa-2x'></i>";
	        case "danger": return "<i class='fas fa-times-circle fa-2x'></i>";
	        case "warning": return "<i class='fas fa-exclamation-triangle fa-2x'></i>";
	        case "info": return "<i class='fas fa-info-circle fa-2x'></i>";
	        default: return "<i class='fas fa-info-circle fa-2x'></i>";
	    }
	}

	private String generateSuccessHTML(Job job, String companyName, int applicationId) {
	    return "<div class='text-center'>" +
	           "<div class='mb-4'>" +
	           "<i class='fas fa-check-circle fa-4x text-success'></i>" +
	           "</div>" +
	           "<h4 class='mb-4'>Application Submitted Successfully!</h4>" +
	           "<div class='card mb-4'>" +
	           "<div class='card-body text-start'>" +
	           "<h5>" + job.getTitle() + "</h5>" +
	           "<p class='text-muted mb-2'><i class='fas fa-building me-2'></i>" + companyName + "</p>" +
	           "<div class='d-flex gap-2 mb-3 flex-wrap'>" +
	           "<span class='badge bg-primary'><i class='fas fa-briefcase me-1'></i>" + job.getJobType() + "</span>" +
	           "<span class='badge bg-secondary'><i class='fas fa-map-marker-alt me-1'></i>" + job.getLocation() + "</span>" +
	           "<span class='badge bg-success'><i class='fas fa-money-bill-wave me-1'></i>$" + job.getSalary() + "/year</span>" +
	           "</div>" +
	           "<p class='mb-0 small text-muted'><i class='fas fa-clock me-1'></i>Applied on: " + 
	           new SimpleDateFormat("MMM dd, yyyy 'at' hh:mm a").format(new Date()) + "</p>" +
	           "</div>" +
	           "</div>" +
	           "<div class='d-flex gap-2 justify-content-center'>" +
	           "<a href='applications' class='btn btn-outline-primary'>" +
	           "<i class='fas fa-eye me-2'></i>View Applications</a>" +
	           "<button class='btn btn-primary' data-bs-dismiss='modal'>" +
	           "<i class='fas fa-check me-2'></i>Continue Browsing</button>" +
	           "</div>" +
	           "</div>";
	}

	// ========== JOB LISTING ==========
    private void listJobsForCompany(HttpServletRequest request, HttpServletResponse response, Long companyId) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Listing jobs for company ID: " + companyId);
        
        List<Job> jobs = jobDAO.getJobsByCompanyId(companyId);
        
        // Get counts for filters
        Map<String, Integer> jobCounts = new HashMap<>();
        jobCounts.put("all", jobs.size());
        jobCounts.put("active", jobDAO.getJobsByCompanyAndStatus(companyId, "opened").size());
        jobCounts.put("closed", jobDAO.getJobsByCompanyAndStatus(companyId, "closed").size());
        
        request.setAttribute("jobs", jobs);
        request.setAttribute("jobCounts", jobCounts);
        request.getRequestDispatcher("/WEB-INF/employer/jobs.jsp").forward(request, response);
    }
    
    // ========== JOB CREATION ==========
    private void showCreateJobForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("DEBUG: Showing create job form");
        request.setAttribute("isEdit", false);
        request.getRequestDispatcher("/WEB-INF/employer/postJob.jsp").forward(request, response);
    }
    
    private void createJob(HttpServletRequest request, HttpServletResponse response, Long companyId) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Creating new job");
        
        Job job = new Job();
        job.setCompanyId(companyId);
        job.setTitle(request.getParameter("title"));
        job.setDescription(request.getParameter("description"));
        job.setLocation(request.getParameter("location"));
        job.setSalary(Double.parseDouble(request.getParameter("salary")));
        job.setJobType(request.getParameter("jobType"));
        job.setStatus(request.getParameter("status"));
        job.setPostedDate(new Date());
        
        Long jobId = (long) jobDAO.createJob(job);
        
        if (jobId > 0) {
            System.out.println("DEBUG: Job created with ID: " + jobId);
            response.sendRedirect("jobs?mode=list");
        } else {
            System.out.println("ERROR: Failed to create job");
            request.setAttribute("error", "Failed to create job");
            request.setAttribute("isEdit", false);
            request.getRequestDispatcher("/WEB-INF/employer/jobForm.jsp").forward(request, response);
        }
    }
    
    // ========== JOB EDITING ==========
    private void showEditJobForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Showing edit job form");
        
        String jobIdParam = request.getParameter("id");
        if (jobIdParam == null || jobIdParam.isEmpty()) {
            System.out.println("ERROR: No job ID provided");
            response.sendRedirect("jobs?mode=list");
            return;
        }
        
        try {
            Long jobId = Long.parseLong(jobIdParam);
            System.out.println("DEBUG: Editing job ID: " + jobId);
            
            // Get job
            Job job = jobDAO.getJobById(jobId);
            
            if (job == null) {
                System.out.println("ERROR: Job not found");
                response.sendRedirect("jobs?mode=list");
                return;
            }
            
            // Security check - ensure job belongs to company
            HttpSession session = request.getSession(false);
            Long companyId = (Long) session.getAttribute("companyId");
            if (job.getCompanyId() != companyId) {
                System.out.println("ERROR: Job doesn't belong to company");
                response.sendRedirect("jobs?mode=list");
                return;
            }
            
            request.setAttribute("job", job);
            request.setAttribute("isEdit", true);
            request.getRequestDispatcher("/WEB-INF/employer/jobForm.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid job ID format");
            response.sendRedirect("jobs?mode=list");
        }
    }
    
    private void updateJob(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Updating job");
        
        String jobIdParam = request.getParameter("jobId");
        if (jobIdParam == null || jobIdParam.isEmpty()) {
            System.out.println("ERROR: No job ID provided");
            response.sendRedirect("jobs?mode=list");
            return;
        }
        
        try {
            Long jobId = Long.parseLong(jobIdParam);
            System.out.println("DEBUG: Updating job ID: " + jobId);
            
            // Get existing job
            Job job = jobDAO.getJobById(jobId);
            if (job == null) {
                System.out.println("ERROR: Job not found");
                response.sendRedirect("jobs?mode=list");
                return;
            }
            
            // Update job details
            job.setTitle(request.getParameter("title"));
            job.setDescription(request.getParameter("description"));
            job.setLocation(request.getParameter("location"));
            job.setSalary(Double.parseDouble(request.getParameter("salary")));
            job.setJobType(request.getParameter("jobType"));
            job.setStatus(request.getParameter("status"));
            
            boolean updated = jobDAO.updateJob(job);
            
            if (updated) {
                System.out.println("DEBUG: Job updated successfully");
                response.sendRedirect("jobs?mode=list");
            } else {
                System.out.println("ERROR: Failed to update job");
                request.setAttribute("error", "Failed to update job");
                request.setAttribute("job", job);
                request.setAttribute("isEdit", true);
                request.getRequestDispatcher("/WEB-INF/employer/jobForm.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid job ID format");
            response.sendRedirect("jobs?mode=list");
        }
    }
    
    // ========== JOB VIEWING ==========
    private void viewJobDetails(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
    	Long jobId = Long.parseLong(request.getParameter("jobId"));
        Job job = jobDAO.getJobDetails(jobId);
        
        if (job != null) {
            request.setAttribute("job", job);
            request.getRequestDispatcher("/WEB-INF/jobSeeker/job-details.jsp").forward(request, response);
    }
    }
    // ========== JOB STATUS MANAGEMENT ==========
    private void updateJobStatus(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Updating job status");
        
        String jobIdParam = request.getParameter("jobId");
        String status = request.getParameter("status");
        
        if (jobIdParam == null || status == null) {
            System.out.println("ERROR: Missing parameters");
            response.sendRedirect("jobs?mode=list");
            return;
        }
        
        try {
            Long jobId = Long.parseLong(jobIdParam);
            System.out.println("DEBUG: Updating status for job ID: " + jobId + " to: " + status);
            
            boolean updated = jobDAO.updateJobStatus(jobId, status);
            
            if (updated) {
                System.out.println("DEBUG: Job status updated successfully");
            } else {
                System.out.println("ERROR: Failed to update job status");
            }
            
            response.sendRedirect("jobs?mode=list");
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid job ID format");
            response.sendRedirect("jobs?mode=list");
        }
    }
    
    // ========== JOB DELETION ==========
    private void showDeleteJobConfirmation(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Showing delete job confirmation");
        
        String jobIdParam = request.getParameter("id");
        if (jobIdParam == null || jobIdParam.isEmpty()) {
            System.out.println("ERROR: No job ID provided");
            response.sendRedirect("jobs?mode=list");
            return;
        }
        
        try {
            Long jobId = Long.parseLong(jobIdParam);
            System.out.println("DEBUG: Preparing to delete job ID: " + jobId);
            
            // Get job
            Job job = jobDAO.getJobById(jobId);
            
            if (job == null) {
                System.out.println("ERROR: Job not found");
                response.sendRedirect("jobs?mode=list");
                return;
            }
            
            // Security check - ensure job belongs to company
            HttpSession session = request.getSession(false);
            Long companyId = (Long) session.getAttribute("companyId");
            if (job.getCompanyId() != companyId) {
                System.out.println("ERROR: Job doesn't belong to company");
                response.sendRedirect("jobs?mode=list");
                return;
            }
            
            request.setAttribute("job", job);
            request.getRequestDispatcher("/WEB-INF/employer/deleteJob.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid job ID format");
            response.sendRedirect("jobs?mode=list");
        }
    }
    
    private void deleteJob(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Deleting job");
        
        String jobIdParam = request.getParameter("jobId");
        if (jobIdParam == null || jobIdParam.isEmpty()) {
            System.out.println("ERROR: No job ID provided");
            response.sendRedirect("jobs?mode=list");
            return;
        }
        
        try {
            Long jobId = Long.parseLong(jobIdParam);
            System.out.println("DEBUG: Deleting job ID: " + jobId);
            
            boolean deleted = jobDAO.deleteJob(jobId);
            
            if (deleted) {
                System.out.println("DEBUG: Job deleted successfully");
            } else {
                System.out.println("ERROR: Failed to delete job");
                request.setAttribute("error", "Failed to delete job");
                request.getRequestDispatcher("/WEB-INF/employer/deleteJob.jsp").forward(request, response);
                return;
            }
            
            response.sendRedirect("jobs?mode=list");
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid job ID format");
            response.sendRedirect("jobs?mode=list");
        }
    }
    
    // ========== JOB SEARCH ==========
    private void searchJobs(HttpServletRequest request, HttpServletResponse response, Long companyId) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Searching jobs");
        
        String keyword = request.getParameter("keyword");
        String status = request.getParameter("status");
        String jobType = request.getParameter("jobType");
        
        List<Job> jobs;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            System.out.println("DEBUG: Searching with keyword: " + keyword);
            jobs = jobDAO.searchJobs(companyId, keyword);
        } else {
            System.out.println("DEBUG: Getting all jobs for company");
            jobs = jobDAO.getJobsByCompanyId(companyId);
        }
        
        // Apply filters
        if (status != null && !status.isEmpty() && !"all".equals(status)) {
            System.out.println("DEBUG: Filtering by status: " + status);
            jobs = jobs.stream()
                      .filter(job -> status.equals(job.getStatus()))
                      .toList();
        }
        
        if (jobType != null && !jobType.isEmpty() && !"all".equals(jobType)) {
            System.out.println("DEBUG: Filtering by job type: " + jobType);
            jobs = jobs.stream()
                      .filter(job -> jobType.equals(job.getJobType()))
                      .toList();
        }
        
        // Get counts for filters
        Map<String, Integer> jobCounts = new HashMap<>();
        jobCounts.put("all", jobDAO.getJobsByCompanyId(companyId).size());
        jobCounts.put("active", jobDAO.getJobsByCompanyAndStatus(companyId, "opened").size());
        jobCounts.put("closed", jobDAO.getJobsByCompanyAndStatus(companyId, "closed").size());
        
        request.setAttribute("jobs", jobs);
        request.setAttribute("jobCounts", jobCounts);
        request.setAttribute("searchKeyword", keyword);
        request.setAttribute("selectedStatus", status);
        request.setAttribute("selectedJobType", jobType);
        request.getRequestDispatcher("/WEB-INF/employer/jobs.jsp").forward(request, response);
    }
    
    @Override
    public void destroy() {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}