<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<style>
        .admin-sidebar {
            background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%);
            min-height: 100vh;
            color: white;
            position: fixed;
            width: 250px;
            top: 0;
            left: 0;
            z-index: 1000;
            padding-top: 20px;
        }
        
        .admin-main {
            margin-left: 250px;
            padding: 20px;
            background-color: #f8f9fa;
            min-height: 100vh;
        }
        
        .stat-card {
            border: none;
            border-radius: 10px;
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-icon {
            font-size: 2.5rem;
            opacity: 0.8;
        }
        
        .sidebar-link {
            color: #ecf0f1;
            padding: 12px 20px;
            display: block;
            text-decoration: none;
            border-left: 4px solid transparent;
            transition: all 0.3s;
        }
        
        .sidebar-link:hover, .sidebar-link.active {
            background-color: rgba(255,255,255,0.1);
            border-left-color: #3498db;
            color: white;
        }
        
        .sidebar-link i {
            width: 25px;
            text-align: center;
        }
        
        .admin-header {
            background: white;
            padding: 15px 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .chart-container {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .table-container {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #3498db;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }
        
        .badge-user {
            background-color: #3498db;
        }
        
        .badge-employer {
            background-color: #2ecc71;
        }
        
        .badge-admin {
            background-color: #e74c3c;
        }
        
</style>
<!-- Admin Sidebar -->
    <div class="admin-sidebar">
        <div class="sidebar-header text-center mb-4">
            <h4 class="mb-0">
                <i class="fas fa-user-shield me-2"></i>JobSeeker Panel
            </h4>
        </div>
        
        <div class="sidebar-user text-center mb-4">
            <div class="user-avatar mx-auto mb-2">
                ${user.username.substring(0, 1).toUpperCase()}
            </div>
            <h6 class="mb-0">${user.fullName}</h6>
            <small class="text-white-50">JobSeeker</small>
        </div>
        
        <nav class="sidebar-nav">
            
            <a href="jobseeker?action=new" class="sidebar-link">
                <i class="fas fa-user-circle me-2"></i>My Profile
            </a>
            
            <a href="${pageContext.request.contextPath}/jobs?" class="sidebar-link">
                <i class="fas fa-search me-2"></i>Browse Jobs
            </a>
            <a href="${pageContext.request.contextPath}/applications" class="sidebar-link">
                <i class="fas fa-briefcase me-2"></i>My Applications
            </a>
            
            
           
        </nav>
        
        <div class="sidebar-footer mt-5">
            <a href="${pageContext.request.contextPath}/logout" class="sidebar-link">
                <i class="fas fa-sign-out-alt me-2"></i>Logout
            </a>
        </div>
    </div>
