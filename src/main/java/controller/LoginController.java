package controller;

import java.io.IOException;
import java.sql.SQLException;

import dao.UserDAO;
import entities.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.PasswordUtil;

@WebServlet("/login")
public class LoginController extends HttpServlet {
	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private UserDAO userDAO;
	@Override
	public void init() {
		userDAO = new UserDAO();
	}
	
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doPost(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
        String mode = req.getParameter("mode");
		if(mode == null) mode="showLogin";
		switch (mode) {
			case "showLogin":
				showLogin(req , resp);
				break;
			case "login":
			try {
				loginUser(req , resp);
				break;
			} catch (SQLException | IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			case "register":
				regUser(req, resp);
			default:
				resp.sendError(HttpServletResponse.SC_NOT_FOUND);
		}
	}
	
	private void showLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		req.getRequestDispatcher("login.jsp").forward(req, resp);

	}


	private void loginUser(HttpServletRequest req, HttpServletResponse resp)
	        throws SQLException, IOException {

	    String userName = req.getParameter("userName");
	    String psw = req.getParameter("password");

	    User user = userDAO.findByUsername(userName);

	    if (user != null && PasswordUtil.checkPassword(psw, user.getPsw())) {

	        HttpSession session = req.getSession(true);
	        session.setAttribute("user", user);

	        switch (user.getRole()) {
	            case JOBSEEKER:
	                resp.sendRedirect(req.getContextPath() + "/jobseeker");
	                break;

	            case EMPLOYER:
	                resp.sendRedirect(req.getContextPath() + "/employer");
	                break;

	            case ADMIN:
	                resp.sendRedirect(req.getContextPath() + "/admin");
	                break;
	        }
	        return;
	    }
	    // ❌ login failed
	    resp.sendRedirect(req.getContextPath() + "/login.jsp?error=true");
	}

	
	private void regUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String username = req.getParameter("username");
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = PasswordUtil.hashPassword(req.getParameter("password"));
        String userType = req.getParameter("userType");
        
        try {
            User.Role role = User.Role.valueOf(userType);
            User newUser = new User(username,fullName, password , email, role);
            
            if (userDAO == null) {
                init();
            }
            
            // Check if username already exists
            User existingUser = userDAO.findByUsername(newUser.getUsername());
            if (existingUser != null) {
                throw new RuntimeException("Username already exists");
            }
            
            // Check if email already exists
            User existingEmail = userDAO.findByEmail(newUser.getEmail());
            if (existingEmail != null) {
                throw new RuntimeException("Email already exists");
            }
            
            userDAO.saveUser(newUser);
            
            req.setAttribute("successMessage", "Registration successful! Please login.");
            resp.sendRedirect(req.getContextPath() + "/login");
            
        } catch (Exception e) {
            req.setAttribute("errorMessage", "Registration failed: " + e.getMessage());
            req.setAttribute("username", username);
            req.setAttribute("fullName", fullName);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
	}
	
	
	
}
