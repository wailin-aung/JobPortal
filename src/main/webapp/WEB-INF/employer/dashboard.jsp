<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employer Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
    
        body {
            background-color: #f8f9fa;
        }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            bottom: 0;
            z-index: 100;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .main-content {
            margin-left: 250px;
            padding: 20px;
        }
        .nav-link.active {
            font-weight: bold;
        }
        .stat-card {
            border-radius: 10px;
            transition: all 0.3s;
            border: none;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .recent-item {
            border-left: 4px solid transparent;
            transition: all 0.3s;
        }
        .recent-item:hover {
            border-left-color: #0d6efd;
            background-color: #f8f9fa;
        }
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                position: relative;
                min-height: auto;
            }
            .main-content {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
    <div class="d-flex">
        <!-- Include Sidebar -->
        <jsp:include page="sidebar.jsp">
            <jsp:param name="page" value="dashboard" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content flex-grow-1">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1 class="h3">Dashboard</h1>
                <div class="d-flex align-items-center">
                    <span class="text-muted me-3">
                        <i class="bi bi-calendar me-1"></i>
                        <%= new java.text.SimpleDateFormat("EEEE, MMMM dd, yyyy").format(new java.util.Date()) %>
                    </span>
                </div>
            </div>
            
            <!-- Welcome Card -->
            <div class="card mb-4 border-0 shadow-sm">
                <div class="card-body bg-primary text-white rounded">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h4 class="card-title">Welcome back!
                                <c:if test="${not empty company}">
                                    ${company.companyName}
                                </c:if>
                            </h4>
                            <p class="card-text mb-0">Here's what's happening with your job portal today.</p>
                        </div>
                        <div class="col-md-4 text-end">
                            <i class="bi bi-graph-up-arrow display-4 opacity-50"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Stats Cards -->
            <div class="row mb-4">
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Active Jobs</h6>
                                    <h2 class="mb-0">${stats.activeJobs}</h2>
                                </div>
                                <div class="bg-primary text-white rounded-circle p-3">
                                    <i class="bi bi-briefcase fs-4"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <a href="employer?mode=jobs" class="text-decoration-none">
                                    View all jobs <i class="bi bi-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Total Applications</h6>
                                    <h2 class="mb-0">${stats.totalApplications}</h2>
                                </div>
                                <div class="bg-success text-white rounded-circle p-3">
                                    <i class="bi bi-file-earmark-text fs-4"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <a href="employer?mode=applications" class="text-decoration-none">
                                    View applications <i class="bi bi-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Pending Review</h6>
                                    <h2 class="mb-0">${stats.pendingApplications}</h2>
                                </div>
                                <div class="bg-warning text-white rounded-circle p-3">
                                    <i class="bi bi-clock-history fs-4"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <a href="employer?mode=applications" class="text-decoration-none">
                                    Review now <i class="bi bi-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Need Attention</h6>
                                    <h2 class="mb-0">${stats.pendingApplications}</h2>
                                </div>
                                <div class="bg-info text-white rounded-circle p-3">
                                    <i class="bi bi-bell fs-4"></i>
                                </div>
                            </div>
                            <div class="mt-3">
                                <a href="employer?mode=applications" class="text-decoration-none">
                                    Take action <i class="bi bi-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Recent Activity Row -->
            <div class="row">
                <!-- Recent Jobs -->
                <div class="col-lg-6 mb-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-header bg-white border-0">
                            <h5 class="mb-0">Recent Job Postings</h5>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${not empty recentJobs}">
                                    <div class="list-group list-group-flush">
                                        <c:forEach var="job" items="${recentJobs}" varStatus="status">
                                            <c:if test="${status.index < 5}">
                                                <a href="employer?mode=editJob&id=${job.jobId}" 
                                                   class="list-group-item list-group-item-action border-0 recent-item py-3">
                                                    <div class="d-flex w-100 justify-content-between align-items-center">
                                                        <div>
                                                            <h6 class="mb-1">${job.title}</h6>
                                                            <p class="mb-1 text-muted">
                                                                <i class="bi bi-geo-alt me-1"></i>${job.location} 
                                                                • <i class="bi bi-coin me-1"></i>${job.salary}MMK
                                                            </p>
                                                        </div>
                                                        <span class="badge ${job.status == 'opened' ? 'bg-success' : 'bg-secondary'}">
                                                            ${job.status}
                                                        </span>
                                                    </div>
                                                    <small class="text-muted">
                                                        <i class="bi bi-calendar me-1"></i>Posted on ${job.postedDate}
                                                    </small>
                                                </a>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="text-center py-4">
                                        <i class="bi bi-briefcase display-4 text-muted mb-3"></i>
                                        <h5 class="text-muted">No jobs posted yet</h5>
                                        <p class="text-muted">Start by posting your first job</p>
                                        <a href="employer?mode=postJob" class="btn btn-primary">
                                            <i class="bi bi-plus-circle me-1"></i>Post New Job
                                        </a>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="card-footer bg-white border-0">
                            <a href="employer?mode=jobs" class="btn btn-outline-primary btn-sm">
                                View All Jobs <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
                
                <!-- Recent Applications -->
                <div class="col-lg-6 mb-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-header bg-white border-0">
                            <h5 class="mb-0">Recent Applications</h5>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${not empty recentApplications}">
                                    <div class="list-group list-group-flush">
                                        <c:forEach var="app" items="${recentApplications}" varStatus="status">
                                            <c:if test="${status.index < 5}">
                                                <a href="#" class="list-group-item list-group-item-action border-0 recent-item py-3">
                                                    <div class="d-flex w-100 justify-content-between align-items-center">
                                                        <div>
                                                            <h6 class="mb-1">Application #${app.applicationId}</h6>
                                                            <p class="mb-1 text-muted">
                                                                <i class="bi bi-person me-1"></i>Jobseeker ID: ${app.jobSeekerId}
                                                            </p>
                                                        </div>
                                                        <span class="badge 
                                                            ${app.status.name() == 'applied' ? 'bg-info' : 
                                                              app.status.name() == 'reviewed' ? 'bg-warning' : 
                                                              app.status.name() == 'accepted' ? 'bg-success' : 'bg-danger'}">
                                                            ${app.status.name()}
                                                        </span>
                                                    </div>
                                                    <small class="text-muted">
                                                        <i class="bi bi-calendar me-1"></i>Applied on ${app.applyDate}
                                                    </small>
                                                </a>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="text-center py-4">
                                        <i class="bi bi-file-earmark-text display-4 text-muted mb-3"></i>
                                        <h5 class="text-muted">No applications yet</h5>
                                        <p class="text-muted">Applications will appear here</p>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="card-footer bg-white border-0">
                            <a href="employer?mode=applications" class="btn btn-outline-primary btn-sm">
                                View All Applications <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            </div>
      </div>      
            <!-- Quick Actions -->
            

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Set active sidebar item
        document.addEventListener('DOMContentLoaded', function() {
            const currentPage = '<%= request.getParameter("mode") != null ? request.getParameter("mode") : "dashboard" %>';
            const navLinks = document.querySelectorAll('.nav-link');
            
            navLinks.forEach(link => {
                const href = link.getAttribute('href');
                if (href && href.includes('mode=' + currentPage)) {
                    link.classList.add('active', 'bg-primary', 'rounded');
                }
            });
        });
    </script>
</body>
</html>