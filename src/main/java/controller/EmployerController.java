package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.*;

import dao.ApplicationDAO;
import dao.CompanyDAO;
import dao.JobDAO;
import dao.JobPreferencesDAO;
import dao.JobSeekerDAO;
import dao.WorkExperienceDAO;
import databasesetup.DBConnection;
import entities.Application;
import entities.Company;
import entities.Job;
import entities.JobPreferences;
import entities.JobSeeker;
import entities.User;
import entities.WorkExperience;

@WebServlet("/employer")
public class EmployerController extends HttpServlet {
    
    private CompanyDAO companyDAO;
    private ApplicationDAO applicationDAO;
    private JobSeekerDAO jobSeekerDAO;
    private WorkExperienceDAO experienceDAO;
    private JobPreferencesDAO preferenceDAO;
    private Connection connection;
    
    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            companyDAO = new CompanyDAO(connection);
            applicationDAO = new ApplicationDAO(connection);
            jobSeekerDAO = new JobSeekerDAO(connection);
            experienceDAO = new WorkExperienceDAO(connection);
            preferenceDAO = new JobPreferencesDAO(connection);
        } catch (SQLException e) {
            throw new ServletException("Database connection failed", e);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        
        // Check if user is logged in
        if (session == null || user == null) {
            System.out.println("DEBUG: User not logged in, redirecting to login");
            response.sendRedirect("login.jsp");
            return;
        }
        
        Long id = user.getId();
        String userType = user.getRole().name();
        
        // Check if user is employer
        if (!"EMPLOYER".equals(userType)) {
            System.out.println("DEBUG: User is not employer, access denied");
            response.sendRedirect("login.jsp");
            return;
        }
        
        System.out.println("DEBUG: User ID from session: " + id);
        
        // Check if company profile exists
        Company company = null;
        try {
            company = companyDAO.getCompanyByUserId(id);
            System.out.println("DEBUG: Company found: " + (company != null));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        // If no company exists, redirect to profile creation
        String mode = request.getParameter("mode");
        if (company == null && !"profile".equals(mode) && !"createProfile".equals(mode)) {
            System.out.println("DEBUG: No company profile, redirecting to profile creation");
            response.sendRedirect("employer?mode=profile");
            return;
        }
        
        // If company exists, store companyId in session
        if (company != null) {
            session.setAttribute("companyId", company.getCompanyId());
            session.setAttribute("companyName", company.getCompanyName());
        }
        
        Long companyId = (Long) session.getAttribute("companyId");
        System.out.println("DEBUG: Company ID: " + companyId);
        
        if (mode == null || mode.isEmpty()) {
            mode = "dashboard";
        }
        
        try {
            switch(mode) {
                case "dashboard":
                    showDashboard(request, response, companyId);
                    break;
                case "profile":
                    showProfile(request, response, id, company);
                    break;
                case "applications":
                    listApplications(request, response, companyId);
                    break;
                case "applicationDetails":
                    viewApplicationDetails(request, response);
                    break;
                default:
                    showDashboard(request, response, companyId);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        
        if (session == null || user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String mode = request.getParameter("mode");
        Long id = user.getId();
        
        try {
            switch(mode) {
                case "createProfile":
                    createCompanyProfile(request, response, id);
                    break;
                case "updateProfile":
                    updateProfile(request, response);
                    break;
                case "updateApplicationStatus":
                    updateApplicationStatus(request, response);
                    break;
                default:
                    response.sendRedirect("employer?mode=dashboard");
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
    
    // ========== DASHBOARD ==========
    private void showDashboard(HttpServletRequest request, HttpServletResponse response, Long companyId) 
            throws ServletException, IOException, SQLException {
        
        if (companyId == null) {
            response.sendRedirect("employer?mode=profile");
            return;
        }
        
        // Need JobDAO for dashboard stats
        JobDAO jobDAO = new JobDAO(connection);
        
        Map<String, Integer> stats = new HashMap<>();
        stats.put("activeJobs", jobDAO.getActiveJobsCount(companyId));
        stats.put("totalApplications", applicationDAO.getTotalApplicationsCount(companyId));
        stats.put("pendingApplications", applicationDAO.getApplicationsCountByStatus(companyId, "applied"));
        
        // Get recent jobs
        List<Job> recentJobs = jobDAO.getJobsByCompanyId(companyId);
        if (recentJobs.size() > 5) {
            recentJobs = recentJobs.subList(0, 5);
        }
        
        // Get recent applications
        List<Application> recentApplications = applicationDAO.getApplicationsByCompanyId(companyId);
        if (recentApplications.size() > 5) {
            recentApplications = recentApplications.subList(0, 5);
        }
        
        request.setAttribute("stats", stats);
        request.setAttribute("recentJobs", recentJobs);
        request.setAttribute("recentApplications", recentApplications);
        request.getRequestDispatcher("/WEB-INF/employer/dashboard.jsp").forward(request, response);
    }
    
    // ========== PROFILE MANAGEMENT ==========
    private void showProfile(HttpServletRequest request, HttpServletResponse response, Long userId, Company existingCompany) 
            throws ServletException, IOException {
        
        if (existingCompany == null) {
            // Show create profile form
            request.setAttribute("isNewProfile", true);
            request.setAttribute("company", new Company());
        } else {
            // Show edit profile form
            request.setAttribute("isNewProfile", false);
            request.setAttribute("company", existingCompany);
        }
        
        request.getRequestDispatcher("/WEB-INF/employer/profile.jsp").forward(request, response);
    }
    
    private void createCompanyProfile(HttpServletRequest request, HttpServletResponse response, Long userId) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("DEBUG: Creating company profile");
        String companyName = request.getParameter("companyName");
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");
        String industry = request.getParameter("industry");
        
        Company company = new Company();
        company.setUserId(userId);
        company.setCompanyName(companyName);
        company.setAddress(address);
        company.setContact(contact);
        company.setIndustry(industry);
        
        Long companyId = (long) companyDAO.createCompany(company);
        
        if (companyId > 0) {
            HttpSession session = request.getSession(false);
            session.setAttribute("companyId", companyId);
            session.setAttribute("companyName", companyName);
            
            response.sendRedirect("employer?mode=dashboard");
        } else {
            request.setAttribute("error", "Failed to create company profile");
            request.getRequestDispatcher("/WEB-INF/employer/profile.jsp").forward(request, response);
        }
    }
    
    private void updateProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        HttpSession session = request.getSession(false);
        Long companyId = (Long) session.getAttribute("companyId");
        
        String companyName = request.getParameter("companyName");
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");
        String industry = request.getParameter("industry");
        
        Company company = companyDAO.getCompanyById(companyId);
        company.setCompanyName(companyName);
        company.setAddress(address);
        company.setContact(contact);
        company.setIndustry(industry);
        
        boolean updated = companyDAO.updateCompany(company);
        
        if (updated) {
            session.setAttribute("companyName", companyName);
            response.sendRedirect("employer?mode=profile");
        } else {
            request.setAttribute("error", "Failed to update profile");
            request.getRequestDispatcher("/WEB-INF/employer/profile.jsp").forward(request, response);
        }
    }
    
    // ========== APPLICATION MANAGEMENT ==========
    private void listApplications(HttpServletRequest request, HttpServletResponse response, Long companyId) 
            throws ServletException, IOException, SQLException {
        
        if (companyId == null) {
            response.sendRedirect("employer?mode=profile");
            return;
        }
        
        List<Application> applications = applicationDAO.getApplicationsByCompanyId(companyId);
        request.setAttribute("applications", applications);
        request.getRequestDispatcher("/WEB-INF/employer/applications.jsp").forward(request, response);
    }
    
    private void viewApplicationDetails(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("=== DEBUG: viewApplicationDetails START ===");
        
        String applicationIdParam = request.getParameter("id");
        System.out.println("DEBUG: Application ID parameter: " + applicationIdParam);
        
        if (applicationIdParam == null || applicationIdParam.isEmpty()) {
            System.out.println("ERROR: No application ID provided");
            response.sendRedirect("employer?mode=applications");
            return;
        }
        
        try {
            long applicationId = Long.parseLong(applicationIdParam);
            System.out.println("DEBUG: Parsed application ID: " + applicationId);
            
            // Get session and company ID for validation
            HttpSession session = request.getSession(false);
            Long companyId = (Long) session.getAttribute("companyId");
            
            if (companyId == null) {
                System.out.println("ERROR: No company ID in session");
                response.sendRedirect("employer?mode=profile");
                return;
            }
            
            // Get application details
            Application application = applicationDAO.getApplicationById(applicationId);
            
            if (application == null) {
                System.out.println("ERROR: Application not found with ID: " + applicationId);
                request.setAttribute("error", "Application not found");
                response.sendRedirect("employer?mode=applications");
                return;
            }
            
            // Get job details (need JobDAO)
            JobDAO jobDAO = new JobDAO(connection);
            Job job = jobDAO.getJobById(application.getJobId());
            
            // Security check: Ensure the job belongs to the logged-in company
            if (job == null || job.getCompanyId() != companyId) {
                System.out.println("ERROR: Application doesn't belong to this company");
                request.setAttribute("error", "You don't have permission to view this application");
                response.sendRedirect("employer?mode=applications");
                return;
            }
            
            // Get jobseeker profile details
            JobSeeker jobseeker = jobSeekerDAO.getJobSeekerById(application.getJobSeekerId());
            
            // Get jobseeker's work experiences
            List<WorkExperience> workExperiences = experienceDAO.getExperiencesByJobSeekerId(application.getJobSeekerId());
            
            // Get jobseeker's preferences
            JobPreferences preferences = preferenceDAO.getPreferencesByJobSeekerId(application.getJobSeekerId());
            
            // Get company details
            Company company = companyDAO.getCompanyById(companyId);
            
            // Get similar applications for the same job
            List<Application> similarApplications = applicationDAO.getApplicationsByJobId(application.getJobId())
                    .stream()
                    .filter(app -> app.getApplicationId() != applicationId)
                    .limit(5)
                    .toList();
            
            System.out.println("DEBUG: Application details loaded successfully");
            
            // Set all attributes
            request.setAttribute("application", application);
            request.setAttribute("job", job);
            request.setAttribute("jobseeker", jobseeker);
            request.setAttribute("workExperiences", workExperiences);
            request.setAttribute("preferences", preferences);
            request.setAttribute("company", company);
            request.setAttribute("similarApplications", similarApplications);
            
            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/employer/applicationDetails.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid application ID format: " + applicationIdParam);
            request.setAttribute("error", "Invalid application ID");
            response.sendRedirect("employer?mode=applications");
        }
    }
    
    private void updateApplicationStatus(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, SQLException {
        
        System.out.println("=== DEBUG: updateApplicationStatus START ===");
        
        String applicationIdParam = request.getParameter("applicationId");
        String status = request.getParameter("status");
        
        System.out.println("DEBUG: Application ID: " + applicationIdParam);
        System.out.println("DEBUG: New Status: " + status);
        
        if (applicationIdParam == null || status == null) {
            System.out.println("ERROR: Missing parameters");
            response.sendRedirect("employer?mode=applications");
            return;
        }
        
        try {
            long applicationId = Long.parseLong(applicationIdParam);
            
            // Get current application for validation
            Application application = applicationDAO.getApplicationById(applicationId);
            if (application == null) {
                System.out.println("ERROR: Application not found");
                response.sendRedirect("employer?mode=applications");
                return;
            }
            
            // Update status
            boolean updated = applicationDAO.updateApplicationStatus(applicationId, status);
            
            if (updated) {
                System.out.println("DEBUG: Status updated successfully");
                
                // Get the referring page to redirect back
                String referer = request.getHeader("Referer");
                if (referer != null && referer.contains("mode=applicationDetails")) {
                    // Stay on the same page
                    response.sendRedirect("employer?mode=applicationDetails&id=" + applicationId);
                } else {
                    response.sendRedirect("employer?mode=applications");
                }
            } else {
                System.out.println("ERROR: Failed to update status");
                request.setAttribute("error", "Failed to update application status");
                response.sendRedirect("employer?mode=applications");
            }
            
        } catch (NumberFormatException e) {
            System.out.println("ERROR: Invalid application ID format");
            response.sendRedirect("employer?mode=applications");
        }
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