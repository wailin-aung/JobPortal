<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Post New Job</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
	<div class="d-flex">
        <!-- Include Sidebar -->
        <jsp:include page="sidebar.jsp">
            <jsp:param name="page" value="dashboard" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content flex-grow-1">
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="card">
                    <div class="card-header">
                        <h3>Post New Job</h3>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/jobs?mode=create" method="post">
                            <div class="mb-3">
                                <label class="form-label">Job Title *</label>
                                <input type="text" class="form-control" name="title" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Job Description *</label>
                                <textarea class="form-control" name="description" rows="5" required></textarea>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">Location *</label>
                                    <input type="text" class="form-control" name="location" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Salary *</label>
                                    <input type="number" class="form-control" name="salary" step="0.01" required>
                                </div>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">Job Type *</label>
                                    <select class="form-select" name="jobType" required>
                                        <option value="">Select Job Type</option>
                                        <option value="fulltime">Full Time</option>
                                        <option value="parttime">Part Time</option>
                                        <option value="contract">Contract</option>
                                        <option value="remote">Remote</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Initial Status *</label>
                                    <select class="form-select" name="status" required>
                                        <option value="opened">Open</option>
                                        <option value="closed">Closed</option>
                                    </select>
                                </div>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/jobs?mode=listForCompany" 
                                   class="btn btn-secondary me-md-2">Cancel</a>
                                <button type="submit" class="btn btn-primary">Post Job</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div>
    </div>
</body>
</html>