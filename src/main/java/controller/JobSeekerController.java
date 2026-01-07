package controller;

import dao.*;
import entities.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/jobseeker")
public class JobSeekerController extends HttpServlet {
	private Connection connection;
    private JobSeekerDAO jobSeekerDAO;
    private WorkExperienceDAO experienceDAO;
    private JobPreferencesDAO preferencesDAO;
    private SimpleDateFormat dateFormat;
    private JobDAO jobDAO;
    
    @Override
    public void init() throws ServletException {
        jobSeekerDAO = new JobSeekerDAO(connection);
        experienceDAO = new WorkExperienceDAO(connection);
        preferencesDAO = new JobPreferencesDAO(connection);
        dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        jobDAO = new JobDAO(connection);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String mode = request.getParameter("mode");
        
        if (mode == null) {
            mode = "view";
        }
        
        switch (mode) {
            case "new":
                showNewForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "view":
                viewProfile(request, response);
                break;
            
            case "delete":
                deleteProfile(request, response);
                break;
            case "applications":
            	showApplications(request , response);
            	break;
            default:
                response.sendRedirect("jobseeker?mode=new");
                break;
        }
    }
    
    

	private void showApplications(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
        request.getRequestDispatcher("/WEB-INF/jobSeeker/application.jsp").forward(request, response);

	}

	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String mode = request.getParameter("mode");
        
        
        
        
        if ("create".equals(mode)) {
            createProfile(request, response);
        } else if ("update".equals(mode)) {
            updateProfile(request, response);
        } else if ("updatePreferences".equals(mode)) {
            updatePreferences(request, response);
        }
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Long userId = (Long) session.getAttribute("id");
        
        if (userId == null) {
            // For demo purposes, set a default or redirect to login
            userId = 1L;
            session.setAttribute("userId", userId);
        }
        
        request.setAttribute("userId", userId);
        request.getRequestDispatcher("/WEB-INF/jobSeeker/create-jobseeker.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            Long userId = Long.parseLong(request.getParameter("id"));
            JobSeeker jobSeeker = jobSeekerDAO.getJobSeekerById(userId);
            System.out.println(userId);
            
            if (jobSeeker != null) {
                List<WorkExperience> experiences = experienceDAO.getExperiencesByJobSeekerId(userId);
                JobPreferences preferences = preferencesDAO.getPreferencesByJobSeekerId(userId);
                
                jobSeeker.setExperiences(experiences);
                jobSeeker.setPreferences(preferences);
                
                
                request.setAttribute("jobSeeker", jobSeeker);
                System.out.println(jobSeeker);
                request.getRequestDispatcher("WEB-INF/jobSeeker/edit-jobseeker.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Profile not found");
                response.sendRedirect("jobseeker?mode=new");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid profile ID");
            response.sendRedirect("jobseeker?mode=new");
        }
    }
    
    private void viewProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user =  (User) session.getAttribute("user");
        Long userId = user.getId();
        System.out.println("here1");
        
