package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/employer/*")
public class CompanyController extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doPost(req, resp);
	}
	
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String path = req.getPathInfo();
        
        if (path == null) path = "/dashboard";
        
        switch (path) {
            case "/dashboard":
                showDashboard(req, resp);
                break;
            case "/profile":
                showProfile(req, resp);
                break;
            case "/manage-jobs":
                showManageJobs(req, resp);
                break;
            case "/reports":
                showReports(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    private void showDashboard(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Add statistics data to req
        // Get user counts, job counts, etc.
        req.getRequestDispatcher("/WEB-INF/employer/dashboard.jsp").forward(req, resp);
    }
    
    private void showProfile(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Get user list from database
        req.getRequestDispatcher("/WEB-INF/jobSeeker/profile.jsp").forward(req, resp);
    }
    
    private void showManageJobs(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Get job list from database
        req.getRequestDispatcher("/WEB-INF/admin/manageJobs.jsp").forward(req, resp);
    }
    
    private void showReports(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Generate report data
        req.getRequestDispatcher("/WEB-INF/admin/reports.jsp").forward(req, resp);
    }
	
}
