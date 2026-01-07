<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>

<head>
    <title>Create Job Seeker Profile</title>
    <meta charset="UTF-8">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom.css">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.5;
            color: #333;
            background-color: #f8f9fa;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 15px rgba(0,0,0,0.08);
        }
        
        h1 {
            color: #2c3e50;
            margin-bottom: 20px;
            font-size: 24px;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
        }
        
        .tab-container {
            margin-bottom: 25px;
        }
        
        .tabs {
            display: flex;
            border-bottom: 2px solid #e0e0e0;
            margin-bottom: 20px;
        }
        
        .tab {
            padding: 12px 25px;
            background: #f8f9fa;
            border: none;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            color: #666;
            transition: all 0.3s;
            border-radius: 5px 5px 0 0;
            margin-right: 5px;
        }
        
        .tab:hover {
            background: #e9ecef;
            color: #333;
        }
        
        .tab.active {
            background: #3498db;
            color: white;
        }
        
        .tab-content {
            display: none;
            animation: fadeIn 0.3s;
        }
        
        .tab-content.active {
            display: block;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        .form-section {
            margin-bottom: 20px;
        }
        
        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .full-width {
            grid-column: 1 / -1;
        }
        
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            font-size: 14px;
            color: #495057;
        }
        
        .required:after {
            content: " *";
            color: #e74c3c;
        }
        
        input[type="text"],
        input[type="email"],
        input[type="number"],
        input[type="date"],
        input[type="url"],
        textarea,
        select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            transition: border-color 0.2s;
        }
        
        input:focus,
        textarea:focus,
        select:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.1);
        }
        
        textarea {
            resize: vertical;
            min-height: 80px;
        }
        
        .compact-experience {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 15px;
            border: 1px solid #e9ecef;
        }
        
        .exp-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .exp-title {
            font-weight: 600;
            color: #2c3e50;
            font-size: 15px;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary {
            background: #3498db;
            color: white;
        }
        
        .btn-primary:hover {
            background: #2980b9;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .btn-success {
            background: #28a745;
            color: white;
        }
        
        .btn-success:hover {
            background: #218838;
        }
        
        .btn-small {
            padding: 6px 12px;
            font-size: 13px;
        }
        
        .btn-danger {
            background: #e74c3c;
            color: white;
        }
        
        .btn-danger:hover {
            background: #c0392b;
        }
        
        .form-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #e9ecef;
        }
        
        .compact-checkbox {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 5px;
        }
        
        .checkbox-item {
            display: flex;
            align-items: center;
        }
        
        .checkbox-item input[type="checkbox"] {
            margin-right: 6px;
            width: auto;
        }
        
        .checkbox-item label {
            margin: 0;
            font-weight: normal;
            font-size: 13px;
        }
        
        .salary-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        
        .error-message {
            background: #fee;
            color: #c33;
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
            font-size: 14px;
            border-left: 3px solid #c33;
        }
        
        .info-note {
            background: #e8f4fd;
            color: #31708f;
            padding: 10px;
            border-radius: 4px;
            font-size: 13px;
            margin: 10px 0;
        }
        
        .add-more {
            text-align: center;
            margin: 15px 0;
        }
        
        .add-more-btn {
            background: transparent;
            border: 1px dashed #3498db;
            color: #3498db;
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 13px;
            transition: all 0.2s;
        }
        
        .add-more-btn:hover {
            background: #e8f4fd;
            border-style: solid;
        }
        
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .container {
                padding: 15px;
            }
            
            .tabs {
                flex-wrap: wrap;
            }
            
            .tab {
                flex: 1;
                min-width: 120px;
                padding: 10px 15px;
                font-size: 13px;
            }
        }
    </style>
    
