<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Applications - JobPortal</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom.css">
    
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
        
        .compact-sidebar {
            width: 70px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: white;
            border-right: 1px solid #eaeaea;
            z-index: 100;
            transition: width 0.3s;
            overflow: hidden;
        }
        
        .main-content {
            margin-left: 250px;
            padding: 20px;
            transition: margin-left 0.3s;
        }
        
        .compact-sidebar:hover {
            width: 220px;
        }
        
        .compact-sidebar:hover ~ .main-content {
            margin-left: 220px;
        }
        
        /* Header */
        .page-header {
            margin-bottom: 30px;
        }
        
        .page-title h1 {
            font-size: 28px;
            font-weight: 700;
            margin: 0;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .page-title p {
            font-size: 14px;
            color: var(--gray);
            margin: 5px 0 0;
        }
        
        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            border: 1px solid #f0f0f0;
            transition: all 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        
        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            margin-bottom: 15px;
        }
        
        .stat-content h3 {
            font-size: 24px;
            font-weight: 700;
            margin: 0 0 5px;
        }
        
        .stat-content p {
            font-size: 13px;
            color: var(--gray);
            margin: 0;
        }
        
        /* Filter Bar */
        .filter-bar {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            border: 1px solid #f0f0f0;
        }
        
        .filter-tabs {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        
        .filter-tab {
            padding: 8px 20px;
            border-radius: 20px;
            border: 1px solid #e0e0e0;
            background: white;
            color: var(--gray);
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .filter-tab:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
        
        .filter-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }
        
        /* Application Cards */
        .applications-grid {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        
        .application-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            border: 1px solid #f0f0f0;
            transition: all 0.3s;
            position: relative;
        }
        
        .application-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            border-color: var(--primary);
        }
        
        .job-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .job-info h4 {
            font-size: 16px;
            font-weight: 600;
            margin: 0 0 5px;
            color: var(--dark);
        }
        
        .job-info .company {
            font-size: 14px;
            color: var(--gray);
            margin: 0 0 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .job-info .company i {
            color: var(--primary);
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .status-applied { background: rgba(67, 97, 238, 0.1); color: var(--primary); }
        .status-reviewed { background: rgba(76, 201, 240, 0.1); color: var(--success); }
        .status-interview { background: rgba(247, 37, 133, 0.1); color: var(--accent); }
        .status-accepted { background: rgba(40, 167, 69, 0.1); color: #28a745; }
        .status-rejected { background: rgba(220, 53, 69, 0.1); color: #dc3545; }
        
        .application-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin: 15px 0;
            padding: 15px 0;
            border-top: 1px solid #f0f0f0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .detail-item {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .detail-icon {
            width: 32px;
            height: 32px;
            border-radius: 8px;
            background: rgba(67, 97, 238, 0.08);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 14px;
        }
        
        .detail-content h6 {
            font-size: 11px;
            color: var(--gray);
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .detail-content p {
            font-size: 14px;
            font-weight: 600;
            margin: 3px 0 0;
            color: var(--dark);
        }
        
        .application-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }
        
        .application-actions {
            display: flex;
            gap: 10px;
        }
        
        .btn-action {
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }
        
        .btn-view {
            background: white;
            border: 1px solid #e0e0e0;
            color: var(--gray);
        }
        
        .btn-view:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
        
        .btn-withdraw {
            background: white;
            border: 1px solid #ff6b6b;
            color: #ff6b6b;
        }
        
        .btn-withdraw:hover {
            background: #ff6b6b;
            color: white;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }
        
        .empty-icon {
            width: 80px;
            height: 80px;
            background: rgba(67, 97, 238, 0.08);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            color: var(--primary);
            font-size: 32px;
        }
        
        /* Mobile Responsive */
        @media (max-width: 768px) {
            .compact-sidebar {
                display: none;
            }
            
            .main-content {
                margin-left: 0;
                padding: 15px;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .application-details {
                grid-template-columns: 1fr;
            }
            
            .application-footer {
                flex-direction: column;
                gap: 15px;
                align-items: stretch;
            }
            
            .application-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="sidebar.jsp" />
    
    <!-- Main Content -->
    <div class="main-content">
        <!-- Header -->
        <div class="page-header">
            <div class="d-flex justify-content-between align-items-start">
                <div class="page-title">
                    <h1>My Applications</h1>
                    <p>Track your job applications and their status</p>
                </div>
                <div>
                    <a href="jobs" class="btn btn-primary">
                        <i class="fas fa-search me-2"></i>
                        Find More Jobs
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Stats Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon" style="background: rgba(67, 97, 238, 0.1); color: var(--primary);">
                    <i class="fas fa-paper-plane"></i>
                </div>
                <div class="stat-content">
                    <h3>${totalCount}</h3>
                    <p>Total Applications</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon" style="background: rgba(67, 97, 238, 0.1); color: var(--primary);">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stat-content">
                    <h3>${pendingCount}</h3>
                    <p>Pending Review</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon" style="background: rgba(76, 201, 240, 0.1); color: var(--success);">
                    <i class="fas fa-eye"></i>
                </div>
                <div class="stat-content">
                    <h3>${reviewedCount}</h3>
                    <p>Under Review</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon" style="background: rgba(247, 37, 133, 0.1); color: var(--accent);">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <div class="stat-content">
                    <h3>${interviewCount}</h3>
                    <p>Interview Stage</p>
                </div>
            </div>
        </div>
        
        <!-- Filter Bar -->
        <div class="filter-bar">
            <div class="filter-tabs">
                <div class="filter-tab ${empty statusFilter or statusFilter == 'all' ? 'active' : ''}" 
                     data-filter="all">
                    <i class="fas fa-layer-group"></i>
                    All Applications
                </div>
                <div class="filter-tab ${statusFilter == 'Applied' ? 'active' : ''}" 
                     data-filter="Applied">
                    <i class="fas fa-clock"></i>
                    Pending (${pendingCount})
                </div>
                <div class="filter-tab ${statusFilter == 'Reviewed' ? 'active' : ''}" 
                     data-filter="Reviewed">
                    <i class="fas fa-eye"></i>
                    Under Review (${reviewedCount})
                </div>
                <div class="filter-tab ${statusFilter == 'Interview' ? 'active' : ''}" 
                     data-filter="Interview">
                    <i class="fas fa-calendar-alt"></i>
                    Interview (${interviewCount})
                </div>
                <div class="filter-tab ${statusFilter == 'Accepted' ? 'active' : ''}" 
                     data-filter="Accepted">
                    <i class="fas fa-check-circle"></i>
                    Accepted (${acceptedCount})
                </div>
                <div class="filter-tab ${statusFilter == 'Rejected' ? 'active' : ''}" 
                     data-filter="Rejected">
                    <i class="fas fa-times-circle"></i>
                    Rejected (${rejectedCount})
                </div>
            </div>
        </div>
        
        <!-- Applications Grid -->
        <c:choose>
            <c:when test="${empty applications}">
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="fas fa-inbox"></i>
                    </div>
                    <h3 class="mb-3">No Applications Found</h3>
                    <p class="text-muted mb-4">You haven't applied for any jobs yet.</p>
                    <a href="jobs" class="btn btn-primary btn-lg">
                        <i class="fas fa-search me-2"></i>
                        Browse Jobs
                    </a>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="applications-grid">
                    <c:forEach items="${applications}" var="app">
                        <div class="application-card" data-status="${app.status}">
                            <div class="job-header">
                                <div class="job-info">
                                    <h4>${app.jobTitle}</h4>
                                    <p class="company">
                                        <i class="fas fa-building"></i>
                                        ${app.companyName}
                                    </p>
                                </div>
                                <span class="status-badge status-${app.status.name().toLowerCase()}">
                                    ${app.status}
                                </span>
                            </div>
                            
                            <div class="application-details">
                                <div class="detail-item">
                                    <div class="detail-icon">
                                        <i class="fas fa-calendar-alt"></i>
                                    </div>
                                    <div class="detail-content">
                                        <h6>Applied Date</h6>
                                        <p><fmt:formatDate value="${app.applyDate}" pattern="MMM dd, yyyy"/></p>
                                    </div>
                                </div>
                                
                                <div class="detail-item">
                                    <div class="detail-icon">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                    <div class="detail-content">
                                        <h6>Last Updated</h6>
                                        <p><fmt:formatDate value="${app.applyDate}" pattern="MMM dd, yyyy"/></p>
                                    </div>
                                </div>
                                
                                <div class="detail-item">
                                    <div class="detail-icon">
                                        <i class="fas fa-id-card"></i>
                                    </div>
                                    <div class="detail-content">
                                        <h6>Application ID</h6>
                                        <p>#APP${app.applicationId}</p>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="application-footer">
                                <div class="application-id">
                                    <span class="text-muted" style="font-size: 12px;">
                                        Application ID: #APP${app.applicationId}
                                    </span>
                                </div>
                                <div class="application-actions">
                                    <a href="applications?mode=view&id=${app.applicationId}" 
                                       class="btn-action btn-view">
                                        <i class="fas fa-eye"></i>
                                        View Details
                                    </a>
                                    
                                    <c:if test="${app.status == 'Applied' or app.status == 'Reviewed'}">
                                        <a href="applications?mode=withdraw&id=${app.applicationId}" 
                                           class="btn-action btn-withdraw"
                                           onclick="return confirm('Are you sure you want to withdraw this application?')">
                                            <i class="fas fa-trash-alt"></i>
                                            Withdraw
                                        </a>
                                    </c:if>
                                    
                                    <c:if test="${app.status == 'Accepted'}">
                                        <button class="btn-action btn-success" style="background: #28a745; color: white; border: none;">
                                            <i class="fas fa-check"></i>
                                            Accept Offer
                                        </button>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        $(document).ready(function() {
            // Filter applications by status
            $('.filter-tab').on('click', function() {
                const filter = $(this).data('filter');
                
                // Update active tab
                $('.filter-tab').removeClass('active');
                $(this).addClass('active');
                
                // Navigate to filtered view
                if (filter === 'all') {
                    window.location.href = 'applications';
                } else {
                    window.location.href = 'applications?status=' + filter;
                }
            });
            
            // Smooth hover animations
            $('.application-card').hover(
                function() {
                    $(this).css('transform', 'translateY(-2px)');
                },
                function() {
                    $(this).css('transform', 'translateY(0)');
                }
            );
            
            // Accept offer functionality
            $('.btn-success').on('click', function(e) {
                e.preventDefault();
                const jobTitle = $(this).closest('.application-card').find('h4').text();
                if (confirm(`Accept offer for "${jobTitle}"?`)) {
                    // Here you would typically make an AJAX call to update the status
                    alert('Congratulations! Offer accepted. The employer will contact you soon.');
                }
            });
        });
    </script>
</body>
</html>