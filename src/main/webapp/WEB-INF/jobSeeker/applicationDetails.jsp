<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Application Details - JobPortal</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary: #4361ee;
            --secondary: #3a0ca3;
            --accent: #f72585;
            --dark: #1a1a2e;
            --light: #f8f9fa;
            --gray: #6c757d;
            --success: #4cc9f0;
        }
        
        body {
            font-family: 'Inter', -apple-system, sans-serif;
            background: #f5f7fa;
            color: var(--dark);
            min-height: 100vh;
        }
        
        .application-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .back-button {
            margin-bottom: 20px;
        }
        
        .application-header {
            background: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 20px;
            border: 1px solid #f0f0f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        
        .main-content {
            margin-left: 250px;
            padding: 20px;
            transition: margin-left 0.3s;
        }
        
        .status-badge {
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: inline-block;
        }
        
        .status-applied { background: rgba(67, 97, 238, 0.1); color: var(--primary); }
        .status-reviewed { background: rgba(76, 201, 240, 0.1); color: var(--success); }
        .status-interview { background: rgba(247, 37, 133, 0.1); color: var(--accent); }
        .status-accepted { background: rgba(40, 167, 69, 0.1); color: #28a745; }
        .status-rejected { background: rgba(220, 53, 69, 0.1); color: #dc3545; }
        .status-withdrawn { background: rgba(108, 117, 125, 0.1); color: var(--gray); }
        
        .job-title {
            font-size: 28px;
            font-weight: 700;
            margin: 0 0 10px;
            color: var(--dark);
        }
        
        .company-name {
            font-size: 18px;
            color: var(--gray);
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }
        
        .info-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            border: 1px solid #f0f0f0;
            transition: all 0.3s;
        }
        
        .info-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        
        .info-card h5 {
            font-size: 16px;
            color: var(--primary);
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .info-card h5 i {
            font-size: 18px;
        }
        
        .detail-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .detail-item:last-child {
            border-bottom: none;
        }
        
        .detail-label {
            font-weight: 500;
            color: var(--gray);
        }
        
        .detail-value {
            font-weight: 600;
            color: var(--dark);
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
        }
        
        .btn-custom {
            padding: 12px 24px;
            border-radius: 8px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
        }
        
        .btn-primary-custom {
            background: var(--primary);
            color: white;
            border: none;
        }
        
        .btn-primary-custom:hover {
            background: var(--secondary);
            transform: translateY(-2px);
        }
        
        .btn-outline-custom {
            background: white;
            color: var(--primary);
            border: 2px solid var(--primary);
        }
        
        .btn-outline-custom:hover {
            background: var(--primary);
            color: white;
        }
        
        .btn-danger-custom {
            background: white;
            color: #dc3545;
            border: 2px solid #dc3545;
        }
        
        .btn-danger-custom:hover {
            background: #dc3545;
            color: white;
        }
        
        .timeline {
            position: relative;
            padding-left: 30px;
            margin-top: 20px;
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            left: 10px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: var(--primary);
            opacity: 0.3;
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 25px;
        }
        
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -25px;
            top: 5px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: var(--primary);
            border: 3px solid white;
            box-shadow: 0 0 0 2px var(--primary);
        }
        
        .timeline-date {
            font-size: 12px;
            color: var(--gray);
            margin-bottom: 5px;
        }
        
        .timeline-content {
            font-weight: 500;
        }
        
        .note-box {
            background: #fff8e1;
            border-left: 4px solid #ffc107;
            padding: 15px;
            border-radius: 4px;
            margin-top: 20px;
        }
        
        .note-box h6 {
            color: #ff9800;
            margin-bottom: 5px;
        }
        
        .skill-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
        }
        
        .skill-tag {
            background: rgba(67, 97, 238, 0.1);
            color: var(--primary);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
        }
        
        @media (max-width: 768px) {
            .application-container {
                padding: 15px;
            }
            
            .application-header {
                padding: 20px;
            }
            
            .job-title {
                font-size: 24px;
            }
            
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn-custom {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="sidebar.jsp" />
    
    <div class="main-content">
        <div class="application-container">
            <!-- Back Button -->
            <div class="back-button">
                <a href="applications" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>
                    Back to Applications
                </a>
            </div>
            
            <!-- Application Header -->
            <div class="application-header">
                <div class="d-flex justify-content-between align-items-start mb-4">
                    <div>
                        <h1 class="job-title">${application.jobTitle}</h1>
                        <p class="company-name">
                            <i class="fas fa-building"></i>
                            ${company.companyName}
                        </p>
                    </div>
                    <span class="status-badge status-${application.status.name().toLowerCase()}">
                        ${application.status}
                    </span>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Application ID:</strong> #APP${application.applicationId}</p>
                        <p><strong>Applied Date:</strong> 
                            <fmt:formatDate value="${application.applyDate}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                        </p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Location:</strong> ${job.location}</p>
                        <p><strong>Job Type:</strong> ${job.jobType}</p>
                    </div>
                </div>
            </div>
            
            <!-- Information Grid -->
            <div class="info-grid">
                <!-- Job Details -->
                <div class="info-card">
                    <h5><i class="fas fa-briefcase"></i> Job Details</h5>
                    <div class="detail-item">
                        <span class="detail-label">Position</span>
                        <span class="detail-value">${job.title}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Type</span>
                        <span class="detail-value">${job.jobType}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Location</span>
                        <span class="detail-value">${job.location}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Salary</span>
                        <span class="detail-value">
                            <fmt:formatNumber value="${job.salary}"/>MMK
                        </span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Posted</span>
                        <span class="detail-value">
                            <fmt:formatDate value="${job.postedDate}" pattern="MMM dd, yyyy"/>
                        </span>
                    </div>
                </div>
                
                <!-- Company Details -->
                <div class="info-card">
                    <h5><i class="fas fa-building"></i> Company Details</h5>
                    <div class="detail-item">
                        <span class="detail-label">Company</span>
                        <span class="detail-value">${company.companyName}</span>
                    </div>
                    <c:if test="${not empty company.industry}">
                        <div class="detail-item">
                            <span class="detail-label">Industry</span>
                            <span class="detail-value">${company.industry}</span>
                        </div>
                    </c:if>
                    
                    
                    
                </div>
                
                <!-- Your Profile -->
                <div class="info-card">
                    <h5><i class="fas fa-user"></i> Your Application</h5>
                    <div class="detail-item">
                        <span class="detail-label">Applied On</span>
                        <span class="detail-value">
                            <fmt:formatDate value="${application.applyDate}" pattern="MMM dd, yyyy"/>
                        </span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Days Since</span>
                        <span class="detail-value">${daysSince} days</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Status</span>
                        <span class="detail-value">${application.status}</span>
                    </div>
                    
                </div>
                
                <!-- Application Timeline -->
                <div class="info-card">
                    <h5><i class="fas fa-history"></i> Application Timeline</h5>
                    <div class="timeline">
                        <div class="timeline-item">
                            <div class="timeline-date">
                                <fmt:formatDate value="${application.applyDate}" pattern="MMM dd, yyyy"/>
                            </div>
                            <div class="timeline-content">
                                Application Submitted
                            </div>
                        </div>
                        
                        <c:if test="${application.status == 'Reviewed'}">
                            <div class="timeline-item">
                                <div class="timeline-date">
                                    <fmt:formatDate value="${application.applyDate}" 
                                                   pattern="MMM dd, yyyy"
                                                   var="reviewDate"/>
                                    ${reviewDate}
                                </div>
                                <div class="timeline-content">
                                    Application Under Review
                                </div>
                            </div>
                        </c:if>
                        
                        <c:if test="${application.status == 'Interview'}">
                            <div class="timeline-item">
                                <div class="timeline-date">
                                    Soon
                                </div>
                                <div class="timeline-content">
                                    Interview Scheduled
                                </div>
                            </div>
                        </c:if>
                        
                        <c:if test="${application.status == 'Accepted'}">
                            <div class="timeline-item">
                                <div class="timeline-date">
                                    Congratulations!
                                </div>
                                <div class="timeline-content">
                                    Offer Received
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
            
            <!-- Job Description -->
            <div class="info-card mt-4">
                <h5><i class="fas fa-file-alt"></i> Job Description</h5>
                <div class="mt-3">
                    ${job.description}
                </div>
                
               
            </div>
            
            <!-- Your Skills (if available) -->
            <c:if test="${not empty jobSeekerDetails.skills}">
                <div class="info-card mt-4">
                    <h5><i class="fas fa-star"></i> Your Skills Submitted</h5>
                    <div class="skill-tags">
                        <c:forEach items="${jobSeekerDetails.skills.split(',')}" var="skill">
                            <span class="skill-tag">${skill.trim()}</span>
                        </c:forEach>
                    </div>
                </div>
            </c:if>
            
            <!-- Action Buttons -->
            <div class="action-buttons">
                <c:if test="${application.status == 'Applied' or application.status == 'Reviewed'}">
                    <a href="applications?mode=withdraw&id=${application.applicationId}" 
                       class="btn btn-danger-custom btn-custom"
                       onclick="return confirm('Are you sure you want to withdraw this application? This action cannot be undone.')">
                        <i class="fas fa-trash-alt"></i>
                        Withdraw Application
                    </a>
                </c:if>
                
                <c:if test="${application.status == 'Interview'}">
                    <button class="btn btn-primary-custom btn-custom"
                            onclick="alert('The employer will contact you with interview details.')">
                        <i class="fas fa-calendar-check"></i>
                        View Interview Details
                    </button>
                </c:if>
                
                <c:if test="${application.status == 'Accepted'}">
                    <button class="btn btn-success btn-custom"
                            style="background: #28a745; color: white; border: none;"
                            onclick="acceptOffer()">
                        <i class="fas fa-check-circle"></i>
                        Accept Job Offer
                    </button>
                </c:if>
                
                
                
                <a href="${pageContext.request.contextPath}/downloadApplication?id=${application.applicationId}" 
                   class="btn btn-outline-secondary btn-custom">
                    <i class="fas fa-download"></i>
                    Download as PDF
                </a>
            </div>
            
            <!-- Notes Section -->
            <div class="note-box mt-4">
                <h6><i class="fas fa-lightbulb"></i> Tips & Notes</h6>
                <c:choose>
                    <c:when test="${application.status == 'Applied'}">
                        <p>Your application has been submitted successfully. The employer typically reviews applications within 5-7 business days.</p>
                    </c:when>
                    <c:when test="${application.status == 'Reviewed'}">
                        <p>Your application is being reviewed. You may be contacted for an interview if your qualifications match their requirements.</p>
                    </c:when>
                    <c:when test="${application.status == 'Interview'}">
                        <p>Great! You've been shortlisted for an interview. Prepare by researching the company and practicing common interview questions.</p>
                    </c:when>
                    <c:when test="${application.status == 'Accepted'}">
                        <p>Congratulations! You've received a job offer. Review the offer details carefully before accepting.</p>
                    </c:when>
                    <c:when test="${application.status == 'Rejected'}">
                        <p>While this application wasn't successful, don't get discouraged. Continue applying to other opportunities.</p>
                    </c:when>
                </c:choose>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function acceptOffer() {
            if (confirm('Are you sure you want to accept this job offer? This action is final.')) {
                // You can add AJAX call here to update status
                fetch('applications?mode=accept&id=${application.applicationId}', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    }
                })
                .then(response => {
                    if (response.ok) {
                        alert('Congratulations! You have accepted the job offer. The employer will contact you soon.');
                        window.location.reload();
                    } else {
                        alert('Failed to accept offer. Please try again.');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred. Please try again.');
                });
            }
        }
        
        // Status update functionality
        function updateStatus(newStatus) {
            if (confirm('Change application status to ' + newStatus + '?')) {
                fetch('applications?mode=updateStatus&id=${application.applicationId}&status=' + newStatus, {
                    method: 'POST'
                })
                .then(response => {
                    if (response.ok) {
                        window.location.reload();
                    }
                });
            }
        }
        
        // Print application
        function printApplication() {
            window.print();
        }
        
        // Share application (placeholder)
        function shareApplication() {
            if (navigator.share) {
                navigator.share({
                    title: 'My Job Application - ${job.title}',
                    text: 'I applied for ${job.title} at ${company.companyName}',
                    url: window.location.href
                });
            } else {
                alert('Copy this URL to share: ' + window.location.href);
            }
        }
    </script>
</body>
</html>