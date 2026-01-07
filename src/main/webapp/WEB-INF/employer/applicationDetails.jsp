<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Application Details - #${application.applicationId}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            bottom: 0;
            width: 250px;
            background: #2c3e50;
            color: white;
            z-index: 100;
        }
        .main-content {
            margin-left: 250px;
            padding: 20px;
        }
        .header-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
        }
        .info-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .status-badge {
            font-size: 0.85rem;
            padding: 8px 16px;
            border-radius: 50px;
            font-weight: 600;
        }
        .skill-tag {
            background: #e9ecef;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            margin: 3px;
            display: inline-block;
        }
        .timeline {
            position: relative;
            padding-left: 40px;
        }
        .timeline::before {
            content: '';
            position: absolute;
            left: 15px;
            top: 0;
            bottom: 0;
            width: 2px;
            background-color: #e9ecef;
        }
        .timeline-item {
            position: relative;
            margin-bottom: 25px;
        }
        .timeline-marker {
            position: absolute;
            left: -40px;
            top: 0;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="d-flex">
        <!-- Sidebar -->
        <jsp:include page="sidebar.jsp">
            <jsp:param name="page" value="applications" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content flex-grow-1">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <a href="employer?mode=applications" class="btn btn-outline-light btn-sm mb-2">
                        <i class="bi bi-arrow-left me-1"></i>Back to Applications
                    </a>
                    <h1 class="h3 mb-0">
                        <i class="bi bi-file-earmark-person me-2"></i>Application Details
                    </h1>
                </div>
                <div>
                    <form action="employer" method="post" class="d-inline">
                        <input type="hidden" name="mode" value="updateApplicationStatus">
                        <input type="hidden" name="applicationId" value="${application.applicationId}">
                        <select name="status" class="form-select form-select-sm d-inline w-auto" 
                                onchange="this.form.submit()">
                            <option value="Applied" ${application.status == 'Applied' ? 'selected' : ''}>Applied</option>
                            <option value="Reviewed" ${application.status == 'Reviewed' ? 'selected' : ''}>Reviewed</option>
                            <option value="Accepted" ${application.status == 'Accepted' ? 'selected' : ''}>Accepted</option>
                            <option value="Rejected" ${application.status == 'Rejected' ? 'selected' : ''}>Rejected</option>
                        </select>
                    </form>
                </div>
            </div>
            
            <!-- Error Alert -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i>${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            
            <!-- Application Header -->
            <div class="header-card">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h2 class="mb-2">
                            <c:if test="${not empty jobseeker}">
                                ${jobseeker.fullName}
                            </c:if>
                            <c:if test="${empty jobseeker}">
                                Candidate #${application.jobSeekerId}
                            </c:if>
                        </h2>
                        
                        <div class="d-flex flex-wrap gap-2 mb-3">
                            <span class="badge 
                                ${application.status == 'Applied' ? 'bg-info' : 
                                  application.status == 'Reviewed' ? 'bg-warning' : 
                                  application.status == 'Accepted' ? 'bg-success' : 'bg-danger'} 
                                status-badge">
                                <i class="bi bi-circle-fill me-1"></i>${application.status}
                            </span>
                            <span class="badge bg-light text-dark">
                                <i class="bi bi-briefcase me-1"></i>${job.title}
                            </span>
                            <span class="badge bg-light text-dark">
                                <i class="bi bi-building me-1"></i>${company.companyName}
                            </span>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6">
                                <p class="mb-1"><strong>Application ID:</strong> #${application.applicationId}</p>
                                <p class="mb-1"><strong>Jobseeker ID:</strong> ${application.jobSeekerId}</p>
                            </div>
                            <div class="col-md-6">
                                <p class="mb-1"><strong>Applied Date:</strong> 
                                    <fmt:formatDate value="${application.applyDate}" pattern="MMMM dd, yyyy hh:mm a"/>
                                </p>
                                <p class="mb-0"><strong>Job ID:</strong> #${job.jobId}</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="row">
                <!-- Candidate Profile -->
                <div class="col-lg-8">
                    <!-- Candidate Information -->
                    <div class="info-card">
                        <h5 class="mb-4">
                            <i class="bi bi-person-circle me-2"></i>Candidate Profile
                        </h5>
                        
                        <c:choose>
                            <c:when test="${not empty jobseeker}">
                                <div class="row mb-4">
                                    <div class="col-md-6">
                                        <p><strong>Full Name:</strong> ${jobseeker.fullName}</p>
                                        <p><strong>Email:</strong> ${jobseeker.email}</p>
                                        <p><strong>Candidate ID:</strong> ${jobseeker.userId}</p>
                                    </div>
                                    <div class="col-md-6">
                                        <p><strong>Profile ID:</strong> ${jobseeker.profileId}</p>
                                        <c:if test="${not empty jobseeker.profilePhoto}">
                                            <img src="${jobseeker.profilePhoto}" alt="Profile Photo" 
                                                 class="rounded-circle" style="width: 80px; height: 80px;">
                                        </c:if>
                                    </div>
                                </div>
                                
                                <!-- Skills -->
                                <c:if test="${not empty jobseeker.skills}">
                                    <div class="mb-4">
                                        <h6><i class="bi bi-tools me-2"></i>Skills</h6>
                                        <div>
                                            <c:forEach var="skill" items="${jobseeker.skills.split(',')}">
                                                <span class="skill-tag">${skill.trim()}</span>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </c:if>
                                
                                <!-- Work Experience -->
                                <c:if test="${not empty workExperiences}">
                                    <div class="mb-4">
                                        <h6><i class="bi bi-briefcase me-2"></i>Work Experience</h6>
                                        <div class="timeline">
                                            <c:forEach var="exp" items="${workExperiences}">
                                                <div class="timeline-item">
                                                    <div class="timeline-marker bg-primary">
                                                        <i class="bi bi-building"></i>
                                                    </div>
                                                    <div class="timeline-content">
                                                        <h6>${exp.jobTitle} at ${exp.companyName}</h6>
                                                        <p class="text-muted mb-1">
                                                            <fmt:formatDate value="${exp.startDate}" pattern="MMM yyyy"/>
                                                            - 
                                                            <c:choose>
                                                                <c:when test="${not empty exp.endDate}">
                                                                    <fmt:formatDate value="${exp.endDate}" pattern="MMM yyyy"/>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    Present
                                                                </c:otherwise>
                                                            </c:choose>
                                                            • ${exp.employmentType}
                                                        </p>
                                                        <p class="mb-0">${exp.companyLocation}</p>
                                                        <c:if test="${not empty exp.description}">
                                                            <p class="mt-2">${exp.description}</p>
                                                        </c:if>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </c:if>
                                
                                <!-- Job Preferences -->
                                <c:if test="${not empty preferences}">
                                    <div>
                                        <h6><i class="bi bi-heart me-2"></i>Job Preferences</h6>
                                        <div class="row">
                                            <div class="col-md-6">
                                                <p><strong>Desired Job Title:</strong> ${preferences.jobTitle}</p>
                                                <p><strong>Industry:</strong> ${preferences.industry}</p>
                                            </div>
                                            <div class="col-md-6">
                                                <p><strong>Employment Type:</strong>
                                                    <c:forEach var="type" items="${preferences.employmentType}">
                                                        <span class="badge bg-info me-1">${type}</span>
                                                    </c:forEach>
                                                </p>
                                                <p><strong>Salary Range:</strong>
                                                    <fmt:formatNumber value="${preferences.minSalary}"/>MMK
                                                    - 
                                                    <fmt:formatNumber value="${preferences.maxSalary}"/>MMK
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-warning">
                                    <i class="bi bi-exclamation-triangle me-2"></i>
                                    Candidate profile not found. The jobseeker may not have completed their profile.
                                </div>
                                <p><strong>Jobseeker ID:</strong> ${application.jobSeekerId}</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <!-- Job Details -->
                    <div class="info-card">
                        <h5 class="mb-4">
                            <i class="bi bi-briefcase me-2"></i>Job Details
                        </h5>
                        
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <p><strong>Job Title:</strong> ${job.title}</p>
                                <p><strong>Job ID:</strong> #${job.jobId}</p>
                                <p><strong>Location:</strong> ${job.location}</p>
                            </div>
                            <div class="col-md-6">
                                <p><strong>Salary:</strong> 
                                    <fmt:formatNumber value="${job.salary}"/>MMK
                                </p>
                                <p><strong>Job Type:</strong> 
                                    <span class="badge bg-info">${job.jobType}</span>
                                </p>
                                <p><strong>Status:</strong> 
                                    <span class="badge ${job.status == 'opened' ? 'bg-success' : 'bg-secondary'}">
                                        ${job.status}
                                    </span>
                                </p>
                            </div>
                        </div>
                        
                        <h6 class="mb-3">Job Description</h6>
                        <div class="p-3 bg-light rounded">
                            <p class="mb-0">${job.description}</p>
                        </div>
                    </div>
                </div>
                
                <!-- Right Sidebar -->
                <div class="col-lg-4">
                    <!-- Status Actions -->
                    <div class="info-card mb-4">
                        <h5 class="mb-4">
                            <i class="bi bi-pencil-square me-2"></i>Quick Actions
                        </h5>
                        <div class="d-grid gap-2">
                            <c:if test="${application.status != 'Reviewed'}">
                                <form action="employer" method="post" class="mb-2">
                                    <input type="hidden" name="mode" value="updateApplicationStatus">
                                    <input type="hidden" name="applicationId" value="${application.applicationId}">
                                    <input type="hidden" name="status" value="Reviewed">
                                    <button type="submit" class="btn btn-warning w-100">
                                        <i class="bi bi-eye me-2"></i>Mark as Reviewed
                                    </button>
                                </form>
                            </c:if>
                            
                            <c:if test="${application.status != 'Accepted'}">
                                <form action="employer" method="post" class="mb-2">
                                    <input type="hidden" name="mode" value="updateApplicationStatus">
                                    <input type="hidden" name="applicationId" value="${application.applicationId}">
                                    <input type="hidden" name="status" value="Accepted">
                                    <button type="submit" class="btn btn-success w-100"
                                            onclick="return confirm('Accept this application?')">
                                        <i class="bi bi-check-circle me-2"></i>Accept Application
                                    </button>
                                </form>
                            </c:if>
                            
                            <c:if test="${application.status != 'Rejected'}">
                                <form action="employer" method="post" class="mb-2">
                                    <input type="hidden" name="mode" value="updateApplicationStatus">
                                    <input type="hidden" name="applicationId" value="${application.applicationId}">
                                    <input type="hidden" name="status" value="Rejected">
                                    <button type="submit" class="btn btn-danger w-100"
                                            onclick="return confirm('Reject this application?')">
                                        <i class="bi bi-x-circle me-2"></i>Reject Application
                                    </button>
                                </form>
                            </c:if>
                            
                            <a href="employer?mode=viewJob&id=${job.jobId}" 
                               class="btn btn-outline-primary">
                                <i class="bi bi-eye me-2"></i>View Job Details
                            </a>
                        </div>
                    </div>
                    
                    <!-- Application Timeline -->
                    <div class="info-card mb-4">
                        <h5 class="mb-4">
                            <i class="bi bi-clock-history me-2"></i>Application Timeline
                        </h5>
                        <div class="timeline">
                            <div class="timeline-item">
                                <div class="timeline-marker bg-success">
                                    <i class="bi bi-check-lg"></i>
                                </div>
                                <div class="timeline-content">
                                    <h6>Application Submitted</h6>
                                    <p class="text-muted mb-0">
                                        <fmt:formatDate value="${application.applyDate}" pattern="MMM dd, yyyy"/>
                                    </p>
                                </div>
                            </div>
                            
                            <div class="timeline-item">
                                <div class="timeline-marker 
                                    ${application.status == 'Applied' ? 'bg-secondary' : 
                                      application.status == 'Reviewed' ? 'bg-warning' : 
                                      application.status == 'Accepted' ? 'bg-success' : 'bg-danger'}">
                                    <c:choose>
                                        <c:when test="${application.status == 'Applied'}">
                                            <i class="bi bi-clock"></i>
                                        </c:when>
                                        <c:when test="${application.status == 'Reviewed'}">
                                            <i class="bi bi-eye"></i>
                                        </c:when>
                                        <c:when test="${application.status == 'Accepted'}">
                                            <i class="bi bi-check"></i>
                                        </c:when>
                                        <c:when test="${application.status == 'Rejected'}">
                                            <i class="bi bi-x"></i>
                                        </c:when>
                                    </c:choose>
                                </div>
                                <div class="timeline-content">
                                    <h6>${application.status}</h6>
                                    <p class="text-muted mb-0">Current Status</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Similar Applications -->
                    <c:if test="${not empty similarApplications}">
                        <div class="info-card">
                            <h5 class="mb-4">
                                <i class="bi bi-people me-2"></i>Similar Applications
                            </h5>
                            <div class="list-group list-group-flush">
                                <c:forEach var="similar" items="${similarApplications}">
                                    <a href="employer?mode=viewApplication&id=${similar.applicationId}" 
                                       class="list-group-item list-group-item-action border-0 py-3">
                                        <div class="d-flex w-100 justify-content-between">
                                            <small>#${similar.applicationId}</small>
                                            <span class="badge 
                                                ${similar.status == 'Applied' ? 'bg-info' : 
                                                  similar.status == 'Reviewed' ? 'bg-warning' : 
                                                  similar.status == 'Accepted' ? 'bg-success' : 'bg-danger'}">
                                                ${similar.status}
                                            </span>
                                        </div>
                                        <small class="text-muted">
                                            Jobseeker ID: ${similar.jobSeekerId}
                                        </small>
                                    </a>
                                </c:forEach>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Confirmation for status changes
        document.addEventListener('DOMContentLoaded', function() {
            const statusForms = document.querySelectorAll('form[action="employer"]');
            statusForms.forEach(form => {
                form.addEventListener('submit', function(e) {
                    const status = this.querySelector('input[name="status"]').value;
                    const action = status === 'Accepted' ? 'accept' : 
                                 status === 'Rejected' ? 'reject' : 
                                 'update';
                    
                    if (action === 'accept' || action === 'reject') {
                        if (!confirm(`Are you sure you want to ${action} this application?`)) {
                            e.preventDefault();
                        }
                    }
                });
            });
        });
    </script>
</body>
</html>