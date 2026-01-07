<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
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
            background-color: #f5f7fa;
            padding: 20px;
        }
        
        .profile-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 15px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        
        .profile-header {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
            padding: 25px;
            position: relative;
        }
        
        .profile-header-content {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .profile-photo {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            border: 3px solid rgba(255,255,255,0.3);
            object-fit: cover;
            background: white;
        }
        
        .profile-info h1 {
            font-size: 24px;
            margin-bottom: 8px;
        }
        
        .profile-info p {
            opacity: 0.9;
            font-size: 15px;
        }
        
        .header-actions {
            position: absolute;
            top: 25px;
            right: 25px;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s;
        }
        
        .btn-primary {
            background: white;
            color: #3498db;
        }
        
        .btn-primary:hover {
            background: #f8f9fa;
        }
        
        .btn-danger {
            background: #e74c3c;
            color: white;
        }
        
        .btn-danger:hover {
            background: #c0392b;
        }
        
        .profile-content {
            padding: 25px;
        }
        
        .section {
            margin-bottom: 25px;
        }
        
        .section-title {
            font-size: 18px;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 2px solid #f0f0f0;
            display: flex;
            align-items: center;
        }
        
        .section-title i {
            margin-right: 10px;
            color: #3498db;
        }
        
        .skills-list {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        
        .skill-tag {
            background: #e8f4fd;
            color: #31708f;
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 13px;
            font-weight: 500;
        }
        
        .experience-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        
        .experience-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 6px;
            border-left: 3px solid #3498db;
        }
        
        .exp-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 8px;
        }
        
        .exp-title {
            font-weight: 600;
            color: #2c3e50;
            font-size: 16px;
        }
        
        .exp-company {
            color: #3498db;
            font-size: 14px;
        }
        
        .exp-duration {
            background: #e9ecef;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 12px;
            color: #666;
            white-space: nowrap;
        }
        
        .exp-details {
            color: #666;
            font-size: 14px;
            line-height: 1.5;
            margin-top: 8px;
        }
        
        .preferences-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 15px;
        }
        
        .pref-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 6px;
        }
        
        .pref-label {
            font-weight: 600;
            color: #3498db;
            font-size: 13px;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .pref-value {
            color: #333;
            font-size: 15px;
        }
        
        .type-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-top: 5px;
        }
        
        .type-tag {
            background: #e3f2fd;
            color: #1976d2;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 12px;
        }
        
        .empty-state {
            text-align: center;
            padding: 30px;
            color: #888;
        }
        
        .empty-state h3 {
            margin-bottom: 10px;
            color: #666;
        }
        
        .profile-actions {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        @media (max-width: 768px) {
            .profile-header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-actions {
                position: relative;
                top: 0;
                right: 0;
                margin-top: 15px;
                text-align: center;
            }
            
            .profile-header {
                padding: 20px;
            }
            
            .profile-content {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
	 <jsp:include page="sidebar.jsp" />
	<main>
    <div class="profile-container">
        <c:choose>
            <c:when test="${empty jobSeeker}">
                <div class="empty-state">
                    <h3>No Profile Found</h3>
                    <p>You haven't created a profile yet.</p>
                    <div style="margin-top: 20px;">
                        <a href="jobseeker?mode=new" class="btn btn-primary">Create Profile</a>
                    </div>
                </div>
            </c:when>
            
            <c:otherwise>
                <!-- Header -->
                <div class="profile-header">
                    <div class="profile-header-content">
                        <c:choose>
                            <c:when test="${not empty jobSeeker.profilePhoto}">
                                <img src="${jobSeeker.profilePhoto}" alt="Profile" class="profile-photo">
                            </c:when>
                            <c:otherwise>
                                <div class="profile-photo" style="display: flex; align-items: center; justify-content: center; font-size: 36px; color: #3498db;">
                                    ${jobSeeker.fullName.charAt(0)}
                                </div>
                            </c:otherwise>
                        </c:choose>
                        <div class="profile-info">
                            <h1>${jobSeeker.fullName}</h1>
                            <p>${jobSeeker.email}</p>
                        </div>
                    </div>
                    <div class="header-actions">
                        <a href="jobseeker?mode=edit&id=${jobSeeker.profileId}" class="btn btn-primary">Edit Profile</a>
                    </div>
                </div>
                
                <!-- Content -->
                <div class="profile-content">
                    <!-- Skills -->
                    <div class="section">
                        <div class="section-title">
                            <span>🎯</span> Skills
                        </div>
                        <c:choose>
                            <c:when test="${not empty jobSeeker.skills}">
                                <div class="skills-list">
                                    <c:forTokens items="${jobSeeker.skills}" delims="," var="skill">
                                        <span class="skill-tag">${skill.trim()}</span>
                                    </c:forTokens>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <p style="color: #888; font-style: italic;">No skills added</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <!-- Experience -->
                    <div class="section">
                        <div class="section-title">
                            <span>💼</span> Work Experience
                        </div>
                        <c:choose>
                            <c:when test="${not empty jobSeeker.experiences}">
                                <div class="experience-list">
                                    <c:forEach items="${jobSeeker.experiences}" var="exp">
                                        <div class="experience-item">
                                            <div class="exp-header">
                                                <div>
                                                    <div class="exp-title">${exp.jobTitle}</div>
                                                    <div class="exp-company">${exp.companyName}</div>
                                                    <c:if test="${not empty exp.companyLocation}">
                                                        <div style="color: #666; font-size: 13px; margin-top: 3px;">
                                                            📍 ${exp.companyLocation}
                                                        </div>
                                                    </c:if>
                                                </div>
                                                <div class="exp-duration">
                                                    <fmt:formatDate value="${exp.startDate}" pattern="MMM yyyy" />
                                                    <c:choose>
                                                        <c:when test="${empty exp.endDate}">- Present</c:when>
                                                        <c:otherwise>- <fmt:formatDate value="${exp.endDate}" pattern="MMM yyyy" /></c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                            <c:if test="${not empty exp.employmentType}">
                                                <div style="margin: 8px 0;">
                                                    <span class="type-tag">${exp.employmentType}</span>
                                                </div>
                                            </c:if>
                                            <c:if test="${not empty exp.description}">
                                                <div class="exp-details">${exp.description}</div>
                                            </c:if>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <p style="color: #888; font-style: italic;">No work experience added</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <!-- Preferences -->
                    <c:if test="${not empty jobSeeker.preferences}">
                        <div class="section">
                            <div class="section-title">
                                <span>🎯</span> Job Preferences
                            </div>
                            <div class="preferences-grid">
                                <c:if test="${not empty jobSeeker.preferences.jobTitle}">
                                    <div class="pref-item">
                                        <div class="pref-label">Desired Role</div>
                                        <div class="pref-value">${jobSeeker.preferences.jobTitle}</div>
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty jobSeeker.preferences.industry}">
                                    <div class="pref-item">
                                        <div class="pref-label">Industry</div>
                                        <div class="pref-value">${jobSeeker.preferences.industry}</div>
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty jobSeeker.preferences.employmentType}">
                                    <div class="pref-item">
                                        <div class="pref-label">Employment Types</div>
                                        <div class="type-tags">
                                            <c:forEach items="${jobSeeker.preferences.employmentType}" var="type">
                                                <span class="type-tag">${type}</span>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty jobSeeker.preferences.minSalary || not empty jobSeeker.preferences.maxSalary}">
                                    <div class="pref-item">
                                        <div class="pref-label">Salary Range</div>
                                        <div class="pref-value">
                                            <c:if test="${not empty jobSeeker.preferences.minSalary}">
                                                <fmt:formatNumber value="${jobSeeker.preferences.minSalary}" pattern="#,##0"/>MMK
                                            </c:if>
                                            <c:if test="${not empty jobSeeker.preferences.minSalary && not empty jobSeeker.preferences.maxSalary}"> - </c:if>
                                            <c:if test="${not empty jobSeeker.preferences.maxSalary}">
                                                <fmt:formatNumber value="${jobSeeker.preferences.maxSalary}" pattern="#,##0"/>MMK
                                            </c:if>
                                        </div>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </c:if>
                    
                    <!-- Actions -->
                    <div class="profile-actions">
                        <a href="jobseeker?mode=edit&id=${jobSeeker.profileId}" class="btn btn-primary">Edit Profile</a>
                       
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    </main>
</body>
</html>