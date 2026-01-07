<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            padding: 20px;
        }
        
        .edit-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        
        .form-header {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
            padding: 20px 25px;
        }
        
        .form-header h2 {
            margin: 0;
            font-weight: 600;
            font-size: 1.5rem;
        }
        
        /* Tabs Styling */
        .nav-tabs {
            background: #f8f9fa;
            padding: 0 25px;
            border-bottom: 1px solid #dee2e6;
        }
        
        .nav-tabs .nav-link {
            border: none;
            color: #6c757d;
            font-weight: 500;
            padding: 15px 20px;
            border-radius: 0;
            position: relative;
            transition: all 0.3s;
        }
        
        .nav-tabs .nav-link:hover {
            color: #495057;
            background-color: rgba(52, 152, 219, 0.05);
        }
        
        .nav-tabs .nav-link.active {
            color: #3498db;
            background-color: transparent;
            border-bottom: 3px solid #3498db;
        }
        
        .nav-tabs .nav-link i {
            margin-right: 8px;
            font-size: 1rem;
        }
        
        /* Tab Content */
        .tab-content {
            padding: 25px;
        }
        
        /* Form Elements */
        .form-label {
            font-weight: 500;
            color: #495057;
            margin-bottom: 6px;
            font-size: 0.9rem;
        }
        
        /* Experience Section - READ-ONLY for existing entries */
        .experience-entry {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
        }
        
        .existing-experience {
            background: #f0f8ff;
            border-left: 4px solid #3498db;
        }
        
        .new-experience {
            background: #f9f9f9;
            border-left: 4px solid #28a745;
        }
        
        .experience-title {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 5px;
        }
        
        .experience-company {
            color: #3498db;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }
        
        .experience-dates {
            color: #666;
            font-size: 0.85rem;
            margin-bottom: 8px;
        }
        
        .experience-description {
            color: #555;
            font-size: 0.9rem;
            margin-top: 10px;
            padding-top: 10px;
            border-top: 1px dashed #ddd;
        }
        
        /* Read-only fields for existing experiences */
        .readonly-field {
            background-color: #f8f9fa;
            border: 1px solid #ced4da;
            padding: 8px 12px;
            border-radius: 4px;
            color: #495057;
        }
        
        /* Form Grid */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
        
        /* Action Buttons */
        .form-actions {
            background: white;
            padding: 20px 25px;
            border-top: 1px solid #dee2e6;
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
        }
        
        /* Delete button for existing experiences */
        .delete-experience-btn {
            position: absolute;
            top: 10px;
            right: 10px;
        }
    </style>
</head>
<body>
	 <jsp:include page="sidebar.jsp" />

    <div class="edit-container">
        <!-- Header -->
        <div class="form-header">
            <div class="d-flex justify-content-between align-items-center">
                <h2><i class="fas fa-user-edit"></i> Edit Profile</h2>
                <a href="jobseeker?action=view" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-arrow-left"></i> Back to Profile
                </a>
            </div>
        </div>
        
        <!-- Tabs -->
        <ul class="nav nav-tabs" id="profileTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="basic-tab" data-bs-toggle="tab" 
                        data-bs-target="#basic" type="button" role="tab">
                    <i class="fas fa-user"></i> Profile
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="experience-tab" data-bs-toggle="tab" 
                        data-bs-target="#experience" type="button" role="tab">
                    <i class="fas fa-briefcase"></i> Experience
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="preferences-tab" data-bs-toggle="tab" 
                        data-bs-target="#preferences" type="button" role="tab">
                    <i class="fas fa-bullseye"></i> Preferences
                </button>
            </li>
        </ul>
        
        <!-- Tab Content -->
        <form action="jobseeker" method="post" id="profileForm">
            <input type="hidden" name="mode" value="update">
            <input type="hidden" name="profileId" value="${jobSeeker.profileId}">
            
            <div class="tab-content" id="profileTabsContent">
                
                <!-- Tab 1: Profile Info (Editable) -->
                <div class="tab-pane fade show active" id="basic" role="tabpanel">
                    <h5 class="mb-4" style="color: #2c3e50;"><i class="fas fa-user-circle"></i> Personal Details</h5>
                    <div class="form-grid mb-4">
                        <div>
                            <label class="form-label">Full Name *</label>
                            <input type="text" class="form-control" name="fullName" 
                                   value="${jobSeeker.fullName}" required>
                        </div>
                        <div>
                            <label class="form-label">Email *</label>
                            <input type="email" class="form-control" name="email" 
                                   value="${jobSeeker.email}" required>
                        </div>
                        
                    </div>
                    
                    <div>
                        <h5 class="mb-3" style="color: #2c3e50;"><i class="fas fa-code"></i> Skills</h5>
                        <label class="form-label">Skills (comma-separated)</label>
                        <textarea class="form-control" name="skills" rows="3" 
                                  placeholder="e.g., Java, Spring Boot, React, AWS">${jobSeeker.skills}</textarea>
                        <small class="text-muted">Enter skills separated by commas</small>
                    </div>
                    
                    <div class="d-flex justify-content-end mt-4">
                        <button type="button" class="btn btn-primary" onclick="switchTab('experience')">
                            Next: Experience <i class="fas fa-arrow-right"></i>
                        </button>
                    </div>
                </div>
                
                <!-- Tab 2: Experience (View + Delete Existing, Add New) -->
                <div class="tab-pane fade" id="experience" role="tabpanel">
                    <h5 class="mb-4" style="color: #2c3e50;">
                        <i class="fas fa-briefcase"></i> Work Experience
                        <small class="text-muted" style="font-size: 0.9rem; font-weight: normal;">
                            (Existing experiences cannot be edited - you can delete or add new ones)
                        </small>
                    </h5>
                    
                    <!-- Existing Experiences (READ-ONLY with Delete option) -->
                    <c:if test="${not empty jobSeeker.experiences}">
                        <h6 class="mb-3" style="color: #2c3e50;">Current Experiences</h6>
                        <c:forEach items="${jobSeeker.experiences}" var="exp" varStatus="status">
                            <div class="experience-entry existing-experience" style="position: relative;">
                                <button type="button" class="btn btn-danger btn-sm delete-experience-btn" 
                                        onclick="deleteExperience(${exp.id})">
                                    <i class="fas fa-trash"></i>
                                </button>
                                
                                <div class="experience-title">${exp.jobTitle}</div>
                                <div class="experience-company">${exp.companyName}</div>
                                <div class="experience-dates">
                                    <fmt:formatDate value="${exp.startDate}" pattern="MMM yyyy" />
                                    <c:choose>
                                        <c:when test="${empty exp.endDate}"> - Present</c:when>
                                        <c:otherwise> - <fmt:formatDate value="${exp.endDate}" pattern="MMM yyyy" /></c:otherwise>
                                    </c:choose>
                                </div>
                                <c:if test="${not empty exp.description}">
                                    <div class="experience-description">${exp.description}</div>
                                </c:if>
                                <input type="hidden" name="existingExperienceIds" value="${exp.id}">
                            </div>
                        </c:forEach>
                    </c:if>
                    
                    <!-- New Experience Form (Editable) -->
                    <h6 class="mb-3 mt-4" style="color: #2c3e50;">Add New Experience</h6>
                    <div id="newExperienceContainer">
                        <!-- New experiences will be added here -->
                    </div>
                    
                    <div class="d-flex justify-content-center mb-4">
                        <button type="button" class="btn btn-outline-primary" onclick="addNewExperience()">
                            <i class="fas fa-plus"></i> Add New Experience
                        </button>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <button type="button" class="btn btn-outline-secondary" onclick="switchTab('basic')">
                            <i class="fas fa-arrow-left"></i> Back to Profile
                        </button>
                        <button type="button" class="btn btn-primary" onclick="switchTab('preferences')">
                            Next: Preferences <i class="fas fa-arrow-right"></i>
                        </button>
                    </div>
                </div>
                
                <!-- Tab 3: Preferences (Editable) -->
                <div class="tab-pane fade" id="preferences" role="tabpanel">
                    <h5 class="mb-4" style="color: #2c3e50;"><i class="fas fa-bullseye"></i> Job Preferences</h5>
                    
                    <div class="form-grid mb-4">
                        <div>
                            <label class="form-label">Desired Job Title</label>
                            <input type="text" class="form-control" name="preferences.jobTitle" 
                                   value="${jobSeeker.preferences.jobTitle}">
                        </div>
                        <div>
                            <label class="form-label">Industry</label>
                            <input type="text" class="form-control" name="preferences.industry" 
                                   value="${jobSeeker.preferences.industry}">
                        </div>
                    </div>
                    
                    <div class="mb-4">
                        <label class="form-label">Employment Type</label>
                        <div class="d-flex flex-wrap gap-3">
                            <c:set var="employmentTypes" value="Full-time,Part-time,Contract,Freelance,Internship,Remote" />
                            <c:forTokens items="${employmentTypes}" delims="," var="type">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" 
                                           name="preferences.employmentType" 
                                           value="${type}" 
                                           id="type${type}"
                                           <c:if test="${fn:contains(jobSeeker.preferences.employmentType, type)}">checked</c:if>>
                                    <label class="form-check-label" for="type${type}">${type}</label>
                                </div>
                            </c:forTokens>
                        </div>
                    </div>
                    
                    <div class="form-grid mb-4">
                        <div>
                            <label class="form-label">Minimum Salary ($)</label>
                            <input type="number" class="form-control" name="preferences.minSalary" 
                                   value="${jobSeeker.preferences.minSalary}" min="0" step="1000">
                        </div>
                        <div>
                            <label class="form-label">Maximum Salary ($)</label>
                            <input type="number" class="form-control" name="preferences.maxSalary" 
                                   value="${jobSeeker.preferences.maxSalary}" min="0" step="1000">
                        </div>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <button type="button" class="btn btn-outline-secondary" onclick="switchTab('experience')">
                            <i class="fas fa-arrow-left"></i> Back to Experience
                        </button>
                        <button type="submit" class="btn btn-success">
                            <i class="fas fa-check"></i> Save All Changes
                        </button>
                    </div>
                </div>
            </div>
            
            <!-- Hidden field for deleted experiences -->
            <input type="hidden" name="deletedExperienceIds" id="deletedExperienceIds" value="">
        </form>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Font Awesome -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
    
    <script>
        let newExperienceCount = 0;
        let deletedExperienceIds = [];
        
        // Tab switching
        function switchTab(tabName) {
            const tab = new bootstrap.Tab(document.getElementById(tabName + '-tab'));
            tab.show();
        }
        
        // Delete existing experience
        function deleteExperience(expId) {
            if (confirm('Are you sure you want to delete this experience?')) {
                // Add to deleted list
                deletedExperienceIds.push(expId);
                document.getElementById('deletedExperienceIds').value = deletedExperienceIds.join(',');
                
                // Hide/remove the experience entry
                const experienceDiv = document.querySelector(`input[value="${expId}"]`).closest('.experience-entry');
                experienceDiv.style.display = 'none';
                
                alert('Experience marked for deletion. It will be removed when you save.');
            }
        }
        
        // Add new experience form
        function addNewExperience() {
            const container = document.getElementById('newExperienceContainer');
            const index = newExperienceCount++;
            
            const html = `
                <div class="experience-entry new-experience mb-3">
                    <h6 class="mb-3">New Experience #${index + 1}</h6>
                    <div class="form-grid">
                        <div>
                            <label class="form-label">Job Title *</label>
                            <input type="text" class="form-control" 
                                   name="newExperiences[${index}].jobTitle" required>
                        </div>
                        <div>
                            <label class="form-label">Company *</label>
                            <input type="text" class="form-control" 
                                   name="newExperiences[${index}].companyName" required>
                        </div>
                        <div>
                            <label class="form-label">Start Date</label>
                            <input type="date" class="form-control" 
                                   name="newExperiences[${index}].startDate">
                        </div>
                        <div>
                            <label class="form-label">End Date</label>
                            <input type="date" class="form-control" 
                                   name="newExperiences[${index}].endDate">
                            <div class="form-check mt-2">
                                <input class="form-check-input" type="checkbox" 
                                       name="newExperiences[${index}].currentJob" 
                                       onchange="toggleCurrentJob(${index}, this)">
                                <label class="form-check-label">Currently working here</label>
                            </div>
                        </div>
                    </div>
                    <div class="mt-3">
                        <label class="form-label">Description</label>
                        <textarea class="form-control" rows="2" 
                                  name="newExperiences[${index}].description"></textarea>
                    </div>
                    <button type="button" class="btn btn-outline-danger btn-sm mt-2" 
                            onclick="removeNewExperience(this)">
                        Remove This Entry
                    </button>
                </div>
            `;
            
            container.insertAdjacentHTML('beforeend', html);
        }
        
        function removeNewExperience(button) {
            if (confirm('Remove this new experience entry?')) {
                button.closest('.experience-entry').remove();
            }
        }
        
        function toggleCurrentJob(index, checkbox) {
            const endDateInput = document.querySelector(`input[name="newExperiences[${index}].endDate"]`);
            if (checkbox.checked) {
                endDateInput.disabled = true;
                endDateInput.value = '';
            } else {
                endDateInput.disabled = false;
            }
        }
        
        // Form validation before submit
        document.getElementById('profileForm').addEventListener('submit', function(e) {
            // Basic validation
            const name = document.querySelector('input[name="fullName"]');
            const email = document.querySelector('input[name="email"]');
            
            if (!name.value.trim()) {
                alert('Please enter your full name');
                name.focus();
                e.preventDefault();
                return;
            }
            
            if (!email.value.trim()) {
                alert('Please enter your email');
                email.focus();
                e.preventDefault();
                return;
            }
            
            // Validate new experiences
            const newExpTitles = document.querySelectorAll('input[name^="newExperiences"][name$=".jobTitle"]');
            const newExpCompanies = document.querySelectorAll('input[name^="newExperiences"][name$=".companyName"]');
            
            for (let i = 0; i < newExpTitles.length; i++) {
                if (!newExpTitles[i].value.trim() || !newExpCompanies[i].value.trim()) {
                    alert('Please fill in all required fields for new experiences');
                    e.preventDefault();
                    return;
                }
            }
        });
    </script>
</body>
</html>