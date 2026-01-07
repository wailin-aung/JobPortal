<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Seeker Dashboard - JobPortal</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom.css">
    
    <style>
        
        
        .dashboard-header {
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
            margin-bottom: 25px;
        }
        
        .welcome-card {
            background: linear-gradient(135deg, #3498db 0%, #2c3e50 100%);
            color: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
        }
        
        .stat-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s;
            height: 100%;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-icon {
            font-size: 2.5rem;
            opacity: 0.9;
        }
        
        .job-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
            transition: all 0.3s;
            margin-bottom: 20px;
            height: 100%;
        }
        
        .job-card:hover {
            box-shadow: 0 5px 20px rgba(0,0,0,0.12);
            transform: translateY(-3px);
        }
        
        .badge-status {
            font-size: 0.75em;
            padding: 0.35em 0.85em;
            border-radius: 50px;
        }
        
        .profile-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #fff;
            color: #3498db;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            font-weight: bold;
            margin: 0 auto 15px;
        }
        
        .skill-badge {
            background: #e3f2fd;
            color: #1976d2;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            margin: 3px;
            display: inline-block;
        }
        
        .application-timeline {
            position: relative;
            padding-left: 30px;
        }
        
        .application-timeline::before {
            content: '';
            position: absolute;
            left: 10px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #e0e0e0;
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 20px;
        }
        
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -30px;
            top: 5px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #3498db;
        }
    </style>
