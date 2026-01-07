<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="com.google.gson.Gson" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - JobPortal</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <!-- DataTables -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom.css">
    <!-- In the head section, add this JavaScript to parse the data -->
    
	<script>
	// Parse chart data from server
	const chartMonths = ${chartMonths != null ? chartMonths : '[]'};
	const jobSeekerData = ${jobSeekerData != null ? jobSeekerData : '[]'};
	const employerData = ${employerData != null ? employerData : '[]'};
	const userDistributionJson = ${userDistribution != null ? gson.toJson(userDistribution) : '{}'};
	</script>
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
        
        .loading-spinner {
            display: none;
            text-align: center;
            padding: 20px;
        }
        
        .realtime-update {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: #2ecc71;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            display: none;
            z-index: 9999;
        }
    </style>
    
</head>
<body>
    <jsp:include page="sidebar.jsp" />
    
    <!-- Real-time update notification -->
    <div id="realtimeUpdate" class="realtime-update">
        <i class="fas fa-sync-alt me-2"></i> Data updated just now
    </div>

    <!-- Main Content -->
    <div class="admin-main">
        <!-- Header -->
        <div class="admin-header">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="mb-0">Dashboard Overview</h4>
                    <p class="text-muted mb-0">Welcome back, ${sessionScope.user.fullName}</p>
                </div>
                <div class="text-end">
                    <span class="text-muted me-3">
                        <i class="fas fa-sync-alt me-1"></i>
                        <span id="lastUpdated">Just now</span>
                    </span>
                    <span class="text-muted">
                        <i class="fas fa-calendar me-2"></i>
                        <span id="currentDate">
                            <fmt:formatDate value="<%= new java.util.Date() %>" pattern="EEE, MMM dd, yyyy" />
                        </span>
                    </span>
                </div>
            </div>
        </div>

        <!-- Loading Spinner -->
        <div id="loadingSpinner" class="loading-spinner">
            <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
            <p class="mt-2 text-muted">Loading real-time data...</p>
        </div>

        <!-- Statistics Cards -->
        <div id="statsContainer" class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="card stat-card border-start border-primary border-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted">Total Users</h6>
                                <h3 class="mb-0" id="totalUsers">${stats.totalUsers}</h3>
                                <small id="usersChange" class="text-success">
                                    <i class="fas fa-arrow-up me-1"></i> 
                                    <span id="usersPercent">${stats.userChangePercent}%</span> from last month
                                </small>
                            </div>
                            <div class="stat-icon text-primary">
                                <i class="fas fa-users"></i>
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
                                <h6 class="text-muted">Active Jobs</h6>
                                <h3 class="mb-0" id="activeJobs">${stats.activeJobs}</h3>
                                <small id="jobsChange" class="text-success">
                                    <i class="fas fa-arrow-up me-1"></i>
                                    <span id="jobsPercent">${stats.jobChangePercent}%</span> from last month
                                </small>
                            </div>
                            <div class="stat-icon text-success">
                                <i class="fas fa-briefcase"></i>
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
                                <h6 class="text-muted">Applications</h6>
                                <h3 class="mb-0" id="totalApplications">${stats.totalApplications}</h3>
                                <small id="appsChange" class="text-danger">
                                    <i class="fas fa-arrow-down me-1"></i>
                                    <span id="appsPercent">${stats.applicationChangePercent}%</span> from last month
                                </small>
                            </div>
                            <div class="stat-icon text-warning">
                                <i class="fas fa-file-alt"></i>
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
                                <h6 class="text-muted">Companies</h6>
                                <h3 class="mb-0" id="totalCompanies">${stats.totalCompanies}</h3>
                                <small id="companiesChange" class="text-success">
                                    <i class="fas fa-arrow-up me-1"></i>
                                    <span id="companiesPercent">${stats.companyChangePercent}%</span> from last month
                                </small>
                            </div>
                            <div class="stat-icon text-info">
                                <i class="fas fa-building"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Row -->
        <div class="row g-4 mb-4">
            <div class="col-md-8">
                <div class="chart-container" style="height: 300px;">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="mb-0">User Registration Trend</h5>
                        <div class="btn-group">
                            <button class="btn btn-sm btn-outline-secondary active" data-period="week">Week</button>
                            <button class="btn btn-sm btn-outline-secondary" data-period="month">Month</button>
                            <button class="btn btn-sm btn-outline-secondary" data-period="year">Year</button>
                        </div>
                    </div>
                    <canvas id="userGrowthChart"></canvas>
                </div>
            </div>
            <div class="col-md-4">
                <div class="chart-container" style="height: 300px;">
                    <h5 class="mb-3">User Distribution</h5>
                    <canvas id="userDistributionChart"></canvas>
                </div>
            </div>
        </div>

        <!-- Recent Activity -->
        <div class="row">
            <div class="col-12">
                <div class="table-container">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="mb-0">Recent User Registrations</h5>
                        <div>
                            <button id="refreshUsers" class="btn btn-sm btn-outline-secondary me-2">
                                <i class="fas fa-sync-alt"></i> Refresh
                            </button>
                            <a href="${pageContext.request.contextPath}/admin?action=manageusers" class="btn btn-sm btn-outline-primary">
                                View All <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                    
                    <div class="table-responsive">
                        <table class="table table-hover" id="recentUsersTable">
                            <thead>
                                <tr>
                                    <th>User</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Joined Date</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody id="usersTableBody">
                                <c:choose>
                                    <c:when test="${not empty recentUsers}">
                                        <c:forEach var="user" items="${recentUsers}">
                                            <tr data-user-id="${user.id}">
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                       
                                                        <div>
                                                            <h6 class="mb-0">${user.fullName}</h6>
                                                            <small class="text-muted">@${user.username}</small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>${user.email}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${user.role=='JOBSEEKER'}">
                                                            <span class="badge bg-primary">Job Seeker</span>
                                                        </c:when>
                                                        <c:when test="${user.role == 'EMPLOYER'}">
                                                            <span class="badge bg-success">Employer</span>
                                                        </c:when>
                                                        <c:when test="${user.role == 'ADMIN'}">
                                                            <span class="badge bg-danger">Admin</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">${user.role}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${user.created_at}" pattern="MMM dd, yyyy" />
                                                </td>
                                                
                                                <td>
                                                    <div class="btn-group" role="group">
                                                        <button class="btn btn-sm btn-outline-primary view-user" 
                                                                title="View" data-user-id="${user.id}">
                                                            <i class="fas fa-eye"></i>
                                                        </button>
                                                        
                                                        <button class="btn btn-sm btn-outline-danger delete-user" 
                                                                title="Delete" data-user-id="${user.id}">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" class="text-center text-muted py-4">
                                                No recent users found
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap & jQuery JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
$(document).ready(function() {
    let userGrowthChart = null;
    let userDistributionChart = null;
    let autoRefreshInterval = null;
    
    // Initialize DataTable for recent users
    const usersTable = $('#recentUsersTable').DataTable({
        pageLength: 5,
        order: [[3, 'desc']],
        language: {
            search: "Search users:",
            lengthMenu: "Show _MENU_ entries",
            info: "Showing _START_ to _END_ of _TOTAL_ users"
        }
    });
    
    // Add missing getStatusBadge function
    function getStatusBadge(status) {
        const statusMap = {
            'ACTIVE': 'success',
            'PENDING': 'warning',
            'SUSPENDED': 'danger',
            'INACTIVE': 'secondary'
        };
        const badgeClass = statusMap[status] || 'secondary';
        return '<span class="badge bg-' + badgeClass + '">' + status + '</span>';
    }
    
    // Load initial charts
    loadCharts();
    updateLastUpdated();
    
    // Set up auto-refresh (every 2 minutes)
    startAutoRefresh(120000);
    
    // Refresh button click handler
    $('#refreshUsers').click(function() {
        refreshAllData();
    });
    
    // Chart period selector
    $('[data-period]').click(function() {
        $('[data-period]').removeClass('active');
        $(this).addClass('active');
        const period = $(this).data('period');
        loadChartData(period);
    });
    
    // User action handlers
    $(document).on('click', '.view-user', function() {
        const userId = $(this).data('user-id');
        viewUser(userId);
    });
    
    $(document).on('click', '.edit-user', function() {
        const userId = $(this).data('user-id');
        editUser(userId);
    });
    
    $(document).on('click', '.delete-user', function() {
        const userId = $(this).data('user-id');
        deleteUser(userId);
    });
    
    // Functions
    function showLoading(show) {
        if (show) {
            $('#loadingSpinner').show();
            $('#statsContainer').hide();
        } else {
            $('#loadingSpinner').hide();
            $('#statsContainer').show();
        }
    }
    
    function showRealtimeNotification() {
        $('#realtimeUpdate').fadeIn(300).delay(3000).fadeOut(300);
    }
    
    function updateLastUpdated() {
        const now = new Date();
        const timeString = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
        $('#lastUpdated').text(`Last updated: ${timeString}`);
    }
    
    function startAutoRefresh(interval) {
        if (autoRefreshInterval) {
            clearInterval(autoRefreshInterval);
        }
        autoRefreshInterval = setInterval(refreshAllData, interval);
    }
    
    function refreshAllData() {
        showLoading(true);
        
        // Fetch updated stats
        $.ajax({
            url: '${pageContext.request.contextPath}/admin?action=statsapt',
            type: 'GET',
            dataType: 'json',
            success: function(stats) {
                updateStats(stats);
            },
            error: function(xhr, status, error) {
                console.error('Failed to fetch stats:', error);
                // Use fallback data from page
                const serverStats = {
                    totalUsers: ${stats.totalUsers},
                    activeJobs: ${stats.activeJobs},
                    totalApplications: ${stats.totalApplications},
                    totalCompanies: ${stats.totalCompanies},
                    userChangePercent: ${stats.userChangePercent},
                    jobChangePercent: ${stats.jobChangePercent},
                    applicationChangePercent: ${stats.applicationChangePercent},
                    companyChangePercent: ${stats.companyChangePercent}
                };
                updateStats(serverStats);
            }
        });
        
        // Fetch recent users
        $.ajax({
            url: '${pageContext.request.contextPath}/admin?action=recentuserapi',
            type: 'GET',
            dataType: 'json',
            success: function(users) {
                updateUsersTable(users);
            },
            error: function(xhr, status, error) {
                console.error('Failed to fetch recent users:', error);
            }
        });
        
        // Reload charts
        loadChartData('month');
        
        showLoading(false);
        updateLastUpdated();
        showRealtimeNotification();
    }
    
    function updateStats(stats) {
        $('#totalUsers').text(stats.totalUsers || 0);
        $('#activeJobs').text(stats.activeJobs || 0);
        $('#totalApplications').text(stats.totalApplications || 0);
        $('#totalCompanies').text(stats.totalCompanies || 0);
        
        // Update percentage changes
        updateChangeIndicator('#usersChange', '#usersPercent', stats.userChangePercent);
        updateChangeIndicator('#jobsChange', '#jobsPercent', stats.jobChangePercent);
        updateChangeIndicator('#appsChange', '#appsPercent', stats.applicationChangePercent);
        updateChangeIndicator('#companiesChange', '#companiesPercent', stats.companyChangePercent);
    }
    
    function updateChangeIndicator(selector, percentSelector, percent) {
        const $indicator = $(selector);
        const $percent = $(percentSelector);
        
        $percent.text(Math.abs(percent) + '%');
        
        if (percent > 0) {
            $indicator.removeClass('text-danger').addClass('text-success');
            $indicator.find('i').removeClass('fa-arrow-down').addClass('fa-arrow-up');
        } else if (percent < 0) {
            $indicator.removeClass('text-success').addClass('text-danger');
            $indicator.find('i').removeClass('fa-arrow-up').addClass('fa-arrow-down');
        } else {
            $indicator.removeClass('text-success text-danger').addClass('text-muted');
            $indicator.find('i').removeClass('fa-arrow-up fa-arrow-down');
        }
    }
    
    function updateUsersTable(users) {
        const tbody = $('#usersTableBody');
        tbody.empty();
        
        if (users && users.length > 0) {
            users.forEach(function(user) {
                const row = createUserRow(user);
                tbody.append(row);
            });
        } else {
            tbody.append('<tr><td colspan="6" class="text-center text-muted py-4">No recent users found</td></tr>');
        }
        
        usersTable.draw();
    }
    
    function createUserRow(user) {
        const joinDate = user.created_at ? new Date(user.created_at).toLocaleDateString('en-US', {
            month: 'short',
            day: 'numeric',
            year: 'numeric'
        }) : 'N/A';
        
        const roleBadge = getRoleBadge(user.role);
        const statusBadge = '<span class="badge bg-success">Active</span>'; // Assuming all users are active
        
        return `
            <tr data-user-id="\${user.id}">
                <td>
                    <div class="d-flex align-items-center">
                        <div class="user-avatar me-3">
                            \${user.fullName ? user.fullName.charAt(0).toUpperCase() : 'U'}
                        </div>
                        <div>
                            <h6 class="mb-0">\${user.fullName || 'N/A'}</h6>
                            <small class="text-muted">@\${user.username || 'N/A'}</small>
                        </div>
                    </div>
                </td>
                <td>\${user.email || 'N/A'}</td>
                <td>\${roleBadge}</td>
                <td>\${joinDate}</td>
                <td>\${statusBadge}</td>
                <td>
                    <div class="btn-group" role="group">
                        <button class="btn btn-sm btn-outline-primary view-user" 
                                title="View" data-user-id="${user.id}">
                            <i class="fas fa-eye"></i>
                        </button>
                        <button class="btn btn-sm btn-outline-warning edit-user" 
                                title="Edit" data-user-id="${user.id}">
                            <i class="fas fa-edit"></i>
                        </button>
                        <button class="btn btn-sm btn-outline-danger delete-user" 
                                title="Delete" data-user-id="${user.id}">
                            <i class="fas fa-trash"></i>
                        </button>
                    </div>
                </td>
            </tr>
        `;
    }
    
    function getRoleBadge(role) {
        switch(role) {
            case 'JOBSEEKER':
                return '<span class="badge bg-primary">Job Seeker</span>';
            case 'EMPLOYER':
                return '<span class="badge bg-success">Employer</span>';
            case 'ADMIN':
                return '<span class="badge bg-danger">Admin</span>';
            default:
                return '<span class="badge bg-secondary">' + (role || 'Unknown') + '</span>';
        }
    }
    
    function loadCharts() {
        loadChartData('month');
        loadDistributionChart();
    }
    
    function loadChartData(period) {
        $.ajax({
            url: '${pageContext.request.contextPath}/admin?action=chartdataapi',
            type: 'GET',
            data: { period: period },
            dataType: 'json',
            success: function(data) {
                updateGrowthChart(data);
            },
            error: function(xhr, status, error) {
                console.error('Failed to load chart data:', error);
                // Use fallback data from page attributes
                try {
                    const months = JSON.parse('${chartMonths}');
                    const jobSeekerData = JSON.parse('${jobSeekerData}');
                    const employerData = JSON.parse('${employerData}');
                    
                    const fallbackData = {
                        labels: months,
                        jobSeekers: jobSeekerData,
                        employers: employerData
                    };
                    updateGrowthChart(fallbackData);
                } catch(e) {
                    loadSampleChartData();
                }
            }
        });
    }
    
    function updateGrowthChart(data) {
        const ctx = document.getElementById('userGrowthChart');
        if (!ctx) return;
        
        if (userGrowthChart) {
            userGrowthChart.destroy();
        }
        
        userGrowthChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: data.months || data.labels || [],
                datasets: [{
                    label: 'Job Seekers',
                    data: data.jobSeekerData || data.jobSeekers || [],
                    borderColor: '#3498db',
                    backgroundColor: 'rgba(52, 152, 219, 0.1)',
                    borderWidth: 2,
                    tension: 0.4,
                    fill: true
                }, {
                    label: 'Employers',
                    data: data.employerData || data.employers || [],
                    borderColor: '#2ecc71',
                    backgroundColor: 'rgba(46, 204, 113, 0.1)',
                    borderWidth: 2,
                    tension: 0.4,
                    fill: true
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'top',
                    },
                    tooltip: {
                        mode: 'index',
                        intersect: false
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            precision: 0
                        }
                    }
                }
            }
        });
    }
    
    function loadDistributionChart() {
        $.ajax({
            url: '${pageContext.request.contextPath}/admin?action=userdistributionapi',
            type: 'GET',
            dataType: 'json',
            success: function(data) {
                updateDistributionChart(data);
            },
            error: function(xhr, status, error) {
                console.error('Failed to load distribution data:', error);
                // Use fallback data from page attribute
                try {
                    const distribution = JSON.parse('${userDistributionJson}');
                    updateDistributionChart(distribution);
                } catch(e) {
                    loadSampleDistributionData();
                }
            }
        });
    }
    
    function updateDistributionChart(data) {
        const ctx = document.getElementById('userDistributionChart');
        if (!ctx) return;
        
        if (userDistributionChart) {
            userDistributionChart.destroy();
        }
        
        const labels = [];
        const values = [];
        const colors = [];
        
        if (data) {
            Object.keys(data).forEach(function(role) {
                labels.push(role.replace('_', ' '));
                values.push(data[role]);
                
                // Assign colors based on role
                if (role.includes('JOBSEEKER') || role.includes('JOB_SEEKER')) {
                    colors.push('#3498db');
                } else if (role.includes('EMPLOYER')) {
                    colors.push('#2ecc71');
                } else if (role.includes('ADMIN')) {
                    colors.push('#e74c3c');
                } else {
                    colors.push('#f39c12');
                }
            });
        }
        
        userDistributionChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: labels,
                datasets: [{
                    data: values,
                    backgroundColor: colors,
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                const label = context.label || '';
                                const value = context.raw || 0;
                                const total = context.dataset.data.reduce((a, b) => a + b, 0);
                                const percentage = Math.round((value / total) * 100);
                                return `${label}: ${value} (${percentage}%)`;
                            }
                        }
                    }
                }
            }
        });
    }
    
    function loadSampleChartData() {
        // Fallback sample data
        const sampleData = {
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
            jobSeekers: [65, 78, 90, 120, 150, 180],
            employers: [12, 15, 18, 22, 25, 30]
        };
        updateGrowthChart(sampleData);
    }
    
    function loadSampleDistributionData() {
        // Fallback sample data
        const sampleData = {
            'JOBSEEKER': 180,
            'EMPLOYER': 30,
            'ADMIN': 5
        };
        updateDistributionChart(sampleData);
    }
    
    function viewUser(userId) {
        window.location.href = '${pageContext.request.contextPath}/admin?action=viewUser?id=' + userId;
    }
    
    
    
    function deleteUser(userId) {
        if (confirm('Are you sure you want to delete this user?')) {
            $.ajax({
                url: '${pageContext.request.contextPath}/admin?action=deleteuserapi',
                type: 'POST',
                data: { userId: userId },
                success: function(response) {
                    refreshAllData();
                },
                error: function() {
                    alert('Failed to delete user');
                }
            });
        }
    }
    
    // Initialize with server data if available
    const serverStats = {
        totalUsers: ${stats.totalUsers},
        activeJobs: ${stats.activeJobs},
        totalApplications: ${stats.totalApplications},
        totalCompanies: ${stats.totalCompanies},
        userChangePercent: ${stats.userChangePercent},
        jobChangePercent: ${stats.jobChangePercent},
        applicationChangePercent: ${stats.applicationChangePercent},
        companyChangePercent: ${stats.companyChangePercent}
    };
    updateStats(serverStats);
});
</script>
</body>
</html>