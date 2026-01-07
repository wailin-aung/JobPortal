<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Company Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            bottom: 0;
            width: 250px;
            background-color: #343a40;
            color: white;
            z-index: 100;
        }
        .main-content {
            margin-left: 250px;
            padding: 20px;
        }
        .profile-card {
            max-width: 800px;
            margin: 0 auto;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            border: none;
        }
        .form-control:focus, .form-select:focus {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
        }
        .required:after {
            content: " *";
            color: red;
        }
    </style>
</head>
<body>
    <div class="d-flex">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-header p-3 border-bottom">
                <h4 class="text-center mb-0">Employer Portal</h4>
                <p class="text-center text-muted mb-0" style="font-size: 0.8rem;">
                    Company Profile
                </p>
            </div>
            
            <div class="sidebar-menu p-3">
                <c:choose>
                    <c:when test="${isNewProfile}">
                        <div class="alert alert-warning mb-3">
                            <i class="bi bi-exclamation-triangle me-2"></i>
                            Complete your profile to continue
                        </div>
                    </c:when>
                    <c:otherwise>
                        <ul class="nav flex-column">
                            <li class="nav-item mb-2">
                                <a href="employer?mode=dashboard" class="nav-link d-flex align-items-center text-white">
                                    <i class="bi bi-speedometer2 me-2"></i>Dashboard
                                </a>
                            </li>
                        </ul>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        
        <!-- Main Content -->
        <div class="main-content flex-grow-1">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1 class="h3">
                    <c:choose>
                        <c:when test="${isNewProfile}">
                            <i class="bi bi-building me-2"></i>Create Company Profile
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-building me-2"></i>Edit Company Profile
                        </c:otherwise>
                    </c:choose>
                </h1>
            </div>
            
            <!-- Profile Form -->
            <div class="card profile-card">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">
                        <c:choose>
                            <c:when test="${isNewProfile}">
                                <i class="bi bi-info-circle me-2"></i>Setup Your Company Information
                            </c:when>
                            <c:otherwise>
                                <i class="bi bi-pencil-square me-2"></i>Update Company Information
                            </c:otherwise>
                        </c:choose>
                    </h5>
                </div>
                
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-triangle me-2"></i>${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>
                    
                    <c:choose>
                        <c:when test="${isNewProfile}">
                            <div class="alert alert-info mb-4">
                                <h6><i class="bi bi-lightbulb me-2"></i>Welcome to Employer Portal!</h6>
                                <p class="mb-0">Please complete your company profile to start posting jobs and managing applications.</p>
                            </div>
                            
                            <form action="employer" method="post">
                                <input type="hidden" name="mode" value="createProfile">
                                
                                <div class="row">
                                    <div class="col-md-12 mb-3">
                                        <label class="form-label required">Company Name</label>
                                        <input type="text" class="form-control" name="companyName" 
                                               value="${company.companyName}" required>
                                        <div class="form-text">Enter your official company name</div>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required">Contact Email</label>
                                        <input type="email" class="form-control" name="contact" 
                                               value="${company.contact}" required>
                                        <div class="form-text">Primary contact email</div>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required">Industry</label>
                                        <select class="form-select" name="industry" required>
                                            <option value="">Select Industry</option>
                                            <option value="Technology" ${company.industry == 'Technology' ? 'selected' : ''}>Technology</option>
                                            <option value="Finance" ${company.industry == 'Finance' ? 'selected' : ''}>Finance</option>
                                            <option value="Healthcare" ${company.industry == 'Healthcare' ? 'selected' : ''}>Healthcare</option>
                                            <option value="Education" ${company.industry == 'Education' ? 'selected' : ''}>Education</option>
                                            <option value="Retail" ${company.industry == 'Retail' ? 'selected' : ''}>Retail</option>
                                            <option value="Manufacturing" ${company.industry == 'Manufacturing' ? 'selected' : ''}>Manufacturing</option>
                                            <option value="Other" ${company.industry == 'Other' ? 'selected' : ''}>Other</option>
                                        </select>
                                    </div>
                                    
                                    <div class="col-md-12 mb-3">
                                        <label class="form-label required">Company Address</label>
                                        <textarea class="form-control" name="address" rows="3" required>${company.address}</textarea>
                                        <div class="form-text">Full company address including city and country</div>
                                    </div>
                                </div>
                                
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="bi bi-check-circle me-2"></i>Create Profile & Continue
                                    </button>
                                </div>
                            </form>
                        </c:when>
                        
                        <c:otherwise>
                            <form action="employer" method="post">
                                <input type="hidden" name="mode" value="updateProfile">
                                
                                <div class="row">
                                    <div class="col-md-12 mb-3">
                                        <label class="form-label required">Company Name</label>
                                        <input type="text" class="form-control" name="companyName" 
                                               value="${company.companyName}" required>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required">Contact Email</label>
                                        <input type="email" class="form-control" name="contact" 
                                               value="${company.contact}" required>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required">Industry</label>
                                        <select class="form-select" name="industry" required>
                                            <option value="">Select Industry</option>
                                            <option value="Technology" ${company.industry == 'Technology' ? 'selected' : ''}>Technology</option>
                                            <option value="Finance" ${company.industry == 'Finance' ? 'selected' : ''}>Finance</option>
                                            <option value="Healthcare" ${company.industry == 'Healthcare' ? 'selected' : ''}>Healthcare</option>
                                            <option value="Education" ${company.industry == 'Education' ? 'selected' : ''}>Education</option>
                                            <option value="Retail" ${company.industry == 'Retail' ? 'selected' : ''}>Retail</option>
                                            <option value="Manufacturing" ${company.industry == 'Manufacturing' ? 'selected' : ''}>Manufacturing</option>
                                            <option value="Other" ${company.industry == 'Other' ? 'selected' : ''}>Other</option>
                                        </select>
                                    </div>
                                    
                                    <div class="col-md-12 mb-3">
                                        <label class="form-label required">Company Address</label>
                                        <textarea class="form-control" name="address" rows="3" required>${company.address}</textarea>
                                    </div>
                                </div>
                                
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                                    <a href="employer?mode=dashboard" class="btn btn-secondary me-md-2">
                                        <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
                                    </a>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="bi bi-save me-2"></i>Update Profile
                                    </button>
                                </div>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            
            <c:if test="${isNewProfile}">
                <div class="card mt-4 border-0 shadow-sm">
                    <div class="card-body">
                        <h6><i class="bi bi-question-circle me-2"></i>Why do we need this information?</h6>
                        <ul class="mb-0">
                            <li>To display your company information to job seekers</li>
                            <li>To verify your business authenticity</li>
                            <li>To provide better job matching services</li>
                            <li>To contact you regarding your job postings</li>
                        </ul>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Form validation
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            if (form) {
                form.addEventListener('submit', function(e) {
                    const companyName = form.querySelector('input[name="companyName"]');
                    const contact = form.querySelector('input[name="contact"]');
                    const industry = form.querySelector('select[name="industry"]');
                    const address = form.querySelector('textarea[name="address"]');
                    
                    let isValid = true;
                    
                    // Reset previous errors
                    [companyName, contact, industry, address].forEach(field => {
                        field.classList.remove('is-invalid');
                    });
                    
                    // Validate company name
                    if (!companyName.value.trim()) {
                        companyName.classList.add('is-invalid');
                        isValid = false;
                    }
                    
                    // Validate email
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailRegex.test(contact.value)) {
                        contact.classList.add('is-invalid');
                        isValid = false;
                    }
                    
                    // Validate industry
                    if (!industry.value) {
                        industry.classList.add('is-invalid');
                        isValid = false;
                    }
                    
                    // Validate address
                    if (!address.value.trim()) {
                        address.classList.add('is-invalid');
                        isValid = false;
                    }
                    
                    if (!isValid) {
                        e.preventDefault();
                        alert('Please fill in all required fields correctly.');
                    }
                });
            }
        });
    </script>
</body>
</html>