package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;
import java.util.Map;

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

@WebServlet("/applications")
public class ApplicationController extends HttpServlet {
    private JobSeekerDAO jobSeekerDAO;
    private ApplicationDAO applicationDAO;
    private JobDAO jobDAO;
    private CompanyDAO companyDAO;
    private Connection connection;
    
    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            applicationDAO = new ApplicationDAO(connection);
            jobSeekerDAO = new JobSeekerDAO(connection);
            companyDAO = new CompanyDAO(connection);
            jobDAO = new JobDAO(connection);
        } catch (SQLException e) {
            throw new ServletException("Database connection failed", e);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        JobSeeker jobSeeker = jobSeekerDAO.getJobSeekerByUserId(user.getId());
        Long jobSeekerId = jobSeeker.getProfileId();
        
        if (jobSeekerId == null) {
            response.sendRedirect("profile");
            return;
        }
        
        String mode = request.getParameter("mode");
        String statusFilter = request.getParameter("status");
        
        try {
            if (mode == null || mode.isEmpty()) {
                listApplications(request, response, jobSeekerId, statusFilter);
            } else {
                switch(mode) {
                    case "view":
                        viewApplication(request, response, jobSeekerId);
                        break;
                    case "withdraw":
                        withdrawApplication(request, response, jobSeekerId);
                        break;
                    default:
                        listApplications(request, response, jobSeekerId, statusFilter);
                        break;
                }
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
    
 // In ApplicationController, update the listApplications method:
    private void listApplications(HttpServletRequest request, HttpServletResponse response, 
                                  Long jobSeekerId, String statusFilter) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: listApplications called with jobSeekerId: " + jobSeekerId);
        System.out.println("DEBUG: statusFilter: " + statusFilter);
        
        // Print table structure for debugging
        applicationDAO.printTableStructure();
        
        // Get applications based on filter
        List<Application> applications;
        if (statusFilter == null || statusFilter.isEmpty() || "all".equals(statusFilter)) {
            applications = applicationDAO.getApplicationsByJobSeekerId(jobSeekerId);
        } else {
            applications = applicationDAO.getApplicationsByJobSeekerIdAndStatus(jobSeekerId, statusFilter);
        }
        
        System.out.println("DEBUG: Retrieved " + applications.size() + " applications");
        
        // Get counts for stats
        int totalCount = applicationDAO.getApplicationCountByJobSeeker(jobSeekerId);
        int pendingCount = applicationDAO.getApplicationCountByJobSeekerAndStatus(jobSeekerId, "Applied");
        int reviewedCount = applicationDAO.getApplicationCountByJobSeekerAndStatus(jobSeekerId, "Reviewed");
        int interviewCount = applicationDAO.getApplicationCountByJobSeekerAndStatus(jobSeekerId, "Interview");
        int acceptedCount = applicationDAO.getApplicationCountByJobSeekerAndStatus(jobSeekerId, "Accepted");
        int rejectedCount = applicationDAO.getApplicationCountByJobSeekerAndStatus(jobSeekerId, "Rejected");
        
        System.out.println("DEBUG: Counts - Total: " + totalCount + ", Pending: " + pendingCount);
        
        // Set request attributes
        request.setAttribute("applications", applications);
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("pendingCount", pendingCount);
        request.setAttribute("reviewedCount", reviewedCount);
        request.setAttribute("interviewCount", interviewCount);
        request.setAttribute("acceptedCount", acceptedCount);
        request.setAttribute("rejectedCount", rejectedCount);
        request.setAttribute("statusFilter", statusFilter != null ? statusFilter : "all");
        
        request.getRequestDispatcher("/WEB-INF/jobSeeker/myApplications.jsp").forward(request, response);
    }
    
    private void viewApplication(HttpServletRequest request, HttpServletResponse response, Long jobSeekerId) 
            throws ServletException, IOException, SQLException {
        
        try {
            HttpSession session = request.getSession();

            Long applicationId = Long.parseLong(request.getParameter("id"));
            System.out.println("DEBUG: Viewing application ID: " + applicationId);
            
            // Get application with job details
            Application application = applicationDAO.getApplicationWithJobDetails(applicationId);
            
            if (application == null) {
                System.out.println("DEBUG: Application not found");
                session.setAttribute("errorMessage", "Application not found.");
                response.sendRedirect("applications");
                return;
            }
            
            // Security check - ensure application belongs to job seeker
            if (application.getJobSeekerId()!=(jobSeekerId)) {
                System.out.println("DEBUG: Security check failed - application doesn't belong to user");
                session.setAttribute("errorMessage", "Access denied.");
                response.sendRedirect("applications");
                return;
            }
            
            // Get job details
            Job job = jobDAO.getJobById(application.getJobId());
            if (job == null) {
                System.out.println("DEBUG: Job not found for application");
                session.setAttribute("errorMessage", "Job details not found.");
                response.sendRedirect("applications");
                return;
            }
            
            // Get company details
            Company company = companyDAO.getCompanyById(job.getCompanyId());
            if (company == null) {
                System.out.println("DEBUG: Company not found for job");
                // Create a minimal company object if not found
                company = new Company();
                company.setCompanyName(application.getCompanyName() != null ? 
                    application.getCompanyName() : "Unknown Company");
            }
            
            // Get job seeker details
            Map<String, Object> jobSeekerDetails = applicationDAO.getJobseekerDetails(jobSeekerId);
            
            // Calculate days since application
            long daysSince = 0;
            if (application.getApplyDate() != null) {
                daysSince = (new Date().getTime() - application.getApplyDate().getTime()) / (1000 * 60 * 60 * 24);
            }
            
            // Set request attributes
            request.setAttribute("application", application);
            request.setAttribute("job", job);
            request.setAttribute("company", company);
            request.setAttribute("jobSeekerDetails", jobSeekerDetails);
            request.setAttribute("daysSince", daysSince);
            
            System.out.println("DEBUG: Forwarding to application details page");
            request.getRequestDispatcher("/WEB-INF/jobSeeker/applicationDetails.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            System.out.println("DEBUG: Invalid application ID format");
            response.sendRedirect("applications");
        }}
    
    private void withdrawApplication(HttpServletRequest request, HttpServletResponse response, Long jobSeekerId) 
            throws ServletException, IOException, SQLException {
    	HttpSession session = request.getSession();
        try {
            Long applicationId = Long.parseLong(request.getParameter("id"));
            Application application = applicationDAO.getApplicationById(applicationId);
            
            // Security check
            if (application == null || application.getJobSeekerId()!=(jobSeekerId)) {
                response.sendRedirect("applications");
                return;
            }
            
            // Only allow withdrawal if status is Applied or Reviewed
            if ("Applied".equals(application.getStatus()) || "Reviewed".equals(application.getStatus())) {
                boolean withdrawn = applicationDAO.updateApplicationStatus(applicationId, "Withdrawn");
                if (withdrawn) {
                    session.setAttribute("successMessage", "Application withdrawn successfully");
                } else {
                    session.setAttribute("errorMessage", "Failed to withdraw application");
                }
            } else {
                session.setAttribute("errorMessage", "Cannot withdraw application in current status");
            }
            
            response.sendRedirect("applications");
            
        } catch (NumberFormatException e) {
            response.sendRedirect("applications");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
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