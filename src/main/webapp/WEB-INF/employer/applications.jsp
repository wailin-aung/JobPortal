<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Job Applications</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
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
		    <div class="container mt-4">
		        <h2 class="mb-4">Job Applications</h2>
		        
		
		        <c:choose>
		            <c:when test="${not empty applications}">
		                <div class="table-responsive">
		                    <table class="table table-hover">
		                        <thead class="table-dark">
		                            <tr>
		                                <th>Application ID</th>
		                                <th>Job ID</th>
		                                <th>Job Seeker ID</th>
		                                <th>Apply Date</th>
		                                <th>Current Status</th>
		                                <th>Update Status</th>
		                                <th>Actions</th>
		                            </tr>
		                        </thead>
		                        <tbody>
		                            <c:forEach var="app" items="${applications}">
		                                <tr>
		                                    <td>${app.applicationId}</td>
		                                    <td>${app.jobId}</td>
		                                    <td>${app.jobSeekerId}</td>
		                                    <td>${app.applyDate}</td>
		                                    <td>
		                                        <span class="badge 
		                                            ${app.status.name() == 'applied' ? 'bg-info' : 
		                                              app.status.name() == 'reviewed' ? 'bg-warning' : 
		                                              app.status.name() == 'accepted' ? 'bg-success' : 'bg-danger'}">
		                                            ${app.status.name()}
		                                        </span>
		                                    </td>
		                                    <td>
		                                        <form action="${pageContext.request.contextPath}/employer?mode=updateApplicationStatus" 
		                                              method="post" class="d-inline">
		                                            <input type="hidden" name="applicationId" value="${app.applicationId}">
		                                            <select name="status" class="form-select form-select-sm d-inline w-auto" 
		                                                    onchange="this.form.submit()">
		                                                <option value="applied" ${app.status.name() == 'applied' ? 'selected' : ''}>Applied</option>
		                                                <option value="reviewed" ${app.status.name() == 'reviewed' ? 'selected' : ''}>Reviewed</option>
		                                                <option value="rejected" ${app.status.name() == 'rejected' ? 'selected' : ''}>Rejected</option>
		                                                <option value="accepted" ${app.status.name() == 'accepted' ? 'selected' : ''}>Accepted</option>
		                                            </select>
		                                        </form>
		                                    </td>
		                                    <td>
		                                        <a href="${pageContext.request.contextPath}/employer?mode=applicationDetails&id=${app.applicationId}" class="btn btn-sm btn-outline-primary">View Details</a>
		                                    </td>
		                                </tr>
		                            </c:forEach>
		                        </tbody>
		                    </table>
		                </div>
		            </c:when>
		            <c:otherwise>
		                <div class="alert alert-info">
		                    No applications received yet.
		                </div>
		            </c:otherwise>
		        </c:choose>
		        
		        <div class="mt-3">
		            <a href="${pageContext.request.contextPath}/employer?mode=dashboard" 
		               class="btn btn-secondary">Back to Dashboard</a>
		        </div>
		    </div>
		</div>
    </div>
</body>
</html>