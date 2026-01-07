<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<div class="job-details">
    <c:if test="${not empty job}">
        <div class="d-flex justify-content-between align-items-start mb-4">
            <div>
                <h3 class="mb-2">${job.title}</h3>
                <h5 class="text-primary mb-3">${job.companyName}</h5>
                <div class="d-flex gap-3 mb-3">
                    <span class="badge bg-primary">${job.jobType}</span>
                    <span class="badge bg-secondary">${job.location}</span>
                    <span class="badge bg-success">${job.salary}MMK/month</span>
                </div>
            </div>
            <div class="text-end">
                <p class="text-muted mb-1">Posted on</p>
                <p class="mb-0"><fmt:formatDate value="${job.postedDate}" pattern="MMMM dd, yyyy"/></p>
            </div>
        </div>
        
        <div class="mb-4">
            <h5 class="mb-3">Job Description</h5>
            <div class="bg-light p-3 rounded">
                ${job.description}
            </div>
        </div>
        
        
        
        
        
        <div class="d-flex justify-content-between mt-4">
            <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Close</button>
            <form action="jobs?mode=apply" method="post">
                <input type="hidden" name="jobId" value="${job.jobId}">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-paper-plane me-2"></i>Apply Now
                </button>
            </form>
        </div>
    </c:if>
</div>