</head>
<body>
     <jsp:include page="sidebar.jsp" />
    <div class="container">
        <h1>Create Job Seeker Profile</h1>
        
        <c:if test="${not empty error}">
            <div class="error-message">
                ${error}
            </div>
        </c:if>
        
        <form action="jobseeker" method="post" id="profileForm">
            <input type="hidden" name="mode" value="create">
            <input type="hidden" name="userId" value="${user.id}">
            
            <!-- Tab Navigation -->
            <div class="tab-container">
                <div class="tabs">
                    <button type="button" class="tab active" data-tab="basic">Basic Info</button>
                    <button type="button" class="tab" data-tab="experience">Experience</button>
                    <button type="button" class="tab" data-tab="preferences">Preferences</button>
                </div>
                
                <!-- Basic Info Tab -->
                <div class="tab-content active" id="basic-tab">
                    <div class="info-note">
                        <strong>Note:</strong> Fields marked with * are required
                    </div>
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="required">Full Name</label>
                            <input type="text" name="fullName" required 
                                   placeholder="User">
                        </div>
                        
                        <div class="form-group">
                            <label class="required">Email</label>
                            <input type="email" name="email" required 
                                   placeholder="user@example.com">
                        </div>
                        
                        <div class="form-group full-width">
                            <label class="required">Skills</label>
                            <input type="text" name="skills" required 
                                   placeholder="Java, Spring Boot, MySQL, React, AWS">
                            <small style="color: #666; font-size: 12px;">Separate skills with commas</small>
                        </div>
                        
                        <div class="form-group full-width">
                            <label>Profile Photo URL</label>
                            <input type="url" name="profilePhoto" 
                                   placeholder="https://example.com/photo.jpg">
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="nextTab('experience')">
                            Next: Experience →
                        </button>
                    </div>
                </div>
                
                <!-- Experience Tab -->
                <div class="tab-content" id="experience-tab">
                    <div class="section-title">Work Experience</div>
                    
                    <div id="experiences-container">
                        <div class="compact-experience">
                            <div class="exp-header">
                                <div class="exp-title">Experience #1</div>
                            </div>
                            
                            <div class="form-grid">
                                <div class="form-group">
                                    <label>Job Title</label>
                                    <input type="text" name="jobTitle" 
                                           placeholder="Software Developer">
                                </div>
                                
                                <div class="form-group">
                                    <label>Company</label>
                                    <input type="text" name="companyName" 
                                           placeholder="Tech Company Inc.">
                                </div>
                                
                                <div class="form-group">
                                    <label>Location</label>
                                    <input type="text" name="companyLocation" 
                                           placeholder="City, State">
                                </div>
                                
                                <div class="form-group">
                                    <label>Type</label>
                                    <select name="employmentType">
                                        <option value="">Select Type</option>
                                        <option value="FULL_TIME">Full Time</option>
                                        <option value="PART_TIME">Part Time</option>
                                        <option value="CONTRACT">Contract</option>
                                        <option value="REMOTE">Remote</option>
                                    </select>
                                </div>
                                
                                <div class="form-group">
                                    <label>Start Date</label>
                                    <input type="date" name="startDate">
                                </div>
                                
                                <div class="form-group">
                                    <label>End Date</label>
                                    <input type="date" name="endDate">
                                    <small style="color: #666; font-size: 12px;">Leave empty for current</small>
                                </div>
                                
                                <div class="form-group full-width">
                                    <label>Description</label>
                                    <textarea name="description" 
                                              placeholder="Brief description of responsibilities..."></textarea>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="add-more">
                        <button type="button" class="add-more-btn" onclick="addExperience()">
                            + Add Another Experience
                        </button>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="prevTab('basic')">
                            ← Previous
                        </button>
                        <button type="button" class="btn btn-secondary" onclick="nextTab('preferences')">
                            Next: Preferences →
                        </button>
                    </div>
                </div>
                
                <!-- Preferences Tab -->
                <div class="tab-content" id="preferences-tab">
                    <div class="section-title">Job Preferences</div>
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Desired Job Title</label>
                            <input type="text" name="prefJobTitle" 
                                   placeholder="Senior Developer">
                        </div>
                        
                        <div class="form-group">
                            <label>Industry</label>
                            <input type="text" name="industry" 
                                   placeholder="Information Technology">
                        </div>
                        
                        <div class="form-group full-width">
                            <label>Employment Types</label>
                            <div class="compact-checkbox">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="prefEmploymentType" value="FULL_TIME" id="fulltime">
                                    <label for="fulltime">Full Time</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="prefEmploymentType" value="PART_TIME" id="parttime">
                                    <label for="parttime">Part Time</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="prefEmploymentType" value="CONTRACT" id="contract">
                                    <label for="contract">Contract</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="prefEmploymentType" value="REMOTE" id="remote">
                                    <label for="remote">Remote</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="prefEmploymentType" value="HYBRID" id="hybrid">
                                    <label for="hybrid">Hybrid</label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-group full-width">
                            <div class="salary-group">
                                <div>
                                    <label>Minimum Salary (MMK)</label>
                                    <input type="number" name="minSalary" 
                                           placeholder="50000" step="1000">
                                </div>
                                <div>
                                    <label>Maximum Salary (MMK)</label>
                                    <input type="number" name="maxSalary" 
                                           placeholder="120000" step="1000">
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="prevTab('experience')">
                            ← Previous
                        </button>
                        <button type="submit" class="btn btn-success">
                            Create Profile
                        </button>
                    </div>
                </div>
            </div>
        </form>
    </div>
    
    <script>
    	console.log(${user.id})
        let experienceCount = 1;
        
        // Tab Navigation
        document.addEventListener('DOMContentLoaded', function() {
            const tabs = document.querySelectorAll('.tab');
            const tabContents = document.querySelectorAll('.tab-content');
            
            tabs.forEach(tab => {
                tab.addEventListener('click', function() {
                    const target = this.getAttribute('data-tab');
                    
                    // Update active tab
                    tabs.forEach(t => t.classList.remove('active'));
                    this.classList.add('active');
                    
                    // Show target content
                    tabContents.forEach(content => {
                        content.classList.remove('active');
                        if (content.id === target + '-tab') {
                            content.classList.add('active');
                        }
                    });
                });
            });
            
            // Set today's date as max for date inputs
            const today = new Date().toISOString().split('T')[0];
            document.querySelectorAll('input[type="date"]').forEach(input => {
                input.max = today;
                input.min = '2000-01-01';
            });
        });
        
        function nextTab(tabName) {
            // Validate current tab before proceeding
            if (!validateCurrentTab()) {
                return;
            }
            
            document.querySelector(`.tab[data-tab="${tabName}"]`).click();
        }
        
        function prevTab(tabName) {
            document.querySelector(`.tab[data-tab="${tabName}"]`).click();
        }
        
        function validateCurrentTab() {
            const currentTab = document.querySelector('.tab.active').getAttribute('data-tab');
            
            if (currentTab === 'basic') {
                const requiredFields = document.querySelectorAll('#basic-tab input[required]');
                for (let field of requiredFields) {
                    if (!field.value.trim()) {
                        alert(`Please fill in ${field.previousElementSibling.textContent}`);
                        field.focus();
                        return false;
                    }
                }
                
                // Validate email format
                const emailField = document.querySelector('#basic-tab input[type="email"]');
                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (emailField.value && !emailRegex.test(emailField.value)) {
                    alert('Please enter a valid email address');
                    emailField.focus();
                    return false;
                }
            }
            
            return true;
        }
        
        function addExperience() {
            const container = document.getElementById('experiences-container');
            experienceCount++;
            
            const newExp = document.createElement('div');
            newExp.className = 'compact-experience';
            newExp.innerHTML = `
                <div class="exp-header">
                    <div class="exp-title">Experience #${experienceCount}</div>
                    <button type="button" class="btn btn-danger btn-small" onclick="removeExperience(this)">Remove</button>
                </div>
                
                <div class="form-grid">
                    <div class="form-group">
                        <label>Job Title</label>
                        <input type="text" name="jobTitle" 
                               placeholder="Software Developer">
                    </div>
                    
                    <div class="form-group">
                        <label>Company</label>
                        <input type="text" name="companyName" 
                               placeholder="Tech Company Inc.">
                    </div>
                    
                    <div class="form-group">
                        <label>Location</label>
                        <input type="text" name="companyLocation" 
                               placeholder="City, State">
                    </div>
                    
                    <div class="form-group">
                        <label>Type</label>
                        <select name="employmentType">
                            <option value="">Select Type</option>
                            <option value="FULL_TIME">Full Time</option>
                            <option value="PART_TIME">Part Time</option>
                            <option value="CONTRACT">Contract</option>
                            <option value="REMOTE">Remote</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label>Start Date</label>
                        <input type="date" name="startDate">
                    </div>
                    
                    <div class="form-group">
                        <label>End Date</label>
                        <input type="date" name="endDate">
                        <small style="color: #666; font-size: 12px;">Leave empty for current</small>
                    </div>
                    
                    <div class="form-group full-width">
                        <label>Description</label>
                        <textarea name="description" 
                                  placeholder="Brief description of responsibilities..."></textarea>
                    </div>
                </div>
            `;
            
            container.appendChild(newExp);
            
            // Set date constraints for new inputs
            const today = new Date().toISOString().split('T')[0];
            newExp.querySelectorAll('input[type="date"]').forEach(input => {
                input.max = today;
                input.min = '2000-01-01';
            });
        }
        
        function removeExperience(button) {
            if (experienceCount > 1) {
                const expSection = button.closest('.compact-experience');
                expSection.remove();
                experienceCount--;
                
                // Update experience numbers
                const experiences = document.querySelectorAll('.compact-experience');
                experiences.forEach((exp, index) => {
                    exp.querySelector('.exp-title').textContent = `Experience #${index + 1}`;
                });
            } else {
                alert('At least one experience section is required');
            }
        }
        
        // Form submission validation
        document.getElementById('profileForm').addEventListener('submit', function(e) {
            // Validate all required fields
            const requiredFields = document.querySelectorAll('input[required]');
            for (let field of requiredFields) {
                if (!field.value.trim()) {
                    e.preventDefault();
                    alert('Please fill in all required fields');
                    field.focus();
                    
                    // Switch to the tab containing this field
                    const tab = field.closest('.tab-content');
                    const tabId = tab.id.replace('-tab', '');
                    document.querySelector(`.tab[data-tab="${tabId}"]`).click();
                    
                    return;
                }
            }
            
            // Validate salary range if both are provided
            const minSalary = document.querySelector('input[name="minSalary"]');
            const maxSalary = document.querySelector('input[name="maxSalary"]');
            
            if (minSalary.value && maxSalary.value && parseFloat(minSalary.value) > parseFloat(maxSalary.value)) {
                e.preventDefault();
                alert('Minimum salary cannot be greater than maximum salary');
                minSalary.focus();
                document.querySelector('.tab[data-tab="preferences"]').click();
                return;
            }
        });
    </script>
</body>
</html>