        if (userId != null) {
            JobSeeker jobSeeker = jobSeekerDAO.getJobSeekerByUserId(userId);
            System.out.println("here2");

            if (jobSeeker != null) {
                System.out.println("here3");

                List<WorkExperience> experiences = experienceDAO.getExperiencesByJobSeekerId(jobSeeker.getProfileId());
                JobPreferences preferences = preferencesDAO.getPreferencesByJobSeekerId(jobSeeker.getProfileId());
                
                jobSeeker.setExperiences(experiences);
                jobSeeker.setPreferences(preferences);
                
        
                request.setAttribute("jobSeeker", jobSeeker);
                System.out.println("here4");

                request.getRequestDispatcher("/WEB-INF/jobSeeker/view-profile.jsp").forward(request,response);
                System.out.println("here5");

            }
            else {
                response.sendRedirect("jobseeker?mode=new");
            }
        }
        
        
        
    }
    
    
    
    private void createProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Get basic job seeker info
            Long userId = Long.parseLong(request.getParameter("userId"));
            String fullName = request.getParameter("fullName");
            String skills = request.getParameter("skills");
            String profilePhoto = request.getParameter("profilePhoto");
            String email = request.getParameter("email");
            
            // Check if profile already exists for this user
            JobSeeker existing = jobSeekerDAO.getJobSeekerByUserId(userId);
            if (existing != null) {
                request.setAttribute("error", "Profile already exists for this user");
                request.getRequestDispatcher("/WEB-INF/jobSeeker/create-jobseeker.jsp").forward(request, response);
                return;
            }
            
            // Create JobSeeker
            JobSeeker jobSeeker = new JobSeeker();
            jobSeeker.setUserId(userId);
            jobSeeker.setFullName(fullName);
            jobSeeker.setSkills(skills);
            jobSeeker.setProfilePhoto(profilePhoto);
            jobSeeker.setEmail(email);
            
            // Save JobSeeker to get profileId
            Long profileId = jobSeekerDAO.createJobSeeker(jobSeeker);
            
            if (profileId == null) {
                request.setAttribute("error", "Failed to create profile");
                request.getRequestDispatcher("/WEB-INF/jobSeeker/create-jobseeker.jsp").forward(request, response);
                return;
            }
            
            // Create Work Experiences
            String[] jobTitles = request.getParameterValues("jobTitle");
            
            if (jobTitles != null) {
                for (int i = 0; i < jobTitles.length; i++) {
                    if (jobTitles[i] != null && !jobTitles[i].trim().isEmpty()) {
                        WorkExperience exp = new WorkExperience();
                        exp.setJobSeekerId(profileId);
                        exp.setJobTitle(jobTitles[i]);
                        exp.setCompanyName(request.getParameterValues("companyName")[i]);
                        exp.setCompanyLocation(request.getParameterValues("companyLocation")[i]);
                        exp.setEmploymentType(request.getParameterValues("employmentType")[i]);
                        exp.setStartDate(dateFormat.parse(request.getParameterValues("startDate")[i]));
                        
                        String endDateStr = request.getParameterValues("endDate")[i];
                        if (endDateStr != null && !endDateStr.isEmpty()) {
                            exp.setEndDate(dateFormat.parse(endDateStr));
                        }
                        
                        exp.setDescription(request.getParameterValues("description")[i]);
                        exp.setCreatedAt(new Date());
                        
                        experienceDAO.createWorkExperience(exp);
                    }
                }
            }
            
            // Create Job Preferences
            String prefJobTitle = request.getParameter("prefJobTitle");
            if (prefJobTitle != null && !prefJobTitle.trim().isEmpty()) {
                JobPreferences preferences = new JobPreferences();
                preferences.setJobSeekerId(profileId);
                preferences.setJobTitle(prefJobTitle);
                preferences.setIndustry(request.getParameter("industry"));
                
                String[] empTypes = request.getParameterValues("prefEmploymentType");
                if (empTypes != null) {
                    preferences.setEmploymentType(Arrays.asList(empTypes));
                }
                
                String minSalaryStr = request.getParameter("minSalary");
                if (minSalaryStr != null && !minSalaryStr.isEmpty()) {
                    preferences.setMinSalary(new BigDecimal(minSalaryStr));
                }
                
                String maxSalaryStr = request.getParameter("maxSalary");
                if (maxSalaryStr != null && !maxSalaryStr.isEmpty()) {
                    preferences.setMaxSalary(new BigDecimal(maxSalaryStr));
                }
                
                preferencesDAO.createJobPreferences(preferences);
            }
            
            // Store profile ID in session
            HttpSession session = request.getSession();
            session.setAttribute("profileId", profileId);
            session.setAttribute("jobSeeker", jobSeeker);
            response.sendRedirect("jobseeker?mode=view");
            
        } catch (ParseException e) {
            e.printStackTrace();
            request.setAttribute("error", "Invalid date format. Please use YYYY-MM-DD");
            request.getRequestDispatcher("/create-jobseeker.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/create-jobseeker.jsp").forward(request, response);
        }
    }
    private void updateProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            Long profileId = Long.parseLong(request.getParameter("profileId"));
            
            // 1. Update Profile Info (Editable)
            updateProfileInfo(request, profileId);
            
            // 2. Handle Experiences (Delete existing, Add new)
            handleExperiences(request, profileId);
            
            // 3. Update Preferences (Editable)
            updatePreferences(request, profileId);
            
            // Success - redirect to view profile
            session.setAttribute("successMessage", "Profile updated successfully!");
            response.sendRedirect("jobseeker?mode=view");
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Failed to update profile: " + e.getMessage());
            response.sendRedirect("jobseeker?mode=edit&id=" + request.getParameter("profileId"));
        }
    }

    private void updateProfileInfo(HttpServletRequest request, Long profileId) throws Exception {
        JobSeeker jobSeeker = jobSeekerDAO.getJobSeekerById(profileId);
        if (jobSeeker == null) {
            throw new Exception("Profile not found");
        }
        
        // Update basic info
        jobSeeker.setFullName(request.getParameter("fullName"));
        jobSeeker.setEmail(request.getParameter("email"));
        jobSeeker.setSkills(request.getParameter("skills"));
        
        // Update in database
        boolean updated = jobSeekerDAO.updateJobSeeker(jobSeeker);
        if (!updated) {
            throw new Exception("Failed to update profile information");
        }
    }

    private void handleExperiences(HttpServletRequest request, Long profileId) throws Exception {
        // 1. Delete experiences marked for deletion
        String deletedIdsParam = request.getParameter("deletedExperienceIds");
        if (deletedIdsParam != null && !deletedIdsParam.trim().isEmpty()) {
            String[] deletedIds = deletedIdsParam.split(",");
            for (String idStr : deletedIds) {
                try {
                    Long expId = Long.parseLong(idStr.trim());
                    experienceDAO.deleteExperience(expId);
                } catch (NumberFormatException e) {
                    // Skip invalid IDs
                }
            }
        }
        
        // 2. Add new experiences
        String[] newJobTitles = request.getParameterValues("newExperiences[].jobTitle");
        if (newJobTitles != null) {
            String[] newCompanyNames = request.getParameterValues("newExperiences[].companyName");
            String[] newStartDates = request.getParameterValues("newExperiences[].startDate");
            String[] newEndDates = request.getParameterValues("newExperiences[].endDate");
            String[] newDescriptions = request.getParameterValues("newExperiences[].description");
            String[] currentJobFlags = request.getParameterValues("newExperiences[].currentJob");
            
            for (int i = 0; i < newJobTitles.length; i++) {
                if (newJobTitles[i] != null && !newJobTitles[i].trim().isEmpty() &&
                    newCompanyNames[i] != null && !newCompanyNames[i].trim().isEmpty()) {
                    
                    WorkExperience newExp = new WorkExperience();
                    newExp.setJobSeekerId(profileId);
                    newExp.setJobTitle(newJobTitles[i].trim());
                    newExp.setCompanyName(newCompanyNames[i].trim());
                    
                    // Description
                    if (newDescriptions != null && i < newDescriptions.length) {
                        newExp.setDescription(newDescriptions[i]);
                    }
                    
                    // Parse dates
                    try {
                        if (newStartDates != null && i < newStartDates.length && 
                            newStartDates[i] != null && !newStartDates[i].isEmpty()) {
                            newExp.setStartDate(java.sql.Date.valueOf(newStartDates[i]));
                        }
                    } catch (IllegalArgumentException e) {
                        // Invalid date, leave null
                    }
                    
                    // End date - check if it's a current job
                    boolean isCurrentJob = currentJobFlags != null && 
                                          i < currentJobFlags.length && 
                                          "on".equals(currentJobFlags[i]);
                    
                    if (!isCurrentJob) {
                        try {
                            if (newEndDates != null && i < newEndDates.length && 
                                newEndDates[i] != null && !newEndDates[i].isEmpty()) {
                                newExp.setEndDate(java.sql.Date.valueOf(newEndDates[i]));
                            }
                        } catch (IllegalArgumentException e) {
                            // Invalid date, leave null
                        }
                    }
                    
                    // Save new experience
                    experienceDAO.createWorkExperience(newExp);
                }
            }
        }
    }

    
    private void updatePreferences(HttpServletRequest request, Long profileId) throws Exception {
        // Get or create preferences
        JobPreferences preferences = preferencesDAO.getPreferencesByJobSeekerId(profileId);
        if (preferences == null) {
            preferences = new JobPreferences();
            preferences.setJobSeekerId(profileId);
        }
        
        // Update fields
        preferences.setJobTitle(request.getParameter("preferences.jobTitle"));
        preferences.setIndustry(request.getParameter("preferences.industry"));
        
        // Salary
        
        
        String minSalaryStr = request.getParameter("preferences.minSalary");
        if (minSalaryStr != null && !minSalaryStr.isEmpty()) {
            preferences.setMinSalary(new BigDecimal(minSalaryStr));
        }
        
        String maxSalaryStr = request.getParameter("preferences.maxSalary");
        if (maxSalaryStr != null && !maxSalaryStr.isEmpty()) {
            preferences.setMaxSalary(new BigDecimal(maxSalaryStr));
        }
        
        // Employment types
        String[] employmentTypes = request.getParameterValues("preferences.employmentType");
        if (employmentTypes != null && employmentTypes.length > 0) {
        	 preferences.setEmploymentType(Arrays.asList(employmentTypes));
        } 
        
        // Save or update
        if (preferences.getId() != null && preferences.getId() > 0) {
            preferencesDAO.updateJobPreferences(preferences);
        } else {
            preferencesDAO.createJobPreferences(preferences);
        }
    }
    
    
    
    
    private void updatePreferences(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            Long profileId = Long.parseLong(request.getParameter("profileId"));
            String prefJobTitle = request.getParameter("prefJobTitle");
            
            JobPreferences preferences = preferencesDAO.getPreferencesByJobSeekerId(profileId);
            
            if (preferences == null) {
                preferences = new JobPreferences();
                preferences.setJobSeekerId(profileId);
            }
            
            preferences.setJobTitle(prefJobTitle);
            preferences.setIndustry(request.getParameter("industry"));
            
            String[] empTypes = request.getParameterValues("prefEmploymentType");
            if (empTypes != null) {
               
            }
            
            String minSalaryStr = request.getParameter("minSalary");
            if (minSalaryStr != null && !minSalaryStr.isEmpty()) {
                preferences.setMinSalary(new BigDecimal(minSalaryStr));
            }
            
            String maxSalaryStr = request.getParameter("maxSalary");
            if (maxSalaryStr != null && !maxSalaryStr.isEmpty()) {
                preferences.setMaxSalary(new BigDecimal(maxSalaryStr));
            }
            
            boolean success;
            if (preferences.getId() == null) {
                preferencesDAO.createJobPreferences(preferences);
                success = true;
            } else {
                success = preferencesDAO.updateJobPreferences(preferences);
            }
            
            if (success) {
                response.sendRedirect("jobseeker?mode=edit&id=" + profileId);
            } else {
                request.setAttribute("error", "Failed to update preferences");
                response.sendRedirect("jobseeker?mode=view");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("jobseeker?mode=view");
        }
    }
    
    private void deleteProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            Long profileId = Long.parseLong(request.getParameter("id"));
            boolean deleted = jobSeekerDAO.deleteJobSeeker(profileId);
            
            if (deleted) {
                HttpSession session = request.getSession();
                session.removeAttribute("profileId");
                request.setAttribute("message", "Profile deleted successfully");
            } else {
                request.setAttribute("error", "Failed to delete profile");
            }
            
            response.sendRedirect("jobseeker?mode=new");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid profile ID");
            response.sendRedirect("jobseeker?mode=view");
        }
    }
}