</head>
<body>
    <!-- Job Seeker Sidebar -->
     <jsp:include page="sidebar.jsp" />
     <!-- Job Seeker Sidebar -->
    

    <!-- Main Content -->
    <div class="jobseeker-main">
        <!-- Header -->
        <div class="dashboard-header">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h3 class="mb-1">Welcome back, ${user.fullName}!</h3>
                    <p class="text-muted mb-0">Here's what's happening with your job search</p>
                </div>
                <div class="d-flex gap-3">
                    <div class="dropdown">
                        <button class="btn btn-outline-primary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                            <i class="fas fa-filter me-2"></i>Quick Filters
                        </button>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#">Recent Jobs</a></li>
                            <li><a class="dropdown-item" href="#">High Salary</a></li>
                            <li><a class="dropdown-item" href="#">Remote Only</a></li>
                            <li><a class="dropdown-item" href="#">Quick Apply</a></li>
                        </ul>
                    </div>
                    <button class="btn btn-primary" onclick="window.location.href='${pageContext.request.contextPath}/job/list'">
                        <i class="fas fa-search me-2"></i>Find Jobs
                    </button>
                </div>
            </div>
        </div>

        <!-- Welcome Card -->
        <div class="welcome-card">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h4 class="mb-3">Ready for your next career move?</h4>
                    <p class="mb-4">Complete your profile to get better job matches and increase your chances by 70%!</p>
                    <div class="d-flex gap-3">
                        <button class="btn btn-light" onclick="window.location.href='${pageContext.request.contextPath}/jobseeker/profile'">
                            <i class="fas fa-user-edit me-2"></i>Complete Profile
                        </button>
                        <button class="btn btn-outline-light" onclick="window.location.href='${pageContext.request.contextPath}/jobseeker/resume'">
                            <i class="fas fa-file-upload me-2"></i>Upload Resume
                        </button>
                    </div>
                </div>
                <div class="col-md-4 text-center">
                    <div class="progress" style="height: 20px; background: rgba(255,255,255,0.2); border-radius: 10px;">
                        <div class="progress-bar bg-white" role="progressbar" style="width: 85%" aria-valuenow="85" aria-valuemin="0" aria-valuemax="100">
                            85%
                        </div>
                    </div>
                    <p class="mt-2 mb-0">Profile Completion</p>
                </div>
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="card stat-card border-start border-primary border-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted">Applications Sent</h6>
                                <h3 class="mb-0">12</h3>
                                <small class="text-success"><i class="fas fa-arrow-up me-1"></i>3 this week</small>
                            </div>
                            <div class="stat-icon text-primary">
                                <i class="fas fa-paper-plane"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card stat-card border-start border-success border-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted">Interviews</h6>
                                <h3 class="mb-0">3</h3>
                                <small class="text-success">2 upcoming</small>
                            </div>
                            <div class="stat-icon text-success">
                                <i class="fas fa-calendar-check"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card stat-card border-start border-warning border-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted">Saved Jobs</h6>
                                <h3 class="mb-0">8</h3>
                                <small class="text-warning">Apply later</small>
                            </div>
                            <div class="stat-icon text-warning">
                                <i class="fas fa-heart"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card stat-card border-start border-info border-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted">Profile Views</h6>
                                <h3 class="mb-0">45</h3>
                                <small class="text-info">By employers</small>
                            </div>
                            <div class="stat-icon text-info">
                                <i class="fas fa-eye"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recent Jobs & Applications -->
        <div class="row g-4">
            <!-- Recommended Jobs -->
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-header bg-white">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">Recommended For You</h5>
                            <a href="${pageContext.request.contextPath}/job/list" class="btn btn-sm btn-outline-primary">
                                View All <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="card job-card">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-start mb-3">
                                            <div>
                                                <h6 class="mb-1">Senior Frontend Developer</h6>
                                                <p class="text-muted mb-1">TechCorp Inc</p>
                                                <p class="text-muted mb-2 small">
                                                    <i class="fas fa-map-marker-alt me-1"></i>Remote
                                                </p>
                                            </div>
                                            <span class="badge bg-success">Full Time</span>
                                        </div>
                                        <p class="small text-muted mb-3">React, TypeScript, 5+ years experience. Join our innovative team...</p>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class="text-primary">$120,000 - $150,000</span>
                                            <button class="btn btn-sm btn-primary">Quick Apply</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <div class="card job-card">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-start mb-3">
                                            <div>
                                                <h6 class="mb-1">UX/UI Designer</h6>
                                                <p class="text-muted mb-1">Creative Studios</p>
                                                <p class="text-muted mb-2 small">
                                                    <i class="fas fa-map-marker-alt me-1"></i>New York, NY
                                                </p>
                                            </div>
                                            <span class="badge bg-info">Contract</span>
                                        </div>
                                        <p class="small text-muted mb-3">Figma, Adobe XD, user research. Design amazing user experiences...</p>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class="text-primary">$90,000 - $110,000</span>
                                            <button class="btn btn-sm btn-outline-primary">View Details</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- More job cards... -->
                        </div>
                    </div>
                </div>
            </div>

            <!-- Application Status -->
            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Application Status</h5>
                    </div>
                    <div class="card-body">
                        <div class="application-timeline">
                            <div class="timeline-item">
                                <h6 class="mb-1">Senior Java Developer</h6>
                                <p class="text-muted small mb-1">TechCorp Inc</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="badge-status bg-success">Application Sent</span>
                                    <small class="text-muted">2 days ago</small>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <h6 class="mb-1">Data Scientist</h6>
                                <p class="text-muted small mb-1">DataDrive</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="badge-status bg-info">Under Review</span>
                                    <small class="text-muted">1 week ago</small>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <h6 class="mb-1">Product Manager</h6>
                                <p class="text-muted small mb-1">StartupX</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="badge-status bg-warning">Interview Scheduled</span>
                                    <small class="text-muted">Tomorrow, 2 PM</small>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <h6 class="mb-1">DevOps Engineer</h6>
                                <p class="text-muted small mb-1">CloudTech</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="badge-status bg-secondary">Not Selected</span>
                                    <small class="text-muted">2 weeks ago</small>
                                </div>
                            </div>
                        </div>
                        
                        <a href="${pageContext.request.contextPath}/jobseeker/applications" class="btn btn-outline-primary w-100 mt-3">
                            <i class="fas fa-list me-2"></i>View All Applications
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Profile Quick Actions -->
        

    

    <!-- Bootstrap & jQuery JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    
</body>
</html>