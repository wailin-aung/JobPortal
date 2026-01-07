package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import dao.UserDAO;
import dao.StatisticsDAO;
import dao.JobDAO;
import dao.CompanyDAO;
import dao.ApplicationDAO;
import entities.User;

@WebServlet("/admin")
public class AdminController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;
    private StatisticsDAO statsDAO;
    private JobDAO jobDAO;
    private CompanyDAO companyDAO;
    private ApplicationDAO applicationDAO;
    private Gson gson = new Gson();
    
    @Override
    public void init() {
        userDAO = new UserDAO();
        statsDAO = new StatisticsDAO();
        // Initialize other DAOs with connections
        // Note: You'll need to modify your DAO constructors to use DBConnection.getConnection()
        // or create them differently
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        processRequest(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        processRequest(req, resp);
    }
    
    private void processRequest(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String action = req.getParameter("action");
        
        if (action == null || action.isEmpty()) {
            action = "dashboard";
        }
        
        try {
            switch (action.toLowerCase()) {
                case "dashboard":
                    showDashboard(req, resp);
                    break;
                case "manageusers":
                    showManageUsers(req, resp);
                    break;
                case "managejobs":
                    showManageJobs(req, resp);
                    break;
                
                case "statsapi":
                    getStatsApi(req, resp);
                    break;
                case "recentusersapi":
                    getRecentUsersApi(req, resp);
                    break;
                case "userdistributionapi":
                    getUserDistributionApi(req, resp);
                    break;
                case "chartdataapi":
                    getChartDataApi(req, resp);
                    break;
                case "deleteuserapi":
                    deleteUserApi(req, resp);
                    break;
                case "deleteusersapi":
                    deleteUsersApi(req, resp);
                    break;
                case "viewuser":
                    viewUserDetails(req, resp);
                    break;
                case "deleteuser":
                    deleteUser(req, resp);
                    break;
                case "saveuser":
                    saveUser(req, resp);
                    break;
                case "getuserapi":
                    getUserApi(req, resp);  // NEW: Get user data for modal
                    break;
                default:
                    showDashboard(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
    
    // Dashboard Methods
    private void showDashboard(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        // Get all statistics
        int totalUsers = statsDAO.getTotalUsers();
        int activeJobs = statsDAO.getActiveJobsCount();
        int totalApplications = statsDAO.getTotalApplications();
        int totalCompanies = statsDAO.getTotalCompanies();
        int jobSeekerCount = statsDAO.getJobSeekerCount();
        int employerCount = statsDAO.getEmployerCount();
        
        // Create stats map
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalUsers", totalUsers);
        stats.put("activeJobs", activeJobs);
        stats.put("totalApplications", totalApplications);
        stats.put("totalCompanies", totalCompanies);
        stats.put("userChangePercent", calculateUserChangePercent()); // Implement this
        stats.put("jobChangePercent", calculateJobChangePercent());   // Implement this
        stats.put("applicationChangePercent", calculateApplicationChangePercent()); // Implement this
        stats.put("companyChangePercent", calculateCompanyChangePercent()); // Implement this
        
        req.setAttribute("stats", stats);
        req.setAttribute("jobSeekerCount", jobSeekerCount);
        req.setAttribute("employerCount", employerCount);
        req.setAttribute("userCount", totalUsers);
        
        // Get recent users
        List<User> recentUsers = statsDAO.getRecentUsers(5);
        req.setAttribute("recentUsers", recentUsers);
        
        // Get chart data
        Map<String, Integer> userDistribution = userDAO.getUserDistribution();
        req.setAttribute("userDistribution", userDistribution);
        
        Map<String, Object> chartData = userDAO.getMonthlyRegistrationTrendWithNames();
        
        req.setAttribute("chartMonths", gson.toJson(chartData.get("months")));
        req.setAttribute("jobSeekerData", gson.toJson(chartData.get("jobSeekerData")));
        req.setAttribute("employerData", gson.toJson(chartData.get("employerData")));
        
        req.getRequestDispatcher("/WEB-INF/admin/dashboard.jsp").forward(req, resp);
    }
    
    // User Management Methods
    private void showManageUsers(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        List<User> userList = userDAO.getAllUsers();
        req.setAttribute("users", userList);
        req.getRequestDispatcher("/WEB-INF/admin/manageUsers.jsp").forward(req, resp);
    }
    
    private void viewUserDetails(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        String userId = req.getParameter("id");
        if (userId != null) {
            if (userId != null && !userId.isEmpty()) {
                try {
                    User user = userDAO.getUserById(Long.parseLong(userId));
                    if (user != null) {
                        req.setAttribute("user", user);
                        req.getRequestDispatcher("/WEB-INF/admin/viewUser.jsp").forward(req, resp);
                        return;
                    }
                } catch (NumberFormatException e) {
                    // Invalid user ID format
                }
            }
            // If user not found or invalid ID, redirect to manage users
            req.setAttribute("error", "User not found");
            showManageUsers(req, resp);
        }
        req.getRequestDispatcher("/WEB-INF/admin/userDetails.jsp").forward(req, resp);
    }
    
    
    
    
    private void deleteUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
    	String userId = req.getParameter("id");
        boolean ajax = "XMLHttpRequest".equals(req.getHeader("X-Requested-With"));
        
        Map<String, Object> response = new HashMap<>();
        
        if (userId != null && !userId.isEmpty()) {
            try {
                boolean success = userDAO.deleteUser(Long.parseLong(userId));
                
                if (ajax) {
                    // AJAX response
                    response.put("success", success);
                    response.put("message", success ? "User deleted successfully" : "Failed to delete user");
                    resp.setContentType("application/json");
                    resp.getWriter().write(gson.toJson(response));
                    return;
                } else {
                    // Regular request
                    if (success) {
                        req.setAttribute("successMessage", "User deleted successfully");
                    } else {
                        req.setAttribute("errorMessage", "Failed to delete user");
                    }
                }
            } catch (NumberFormatException e) {
                if (ajax) {
                    response.put("success", false);
                    response.put("message", "Invalid user ID");
                    resp.setContentType("application/json");
                    resp.getWriter().write(gson.toJson(response));
                    return;
                } else {
                    req.setAttribute("errorMessage", "Invalid user ID");
                }
            }
        } else {
            if (ajax) {
                response.put("success", false);
                response.put("message", "User ID is required");
                resp.setContentType("application/json");
                resp.getWriter().write(gson.toJson(response));
                return;
            } else {
                req.setAttribute("errorMessage", "User ID is required");
            }
        }
        
        // Redirect back to manage users page for non-AJAX requests
        showManageUsers(req, resp);
    }
    
    
    
    private void saveUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        // Get parameters
        String username = req.getParameter("username");
        String fullName = req.getParameter("fullName");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String role = req.getParameter("role");
        
        // Create new user
        User.Role userRole = User.Role.valueOf(role);
        User newUser = new User(username, fullName, password, email, userRole);
        
        // Save user to database
        boolean success = userDAO.saveUser(newUser);
        
        if (success) {
            resp.sendRedirect(req.getContextPath() + "/admin?action=manageusers");
        } else {
            req.setAttribute("error", "Failed to create user");
            req.getRequestDispatcher("/WEB-INF/admin/addUser.jsp").forward(req, resp);
        }
    }
    
    // Job Management Methods
    private void showManageJobs(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        try {
            // Get jobs from database
            // List<Job> jobs = jobDAO.getAllJobs();
            // req.setAttribute("jobs", jobs);
            
            // Get job statistics
            int totalJobs = statsDAO.getActiveJobsCount();
            // Add more job statistics as needed
            
            req.setAttribute("totalJobs", totalJobs);
            req.getRequestDispatcher("/WEB-INF/admin/manageJobs.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
 // Add this method to your AdminController class:

    private void getUserApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        String userId = req.getParameter("id");
        Map<String, Object> response = new HashMap<>();
        
        if (userId != null && !userId.isEmpty()) {
            try {
                User user = userDAO.getUserById(Long.parseLong(userId));
                if (user != null) {
                    // Convert User object to Map for JSON serialization
                    Map<String, Object> userData = new HashMap<>();
                    userData.put("id", user.getId());
                    userData.put("username", user.getUsername());
                    userData.put("fullName", user.getFullName());
                    userData.put("email", user.getEmail());
                    userData.put("role", user.getRole().name());
                    userData.put("created_at", user.getCreated_at() != null ? 
                        user.getCreated_at().toString() : null);
                    
                    response.put("success", true);
                    response.put("user", userData);
                } else {
                    response.put("success", false);
                    response.put("message", "User not found");
                }
            } catch (NumberFormatException e) {
                response.put("success", false);
                response.put("message", "Invalid user ID");
            }
        } else {
            response.put("success", false);
            response.put("message", "User ID is required");
        }
        
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(response));
    }
    
    // Reports Methods
   
    
    // API Methods for AJAX calls
    private void getStatsApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalUsers", statsDAO.getTotalUsers());
        stats.put("activeJobs", statsDAO.getActiveJobsCount());
        stats.put("totalApplications", statsDAO.getTotalApplications());
        stats.put("totalCompanies", statsDAO.getTotalCompanies());
        stats.put("userChangePercent", calculateUserChangePercent());
        stats.put("jobChangePercent", calculateJobChangePercent());
        stats.put("applicationChangePercent", calculateApplicationChangePercent());
        stats.put("companyChangePercent", calculateCompanyChangePercent());
        
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(stats));
    }
    
    private void getRecentUsersApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        List<User> recentUsers = statsDAO.getRecentUsers(10);
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(recentUsers));
    }
    
    private void getUserDistributionApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        Map<String, Integer> distribution = userDAO.getUserDistribution();
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(distribution));
    }
    
    private void getChartDataApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException, SQLException {
        String period = req.getParameter("period") != null ? req.getParameter("period") : "month";
        Map<String, Object> chartData = new HashMap<>();
        
        if (period.equals("month")) {
            chartData = userDAO.getMonthlyRegistrationTrendWithNames();
        } else {
            int currentYear = LocalDateTime.now().getYear();
            chartData = userDAO.getMonthlyRegistrationTrend(currentYear);
        }
        
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(chartData));
    }
    
    private void deleteUserApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String userId = req.getParameter("userId");
        Map<String, Object> response = new HashMap<>();
        
        try {
            // TODO: Implement user deletion
            // boolean success = userDAO.deleteUser(Long.parseLong(userId));
            boolean success = true; // Placeholder
            
            if (success) {
                response.put("success", true);
                response.put("message", "User deleted successfully");
            } else {
                response.put("success", false);
                response.put("message", "Failed to delete user");
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error: " + e.getMessage());
        }
        
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(response));
    }
    
    private void deleteUsersApi(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String[] userIds = req.getParameterValues("userIds[]");
        Map<String, Object> response = new HashMap<>();
        
        try {
            int deletedCount = 0;
            if (userIds != null) {
                for (String userId : userIds) {
                    // TODO: Implement user deletion for each ID
                    // boolean success = userDAO.deleteUser(Long.parseLong(userId));
                    // if (success) deletedCount++;
                    deletedCount++; // Placeholder
                }
            }
            
            response.put("success", true);
            response.put("message", deletedCount + " users deleted successfully");
            response.put("count", deletedCount);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Error: " + e.getMessage());
        }
        
        resp.setContentType("application/json");
        resp.getWriter().write(gson.toJson(response));
    }
    
    // Helper methods for calculating percentages (to be implemented)
    private int calculateUserChangePercent() {
        // Calculate percentage change from last month
        // This is a placeholder - implement actual calculation
        return 12;
    }
    
    private int calculateJobChangePercent() {
        // Calculate percentage change from last month
        return 8;
    }
    
    private int calculateApplicationChangePercent() {
        // Calculate percentage change from last month
        return -3;
    }
    
    private int calculateCompanyChangePercent() {
        // Calculate percentage change from last month
        return 5;
    }
}