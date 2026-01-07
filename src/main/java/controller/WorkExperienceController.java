package controller;

import dao.WorkExperienceDAO;
import entities.WorkExperience;
import java.io.IOException;
import java.sql.Connection;
import java.text.SimpleDateFormat;
import java.util.Date;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/experience")
public class WorkExperienceController extends HttpServlet {
    private WorkExperienceDAO experienceDAO;
    private SimpleDateFormat dateFormat;
    Connection connection;
    
    @Override
    public void init() throws ServletException {
        experienceDAO = new WorkExperienceDAO(connection);
        dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            deleteExperience(request, response);
        } else if ("update".equals(action)) {
            updateExperience(request, response);
        }
    }
    
    private void deleteExperience(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        try {
            Long experienceId = Long.parseLong(request.getParameter("id"));
            Long profileId = Long.parseLong(request.getParameter("profileId"));
            
            boolean deleted = experienceDAO.deleteExperience(experienceId);
            
            if (deleted) {
                response.sendRedirect("jobseeker?action=edit&id=" + profileId + "&message=Experience deleted");
            } else {
                response.sendRedirect("jobseeker?action=edit&id=" + profileId + "&error=Failed to delete experience");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("jobseeker?action=view");
        }
    }
    
    private void updateExperience(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            Long experienceId = Long.parseLong(request.getParameter("id"));
            Long profileId = Long.parseLong(request.getParameter("profileId"));
            String jobTitle = request.getParameter("jobTitle");
            String companyName = request.getParameter("companyName");
            String companyLocation = request.getParameter("companyLocation");
            String employmentType = request.getParameter("employmentType");
            
            WorkExperience exp = new WorkExperience();
            exp.setId(experienceId);
            exp.setJobTitle(jobTitle);
            exp.setCompanyName(companyName);
            exp.setCompanyLocation(companyLocation);
            exp.setEmploymentType(employmentType);
            exp.setStartDate(dateFormat.parse(request.getParameter("startDate")));
            
            String endDateStr = request.getParameter("endDate");
            if (endDateStr != null && !endDateStr.isEmpty()) {
                exp.setEndDate(dateFormat.parse(endDateStr));
            }
            
            exp.setDescription(request.getParameter("description"));
            
            boolean updated = experienceDAO.updateExperience(exp);
            
            if (updated) {
                response.sendRedirect("jobseeker?action=edit&id=" + profileId + "&message=Experience updated");
            } else {
                response.sendRedirect("jobseeker?action=edit&id=" + profileId + "&error=Failed to update experience");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("jobseeker?action=view");
        }
    }
}