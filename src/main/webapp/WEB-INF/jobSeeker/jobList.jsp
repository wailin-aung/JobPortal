<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Jobs - JobPortal</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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
        
        /* Ultra Compact Sidebar */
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
        
        .compact-sidebar:hover {
            width: 220px;
            box-shadow: 5px 0 20px rgba(0,0,0,0.08);
        }
        
        .sidebar-brand {
            padding: 20px 15px;
            border-bottom: 1px solid #f0f0f0;
            height: 70px;
        }
        
        .brand-icon {
            font-size: 24px;
            color: var(--primary);
            width: 40px;
        }
        
        .brand-text {
            opacity: 0;
            white-space: nowrap;
            margin-left: 15px;
            font-weight: 700;
            color: var(--dark);
            transition: opacity 0.2s;
        }
        
        .compact-sidebar:hover .brand-text {
            opacity: 1;
        }
        
        /* Sidebar Navigation */
        .sidebar-nav {
            padding: 15px 10px;
        }
        
        .nav-item {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            border-radius: 10px;
            color: var(--gray);
            text-decoration: none;
            margin-bottom: 5px;
            white-space: nowrap;
            transition: all 0.2s;
        }
        
        .nav-item:hover {
            background: rgba(67, 97, 238, 0.08);
            color: var(--primary);
        }
        
        .nav-item.active {
            background: var(--primary);
            color: white;
        }
        
        .nav-icon {
            width: 40px;
            font-size: 18px;
            text-align: center;
        }
        
        .nav-text {
            opacity: 0;
            font-size: 14px;
            font-weight: 500;
            transition: opacity 0.2s;
        }
        
        .compact-sidebar:hover .nav-text {
            opacity: 1;
        }
        
        /* Main Content */
        .main-content {
            margin-left: 250px;
            padding: 20px;
            transition: margin-left 0.3s;
        }
        
        .compact-sidebar:hover ~ .main-content {
            margin-left: 220px;
        }
        
        /* Ultra Compact Header */
        .compact-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eaeaea;
        }
        
        .page-title h1 {
            font-size: 24px;
            font-weight: 700;
            margin: 0;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .page-title p {
            font-size: 13px;
            color: var(--gray);
            margin: 5px 0 0;
        }
        
        /* Compact Search Bar */
        .compact-search-bar {
            background: white;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border: 1px solid #f0f0f0;
        }
        
        .search-row {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 10px;
            align-items: center;
        }
        
        .search-input-group {
            position: relative;
        }
        
        .search-input {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            background: #fafafa;
            transition: all 0.2s;
        }
        
        .search-input:focus {
            outline: none;
            border-color: var(--primary);
            background: white;
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.1);
        }
        
        .search-input-icon {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
            font-size: 14px;
        }
        
        .search-btn {
            padding: 10px 20px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
        }
        
        .search-btn:hover {
            background: var(--secondary);
            transform: translateY(-1px);
        }
        
        /* Quick Filter Chips */
        .quick-filters {
            display: flex;
            gap: 8px;
            margin-bottom: 15px;
            overflow-x: auto;
            padding-bottom: 5px;
            -webkit-overflow-scrolling: touch;
        }
        
        .quick-filters::-webkit-scrollbar {
            height: 3px;
        }
        
        .filter-chip {
            padding: 8px 15px;
            background: white;
            border: 1px solid #e0e0e0;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            color: var(--gray);
            cursor: pointer;
            transition: all 0.2s;
            white-space: nowrap;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .filter-chip:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
        
        .filter-chip.active {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }
        
        /* Stats Mini */
        .stats-mini {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .stat-mini {
            background: white;
            border-radius: 10px;
            padding: 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.04);
            border: 1px solid #f0f0f0;
        }
        
        .stat-icon {
            width: 32px;
            height: 32px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
        }
        
        .stat-content h4 {
            font-size: 16px;
            font-weight: 700;
            margin: 0;
            color: var(--dark);
        }
        
        .stat-content p {
            font-size: 11px;
            color: var(--gray);
            margin: 2px 0 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        /* Ultra Compact Job Cards */
        .jobs-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        
        .job-card-compact {
            background: white;
            border-radius: 10px;
            padding: 15px;
            border: 1px solid #f0f0f0;
            transition: all 0.2s;
            cursor: pointer;
            position: relative;
        }
        
        .job-card-compact:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            border-color: var(--primary);
        }
        
        .job-header-compact {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 10px;
        }
        
        .job-title-company {
            flex: 1;
            min-width: 0;
        }
        
        .job-title {
            font-size: 15px;
            font-weight: 600;
            color: var(--dark);
            margin: 0 0 3px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        .company-name {
            font-size: 12px;
            color: var(--gray);
            margin: 0;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        .job-badge-compact {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 10px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            white-space: nowrap;
        }
        
        .job-details-compact {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin: 10px 0;
            padding: 10px 0;
            border-top: 1px solid #f5f5f5;
            border-bottom: 1px solid #f5f5f5;
        }
        
        .detail-compact {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .detail-icon-compact {
            width: 24px;
            height: 24px;
            border-radius: 6px;
            background: rgba(67, 97, 238, 0.08);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            color: var(--primary);
            flex-shrink: 0;
        }
        
        .detail-content-compact h6 {
            font-size: 10px;
            color: var(--gray);
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .detail-content-compact p {
            font-size: 12px;
            font-weight: 600;
            color: var(--dark);
            margin: 2px 0 0;
            white-space: nowrap;
        }
        
        .job-footer-compact {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 10px;
        }
        
        .job-salary-compact {
            font-size: 14px;
            font-weight: 700;
            color: var(--success);
        }
        
        .job-actions-compact {
            display: flex;
            gap: 8px;
        }
        
        .btn-action-compact {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .btn-view-compact {
            background: transparent;
            border: 1px solid #e0e0e0;
            color: var(--gray);
        }
        
        .btn-view-compact:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
        
        .btn-apply-compact {
            background: var(--primary);
            border: 1px solid var(--primary);
            color: white;
        }
        
        .btn-apply-compact:hover {
            background: var(--secondary);
            transform: translateY(-1px);
        }
        
        /* Empty State Compact */
        .empty-state-compact {
            text-align: center;
            padding: 40px 20px;
        }
        
        .empty-icon {
            width: 60px;
            height: 60px;
            background: rgba(67, 97, 238, 0.08);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            color: var(--primary);
            font-size: 24px;
        }
        
        /* Pagination Compact */
        .pagination-compact {
            display: flex;
            justify-content: center;
            gap: 5px;
            margin-top: 20px;
        }
        
        .page-btn-compact {
            width: 32px;
            height: 32px;
            border-radius: 6px;
            border: 1px solid #e0e0e0;
            background: white;
            color: var(--dark);
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }
        
        .page-btn-compact:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
        
        .page-btn-compact.active {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }
        
        /* Results Bar */
        .results-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
            font-size: 13px;
        }
        
        .results-count {
            color: var(--gray);
        }
        
        .sort-select {
            padding: 6px 10px;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 12px;
            color: var(--dark);
            background: white;
            cursor: pointer;
        }
        
        /* Mobile Responsive */
        @media (max-width: 768px) {
            .compact-sidebar {
                width: 0;
                display: none;
            }
            
            .main-content {
                margin-left: 0;
                padding: 15px;
            }
            
            .search-row {
                grid-template-columns: 1fr;
            }
            
            .stats-mini {
                grid-template-columns: 1fr;
            }
            
            .job-details-compact {
                grid-template-columns: 1fr;
                gap: 8px;
            }
            
            .mobile-menu-btn {
                display: block;
                position: fixed;
                top: 15px;
                left: 15px;
                z-index: 100;
                background: var(--primary);
                color: white;
                border: none;
                width: 40px;
                height: 40px;
                border-radius: 8px;
                cursor: pointer;
            }
        }
    </style>
</head>
<body>
    <!-- Mobile Menu Button -->
        <jsp:include page="sidebar.jsp" />
        
    <!-- Main Content -->
    <div class="main-content">
        <!-- Header -->
        <div class="compact-header">
            <div class="page-title">
                <h1>Browse Jobs</h1>
                <p>Discover opportunities that match your skills</p>
            </div>
            <div class="user-notification">
                <button class="btn btn-sm btn-outline-primary">
                    <i class="fas fa-bell"></i>
                </button>
            </div>
        </div>
        
        <!-- Mini Stats -->
        <div class="stats-mini">
            <div class="stat-mini">
                <div class="stat-icon" style="background: rgba(67, 97, 238, 0.1); color: var(--primary);">
                    <i class="fas fa-briefcase"></i>
                </div>
                <div class="stat-content">
                    <h4>${jobs.all}</h4>
                    <p>Jobs</p>
                </div>
            </div>
            <div class="stat-mini">
                <div class="stat-icon" style="background: rgba(76, 201, 240, 0.1); color: var(--success);">
                    <i class="fas fa-building"></i>
                </div>
                <div class="stat-content">
                    <h4>${companyCount.all}</h4>
                    <p>Companies</p>
                </div>
            </div>
            <div class="stat-mini">
                <div class="stat-icon" style="background: rgba(247, 37, 133, 0.1); color: var(--accent);">
                    <i class="fas fa-bolt"></i>
                </div>
                <div class="stat-content">
                    <h4>${jobs.recentJobs}</h4>
                    <p>RecentJobs</p>
                </div>
            </div>
        </div>
        
        <!-- Search Bar -->
        <!-- Search Bar -->
			<div class="compact-search-bar">
			    <form action="jobs" method="get" class="search-row">
			        <!-- Don't add mode=search here, let the controller decide -->
			        <div class="search-input-group">
			            <i class="fas fa-search search-input-icon"></i>
			            <input type="text" name="keyword" class="search-input" 
			                   placeholder="Job title or keyword" 
			                   value="${param.keyword}">
			        </div>
			        
			        <div class="search-input-group">
			            <i class="fas fa-map-marker-alt search-input-icon"></i>
			            <input type="text" name="location" class="search-input" 
			                   placeholder="Location" 
			                   value="${param.location}">
			        </div>
			        
			        <!-- Hidden fields to preserve other filters -->
			        <c:if test="${not empty param.jobType}">
			            <input type="hidden" name="jobType" value="${param.jobType}">
			        </c:if>
			        <c:if test="${not empty param.sortBy}">
			            <input type="hidden" name="sortBy" value="${param.sortBy}">
			        </c:if>
			        
			        <button type="submit" class="search-btn">
			            <i class="fas fa-search"></i>
			            Search
			        </button>
			    </form>
			</div>
        
        <!-- Quick Filters -->
        
        
        <!-- Results Bar -->
        <div class="results-bar">
            <div class="results-count">
                <c:choose>
                    <c:when test="${not empty jobs}">
                        ${jobList.size()} of ${job.all} jobs
                    </c:when>
                    <c:otherwise>
                        0 jobs
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="sort-dropdown">
                <select class="sort-select" onchange="applySort(this)">
                    <option value="date" ${param.sortBy == 'date' or empty param.sortBy ? 'selected' : ''}>Newest</option>
                    <option value="salaryDesc" ${param.sortBy == 'salaryDesc' ? 'selected' : ''}>Salary: High to Low</option>
                    <option value="salaryAsc" ${param.sortBy == 'salaryAsc' ? 'selected' : ''}>Salary: Low to High</option>
                </select>
            </div>
        </div>
        
        <!-- Jobs List -->
        <c:choose>
            <c:when test="${empty jobs}">
                <div class="empty-state-compact">
                    <div class="empty-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h4 class="mb-2" style="font-size: 16px;">No jobs found</h4>
                    <p class="text-muted mb-3" style="font-size: 13px;">Try adjusting your search criteria</p>
                    <a href="jobs" class="btn btn-sm btn-primary">
                        <i class="fas fa-redo me-1"></i>
                        Reset Search
                    </a>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="jobs-list">
                    <c:forEach items="${jobList}" var="job" varStatus="status">
                        <div class="job-card-compact" onclick="showJobDetails(${job.jobId})">
                            <div class="job-header-compact">
                                <div class="job-title-company">
                                    <h3 class="job-title">${job.title}</h3>
                                    <p class="company-name">${job.companyId}</p>
                                </div>
                                <span class="job-badge-compact" style="
                                    background: ${job.jobType == 'remote' ? 'rgba(67, 97, 238, 0.1)' : 
                                               job.jobType == 'fulltime' ? 'rgba(76, 201, 240, 0.1)' :
                                               job.jobType == 'contract' ? 'rgba(247, 37, 133, 0.1)' : 'rgba(108, 117, 125, 0.1)'};
                                    color: ${job.jobType == 'remote' ? 'var(--primary)' : 
                                           job.jobType == 'fulltime' ? 'var(--success)' :
                                           job.jobType == 'contract' ? 'var(--accent)' : 'var(--gray)'};
                                ">
                                    ${job.jobType}
                                </span>
                            </div>
                            
                            <div class="job-details-compact">
                                <div class="detail-compact">
                                    <div class="detail-icon-compact">
                                        <i class="fas fa-map-marker-alt"></i>
                                    </div>
                                    <div class="detail-content-compact">
                                        <h6>Location</h6>
                                        <p>${job.location}</p>
                                    </div>
                                </div>
                                
                                <div class="detail-compact">
                                    <div class="detail-icon-compact">
                                        <i class="fas fa-calendar-alt"></i>
                                    </div>
                                    <div class="detail-content-compact">
                                        <h6>Posted</h6>
                                        <p><fmt:formatDate value="${job.postedDate}" pattern="MMM dd"/></p>
                                    </div>
                                </div>
                                
                                <div class="detail-compact">
                                    <div class="detail-icon-compact">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                    <div class="detail-content-compact">
                                        <h6>Type</h6>
                                        <p>
                                            <c:choose>
                                                <c:when test="${job.postedDate.time > (System.currentTimeMillis() - 86400000 * 2)}">
                                                    <span style="color: var(--accent);">New</span>
                                                </c:when>
                                                <c:otherwise>Regular</c:otherwise>
                                            </c:choose>
                                        </p>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="job-footer-compact">
                                <div class="job-salary-compact">
                                    <fmt:formatNumber value="${job.salary}" pattern="#,##0"/>MMK
                                </div>
                                <div class="job-actions-compact">
                                    <button class="btn-action-compact btn-view-compact" onclick="event.stopPropagation(); showJobDetails(${job.jobId})">
                                        <i class="fas fa-eye"></i>
                                        View
                                    </button>
                                    <form action="jobs?mode=apply" method="post" class="d-inline" onclick="event.stopPropagation();">
                                        <input type="hidden" name="jobId" value="${job.jobId}">
                                        <button type="submit" class="btn-action-compact btn-apply-compact">
                                            <i class="fas fa-paper-plane"></i>
                                            Apply
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <!-- Pagination -->
                <c:if test="${totalPages > 1}">
                    <div class="pagination-compact">
                        <c:if test="${currentPage > 1}">
                            <a href="?page=${currentPage - 1}&keyword=${param.keyword}&location=${param.location}&category=${param.category}&jobType=${param.jobType}&minSalary=${param.minSalary}&sortBy=${param.sortBy}"
                               class="page-btn-compact">
                                <i class="fas fa-chevron-left"></i>
                            </a>
                        </c:if>
                        
                        <c:forEach begin="1" end="${Math.min(totalPages, 5)}" var="i">
                            <a href="?page=${i}&keyword=${param.keyword}&location=${param.location}&category=${param.category}&jobType=${param.jobType}&minSalary=${param.minSalary}&sortBy=${param.sortBy}"
                               class="page-btn-compact ${i == currentPage ? 'active' : ''}">
                                ${i}
                            </a>
                        </c:forEach>
                        
                        <c:if test="${totalPages > 5}">
                            <span class="page-btn-compact">...</span>
                            <a href="?page=${totalPages}&keyword=${param.keyword}&location=${param.location}&category=${param.category}&jobType=${param.jobType}&minSalary=${param.minSalary}&sortBy=${param.sortBy}"
                               class="page-btn-compact">
                                ${totalPages}
                            </a>
                        </c:if>
                        
                        <c:if test="${currentPage < totalPages}">
                            <a href="?page=${currentPage + 1}&keyword=${param.keyword}&location=${param.location}&category=${param.category}&jobType=${param.jobType}&minSalary=${param.minSalary}&sortBy=${param.sortBy}"
                               class="page-btn-compact">
                                <i class="fas fa-chevron-right"></i>
                            </a>
                        </c:if>
                    </div>
                </c:if>
            </c:otherwise>
        </c:choose>
    </div>
    
    <!-- Job Details Modal -->
    <div class="modal fade" id="jobModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header border-0 pb-0 pt-3 px-3">
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body px-3 pb-3" id="jobModalContent">
                    <!-- Content loaded via AJAX -->
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Mobile sidebar toggle
        
            
            
        
        // Apply sort
        // Apply sort
		function applySort(select) {
		    const url = new URL(window.location.href);
		    
		    // Get current parameters
		    const params = new URLSearchParams(window.location.search);
		    
		    // Update or add sortBy parameter
		    params.set('sortBy', select.value);
		    
		    // Update the URL
		    window.location.href = 'jobs?' + params.toString();
		}
        
        // View job details
        function showJobDetails(jobId) {
            fetch('jobs?mode=view&jobId=' + jobId)
                .then(response => response.text())
                .then(html => {
                    document.getElementById('jobModalContent').innerHTML = html;
                    new bootstrap.Modal(document.getElementById('jobModal')).show();
                })
                .catch(error => {
                    console.error('Error:', error);
                    document.getElementById('jobModalContent').innerHTML = 
                        '<div class="alert alert-danger p-2">Error loading details</div>';
                });
        }
        
        // Quick filter chip click
        document.querySelectorAll('.filter-chip').forEach(chip => {
            chip.addEventListener('click', function(e) {
                if (this.getAttribute('href') === 'jobs') {
                    e.preventDefault();
                    window.location.href = 'jobs';
                }
            });
        });
        
        // Enter key search
        document.querySelectorAll('.search-input').forEach(input => {
            input.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    this.closest('form').submit();
                }
            });
        });
        
     // Enhanced apply function
        function applyForJob(jobId, jobTitle, companyName) {
    console.log("Applying for job:", jobId);
    
    // Find the apply button
    const applyBtn = document.querySelector(`[data-job-id="${jobId}"]`) || 
                     document.getElementById(`applyBtn-${jobId}`);
    
    if (!applyBtn) {
        console.error("Apply button not found");
        alert("Error: Cannot find apply button");
        return;
    }
    
    // Save original button state
    const originalText = applyBtn.innerHTML;
    const originalClass = applyBtn.className;
    
    // Show loading state on button
    applyBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i> Applying...';
    applyBtn.disabled = true;
    
    // Show loading in modal
    document.getElementById('jobModalContent').innerHTML = 
        '<div class="text-center p-5">' +
        '<div class="spinner-border text-primary mb-3" style="width: 3rem; height: 3rem;" role="status">' +
        '<span class="visually-hidden">Loading...</span>' +
        '</div>' +
        '<h5 class="mt-3">Submitting Application</h5>' +
        '<p class="text-muted">Please wait while we process your application...</p>' +
        '</div>';
    
    // Show modal
    const modal = new bootstrap.Modal(document.getElementById('jobModal'));
    modal.show();
    
    // Submit application via AJAX
    const formData = new FormData();
    formData.append('jobId', jobId);
    
    fetch('jobs?mode=apply', {  // Make sure this matches your servlet mapping
        method: 'POST',
        body: formData,
        headers: {
            'X-Requested-With': 'XMLHttpRequest'
        }
    })
    .then(response => {
        console.log("Response status:", response.status);
        if (!response.ok) {
            throw new Error('Network response was not ok: ' + response.status);
        }
        return response.text();
    })
    .then(html => {
        console.log("Received HTML:", html.substring(0, 200) + "...");
        
        // Update modal content with response
        document.getElementById('jobModalContent').innerHTML = html;
        
        // Check response type and update button accordingly
        if (html.includes('Application Submitted') || 
            html.includes('Already Applied') ||
            html.includes('alert-success') ||
            html.includes('alert-info')) {
            
            // Success or already applied - disable button
            applyBtn.innerHTML = '<i class="fas fa-check me-1"></i> Applied';
            applyBtn.className = originalClass.replace('btn-primary', 'btn-success');
            applyBtn.disabled = true;
            
            // Remove onclick handler to prevent re-application
            applyBtn.onclick = null;
            applyBtn.removeAttribute('onclick');
            
        } else {
            // Error occurred - reset button
            applyBtn.innerHTML = originalText;
            applyBtn.disabled = false;
        }
        
        // Add close button functionality if not present
        setTimeout(() => {
            const closeBtn = document.querySelector('#jobModalContent button[data-bs-dismiss="modal"]');
            if (closeBtn) {
                closeBtn.addEventListener('click', function() {
                    modal.hide();
                });
            }
            
            // Add event listener for "View Applications" link
            const viewAppsLink = document.querySelector('#jobModalContent a[href="applications"]');
            if (viewAppsLink) {
                viewAppsLink.addEventListener('click', function(e) {
                    modal.hide();
                    // Navigation will be handled by the link itself
                });
            }
        }, 100);
        
    })
    .catch(error => {
        console.error('Error:', error);
        
        // Show error in modal
        document.getElementById('jobModalContent').innerHTML = 
            '<div class="alert alert-danger">' +
            '<div class="d-flex align-items-center">' +
            '<div class="me-3">' +
            '<i class="fas fa-exclamation-circle fa-2x"></i>' +
            '</div>' +
            '<div>' +
            '<h5 class="alert-heading mb-1">Network Error</h5>' +
            '<p class="mb-0">Failed to connect to server. Please check your internet connection and try again.</p>' +
            '</div>' +
            '</div>' +
            '<div class="text-center mt-3">' +
            '<button class="btn btn-outline-primary" data-bs-dismiss="modal">Close</button>' +
            '</div>' +
            '</div>';
        
        // Reset button
        applyBtn.innerHTML = originalText;
        applyBtn.disabled = false;
    });
}

        // Update your apply button in job cards to use this function
        // In your job card HTML:
        
    </script>
</body>
</html>