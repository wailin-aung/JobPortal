<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Job</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
		<<div class="d-flex">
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
                        <h3>Edit Job</h3>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/employer?mode=updateJob" method="post">
                            <input type="hidden" name="jobId" value="${param.id}">
                            
                            <div class="mb-3">
                                <label class="form-label">Job Title *</label>
                                <input type="text" class="form-control" name="title" 
                                       value="${job.title}" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Job Description *</label>
                                <textarea class="form-control" name="description" rows="5" required>${job.description}</textarea>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">Location *</label>
                                    <input type="text" class="form-control" name="location" 
                                           value="${job.location}" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Salary *</label>
                                    <input type="number" class="form-control" name="salary" 
                                           value="${job.salary}" step="0.01" required>
                                </div>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">Job Type *</label>
                                    <select class="form-select" name="jobType" required>
                                        <option value="fulltime" ${job.jobType == 'fulltime' ? 'selected' : ''}>Full Time</option>
                                        <option value="parttime" ${job.jobType == 'parttime' ? 'selected' : ''}>Part Time</option>
                                        <option value="contract" ${job.jobType == 'contract' ? 'selected' : ''}>Contract</option>
                                        <option value="remote" ${job.jobType == 'remote' ? 'selected' : ''}>Remote</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Status *</label>
                                    <select class="form-select" name="status" required>
                                        <option value="opened" ${job.status == 'opened' ? 'selected' : ''}>Open</option>
                                        <option value="closed" ${job.status == 'closed' ? 'selected' : ''}>Closed</option>
                                    </select>
                                </div>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/employer?mode=jobs" 
                                   class="btn btn-secondary me-md-2">Cancel</a>
                                <button type="submit" class="btn btn-primary">Update Job</button>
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