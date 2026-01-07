<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Jobs</title>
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
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Manage Jobs</h2>
            <a href="${pageContext.request.contextPath}/jobs?mode=create" 
               class="btn btn-success">Post New Job</a>
        </div>
        
        <c:choose>
            <c:when test="${not empty jobs}">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>Job ID</th>
                                <th>Title</th>
                                <th>Location</th>
                                <th>Salary</th>
                                <th>Type</th>
                                <th>Status</th>
                                <th>Posted Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="job" items="${jobs}">
                                <tr>
                                    <td>${job.jobId}</td>
                                    <td>${job.title}</td>
                                    <td>${job.location}</td>
                                    <td>${job.salary}MMK</td>
                                    <td>
                                        <span class="badge bg-info">${job.jobType}</span>
                                    </td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/jobs?mode=updateStatus" 
                                              method="post" class="d-inline">
                                            <input type="hidden" name="jobId" value="${job.jobId}">
                                            <select name="status" class="form-select form-select-sm d-inline w-auto" 
                                                    onchange="this.form.submit()">
                                                <option value="opened" ${job.status == 'opened' ? 'selected' : ''}>Open</option>
                                                <option value="closed" ${job.status == 'closed' ? 'selected' : ''}>Closed</option>
                                            </select>
                                        </form>
                                    </td>
                                    <td>${job.postedDate}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/jobs?mode=edit&id=${job.jobId}" 
                                           class="btn btn-sm btn-outline-primary">Edit</a>
                                        <a href="#" class="btn btn-sm btn-outline-danger">Delete</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-info">
                    No jobs posted yet. <a href="${pageContext.request.contextPath}/jobs?mode=create" class="alert-link">Post your first job</a>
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