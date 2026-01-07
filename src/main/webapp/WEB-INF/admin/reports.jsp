<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports - Admin Panel</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <!-- Date Range Picker -->
    <link rel="stylesheet" type="text/css" href="https://cdn.jsdelivr.net/npm/daterangepicker/daterangepicker.css" />
    <!-- DataTables -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom.css">
    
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
        
        .admin-header {
            background: white;
            padding: 15px 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .report-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .report-card .card-header {
            background: white;
            border-bottom: 2px solid #f8f9fa;
        }
        
        .chart-container {
            height: 300px;
            position: relative;
        }
        
        .metric-card {
            border: none;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }
        
        .metric-value {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 5px;
        }
        
        .metric-change {
            font-size: 0.875rem;
        }
        
        .metric-change.positive {
            color: #2ecc71;
        }
        
        .metric-change.negative {
            color: #e74c3c;
        }
        
        .report-table {
            font-size: 0.9rem;
        }
        
        .report-table th {
            border-top: none;
            font-weight: 600;
            color: #2c3e50;
        }
    </style>
</head>
<body>
    <!-- Admin Sidebar -->
     <jsp:include page="sidebar.jsp" />


    <!-- Main Content -->
    <div class="admin-main">
        <!-- Header -->
        <div class="admin-header">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="mb-0">Analytics & Reports</h4>
                    <p class="text-muted mb-0">Comprehensive analytics and reports dashboard</p>
                </div>
                <div class="d-flex gap-3 align-items-center">
                    <div>
                        <input type="text" class="form-control" id="dateRangePicker" style="width: 250px;" 
                               placeholder="Select date range">
                    </div>
                    <div class="dropdown">
                        <button class="btn btn-primary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                            <i class="fas fa-download me-2"></i>Export Reports
                        </button>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#" id="exportFullReport"><i class="fas fa-file-pdf me-2"></i>Full Report (PDF)</a></li>
                            <li><a class="dropdown-item" href="#" id="exportExcelReport"><i class="fas fa-file-excel me-2"></i>Excel Report</a></li>
                            <li><a class="dropdown-item" href="#" id="exportCharts"><i class="fas fa-chart-bar me-2"></i>Charts Only</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#" id="printReport"><i class="fas fa-print me-2"></i>Print Report</a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <!-- Date Range Metrics -->
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="metric-card bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-muted mb-2">New Users</h6>
                            <div class="metric-value text-primary">124</div>
                            <div class="metric-change positive">
                                <i class="fas fa-arrow-up me-1"></i>15.2% from last period
                            </div>
                        </div>
                        <div class="text-primary" style="font-size: 2rem;">
                            <i class="fas fa-user-plus"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="metric-card bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-muted mb-2">Job Postings</h6>
                            <div class="metric-value text-success">56</div>
                            <div class="metric-change positive">
                                <i class="fas fa-arrow-up me-1"></i>8.7% from last period
                            </div>
                        </div>
                        <div class="text-success" style="font-size: 2rem;">
                            <i class="fas fa-briefcase"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="metric-card bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-muted mb-2">Applications</h6>
                            <div class="metric-value text-warning">342</div>
                            <div class="metric-change positive">
                                <i class="fas fa-arrow-up me-1"></i>22.5% from last period
                            </div>
                        </div>
                        <div class="text-warning" style="font-size: 2rem;">
                            <i class="fas fa-file-alt"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="metric-card bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-muted mb-2">Conversion Rate</h6>
                            <div class="metric-value text-info">4.8%</div>
                            <div class="metric-change negative">
                                <i class="fas fa-arrow-down me-1"></i>1.2% from last period
                            </div>
                        </div>
                        <div class="text-info" style="font-size: 2rem;">
                            <i class="fas fa-chart-line"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Row 1 -->
        <div class="row g-4 mb-4">
            <div class="col-md-8">
                <div class="report-card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">User Growth Over Time</h5>
                        <p class="text-muted mb-0">Total users and new registrations</p>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="userGrowthChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="report-card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">User Type Distribution</h5>
                        <p class="text-muted mb-0">Current user composition</p>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="userDistributionChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Row 2 -->
        <div class="row g-4 mb-4">
            <div class="col-md-6">
                <div class="report-card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Job Postings by Category</h5>
                        <p class="text-muted mb-0">Distribution of jobs across categories</p>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="jobCategoryChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="report-card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Application Status</h5>
                        <p class="text-muted mb-0">Current application pipeline</p>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="applicationStatusChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Data Tables -->
        <div class="row g-4">
            <div class="col-md-6">
                <div class="report-card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Top Performing Companies</h5>
                        <p class="text-muted mb-0">Companies with most job postings</p>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table report-table">
                                <thead>
                                    <tr>
                                        <th>Company</th>
                                        <th>Jobs Posted</th>
                                        <th>Applications</th>
                                        <th>Hire Rate</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>TechCorp Inc</td>
                                        <td>45</td>
                                        <td>1,234</td>
                                        <td><span class="badge bg-success">12.5%</span></td>
                                    </tr>
                                    <tr>
                                        <td>StartupX</td>
                                        <td>32</td>
                                        <td>876</td>
                                        <td><span class="badge bg-success">15.2%</span></td>
                                    </tr>
                                    <tr>
                                        <td>Global Marketing</td>
                                        <td>28</td>
                                        <td>543</td>
                                        <td><span class="badge bg-warning">8.7%</span></td>
                                    </tr>
                                    <tr>
                                        <td>DataDrive</td>
                                        <td>24</td>
                                        <td>654</td>
                                        <td><span class="badge bg-success">14.3%</span></td>
                                    </tr>
                                    <tr>
                                        <td>CloudTech</td>
                                        <td>19</td>
                                        <td>432</td>
                                        <td><span class="badge bg-danger">5.2%</span></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-6">
                <div class="report-card">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Most Popular Job Categories</h5>
                        <p class="text-muted mb-0">Categories with highest application rates</p>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table report-table">
                                <thead>
                                    <tr>
                                        <th>Category</th>
                                        <th>Active Jobs</th>
                                        <th>Applications</th>
                                        <th>Avg. Salary</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Software Development</td>
                                        <td>124</td>
                                        <td>3,456</td>
                                        <td>$95,000</td>
                                    </tr>
                                    <tr>
                                        <td>Data Science</td>
                                        <td>78</td>
                                        <td>2,134</td>
                                        <td>$105,000</td>
                                    </tr>
                                    <tr>
                                        <td>Marketing</td>
                                        <td>65</td>
                                        <td>1,543</td>
                                        <td>$75,000</td>
                                    </tr>
                                    <tr>
                                        <td>Design</td>
                                        <td>54</td>
                                        <td>987</td>
                                        <td>$85,000</td>
                                    </tr>
                                    <tr>
                                        <td>Business</td>
                                        <td>48</td>
                                        <td>876</td>
                                        <td>$90,000</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Detailed Reports -->
        <div class="report-card mt-4">
            <div class="card-header bg-white">
                <h5 class="mb-0">Detailed Activity Report</h5>
                <p class="text-muted mb-0">Daily activity breakdown</p>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover" id="activityTable">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>New Users</th>
                                <th>New Jobs</th>
                                <th>Applications</th>
                                <th>Active Users</th>
                                <th>Page Views</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Data will be populated dynamically -->
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Date Range Picker & Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script type="text/javascript" src="https://cdn.jsdelivr.net/momentjs/latest/moment.min.js"></script>
    <script type="text/javascript" src="https://cdn.jsdelivr.net/npm/daterangepicker/daterangepicker.min.js"></script>
    
    <script>
        $(document).ready(function() {
            // Initialize date range picker
            $('#dateRangePicker').daterangepicker({
                opens: 'left',
                startDate: moment().subtract(30, 'days'),
                endDate: moment(),
                ranges: {
                    'Today': [moment(), moment()],
                    'Yesterday': [moment().subtract(1, 'days'), moment().subtract(1, 'days')],
                    'Last 7 Days': [moment().subtract(6, 'days'), moment()],
                    'Last 30 Days': [moment().subtract(29, 'days'), moment()],
                    'This Month': [moment().startOf('month'), moment().endOf('month')],
                    'Last Month': [moment().subtract(1, 'month').startOf('month'), moment().subtract(1, 'month').endOf('month')]
                }
            }, function(start, end, label) {
                console.log('Date range selected: ' + start.format('YYYY-MM-DD') + ' to ' + end.format('YYYY-MM-DD'));
                // Refresh charts with new date range
                updateCharts(start, end);
            });
            
            // Initialize DataTable
            $('#activityTable').DataTable({
                pageLength: 10,
                order: [[0, 'desc']]
            });
            
            // User Growth Chart
            const userGrowthCtx = document.getElementById('userGrowthChart').getContext('2d');
            new Chart(userGrowthCtx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                    datasets: [{
                        label: 'Total Users',
                        data: [850, 920, 1010, 1100, 1200, 1300, 1420, 1550, 1680, 1800, 1950, 2100],
                        borderColor: '#3498db',
                        backgroundColor: 'rgba(52, 152, 219, 0.1)',
                        borderWidth: 3,
                        fill: true,
                        tension: 0.4
                    }, {
                        label: 'New Registrations',
                        data: [70, 80, 90, 100, 110, 120, 130, 140, 150, 160, 170, 180],
                        borderColor: '#2ecc71',
                        backgroundColor: 'rgba(46, 204, 113, 0.1)',
                        borderWidth: 2,
                        fill: true,
                        tension: 0.4
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'top',
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            title: {
                                display: true,
                                text: 'Number of Users'
                            }
                        }
                    }
                }
            });
            
            // User Distribution Chart
            const userDistributionCtx = document.getElementById('userDistributionChart').getContext('2d');
            new Chart(userDistributionCtx, {
                type: 'doughnut',
                data: {
                    labels: ['Job Seekers', 'Employers', 'Admins'],
                    datasets: [{
                        data: [1850, 156, 5],
                        backgroundColor: ['#3498db', '#2ecc71', '#e74c3c'],
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });
            
            // Job Category Chart
            const jobCategoryCtx = document.getElementById('jobCategoryChart').getContext('2d');
            new Chart(jobCategoryCtx, {
                type: 'bar',
                data: {
                    labels: ['Technology', 'Business', 'Healthcare', 'Education', 'Design', 'Marketing', 'Sales'],
                    datasets: [{
                        label: 'Number of Jobs',
                        data: [124, 78, 65, 54, 48, 42, 35],
                        backgroundColor: [
                            '#3498db', '#2ecc71', '#e74c3c', '#f39c12', '#9b59b6', '#1abc9c', '#34495e'
                        ],
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            title: {
                                display: true,
                                text: 'Number of Jobs'
                            }
                        }
                    }
                }
            });
            
            // Application Status Chart
            const applicationStatusCtx = document.getElementById('applicationStatusChart').getContext('2d');
            new Chart(applicationStatusCtx, {
                type: 'pie',
                data: {
                    labels: ['Pending', 'Reviewed', 'Accepted', 'Rejected'],
                    datasets: [{
                        data: [45, 30, 15, 10],
                        backgroundColor: ['#f39c12', '#3498db', '#2ecc71', '#e74c3c'],
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });
            
            // Export functionality
            $('#exportFullReport').on('click', function(e) {
                e.preventDefault();
                alert('Generating PDF report...');
                // Implement PDF generation logic
            });
            
            $('#exportExcelReport').on('click', function(e) {
                e.preventDefault();
                alert('Exporting to Excel...');
                // Implement Excel export logic
            });
            
            $('#printReport').on('click', function(e) {
                e.preventDefault();
                window.print();
            });
            
            function updateCharts(startDate, endDate) {
                // This function would make AJAX calls to update chart data based on date range
                console.log('Updating charts for date range:', startDate.format('YYYY-MM-DD'), 'to', endDate.format('YYYY-MM-DD'));
                // Implement AJAX calls to update chart data
            }
        });
    </script>
</body>
</html>