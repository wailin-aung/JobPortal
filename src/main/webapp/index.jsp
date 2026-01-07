<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}"/>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JobPortal - Find Your Dream Job</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
            --accent-gradient: linear-gradient(135deg, #f72585 0%, #b5179e 100%);
            --success-gradient: linear-gradient(135deg, #4cc9f0 0%, #4895ef 100%);
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --accent-color: #f72585;
            --light-bg: #f8f9ff;
            --dark-text: #2b2d42;
            --shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
        }
        
        body {
            font-family: 'Inter', 'Segoe UI', system-ui, sans-serif;
            color: var(--dark-text);
            line-height: 1.6;
            overflow-x: hidden;
        }
        
        /* Enhanced Navbar */
        .navbar {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.08);
            padding: 1rem 0;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }
        
        .navbar-brand {
            font-weight: 800;
            font-size: 1.8rem;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .nav-user-badge {
            padding: 0.5rem 1.2rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.9rem;
            background: rgba(67, 97, 238, 0.08);
            border: 2px solid rgba(67, 97, 238, 0.2);
        }
        
        /* Enhanced Hero Section */
        .hero-section {
            background: linear-gradient(135deg, rgba(67, 97, 238, 0.9) 0%, rgba(58, 12, 163, 0.85) 100%),
                        url('https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: white;
            padding: 120px 0 100px;
            margin-top: 76px;
            position: relative;
            overflow: hidden;
        }
        
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
            opacity: 0.3;
        }
        
        .hero-title {
            font-size: 3.8rem;
            font-weight: 900;
            line-height: 1.1;
            margin-bottom: 1.5rem;
            text-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
        }
        
        .hero-subtitle {
            font-size: 1.3rem;
            opacity: 0.95;
            margin-bottom: 3rem;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
        }
        
        /* Search Box Enhancement */
        .search-container {
            max-width: 800px;
            margin: 0 auto 3rem;
        }
        
        .search-box {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(20px);
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 16px;
            padding: 0.5rem;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        
        .search-box:hover,
        .search-box:focus-within {
            background: rgba(255, 255, 255, 0.25);
            border-color: rgba(255, 255, 255, 0.6);
            transform: translateY(-5px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
        }
        
        .search-input {
            background: transparent;
            border: none;
            color: white;
            font-size: 1.1rem;
            padding: 1rem 1.5rem;
        }
        
        .search-input::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }
        
        .search-btn {
            background: white;
            color: var(--primary-color);
            border: none;
            border-radius: 14px;
            padding: 1rem 2.5rem;
            font-weight: 700;
            transition: all 0.3s ease;
            letter-spacing: 0.5px;
        }
        
        .search-btn:hover {
            transform: translateX(5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }
        
        /* Enhanced Feature Cards */
        .section-title {
            font-size: 2.8rem;
            font-weight: 800;
            margin-bottom: 1rem;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-align: center;
        }
        
        .section-subtitle {
            color: #666;
            font-size: 1.1rem;
            text-align: center;
            margin-bottom: 3rem;
        }
        
        .feature-card {
            background: white;
            border-radius: 24px;
            padding: 2.5rem 2rem;
            height: 100%;
            border: none;
            box-shadow: var(--shadow);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            text-align: center;
        }
        
        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--primary-gradient);
        }
        
        .feature-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 25px 60px rgba(67, 97, 238, 0.15);
        }
        
        .feature-icon {
            width: 90px;
            height: 90px;
            border-radius: 22px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 2rem;
            font-size: 2.5rem;
            background: linear-gradient(135deg, rgba(67, 97, 238, 0.1) 0%, rgba(58, 12, 163, 0.1) 100%);
            color: var(--primary-color);
        }
        
        /* Statistics Section Enhancement */
        .stats-section {
            background: linear-gradient(135deg, rgba(67, 97, 238, 0.03) 0%, rgba(58, 12, 163, 0.03) 100%);
            padding: 100px 0;
            position: relative;
        }
        
        .stat-card {
            text-align: center;
            padding: 2rem;
        }
        
        .stat-number {
            font-size: 4rem;
            font-weight: 900;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
            line-height: 1;
        }
        
        /* Enhanced Job Categories */
        .category-card {
            background: white;
            border-radius: 20px;
            padding: 2.5rem 2rem;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 2px solid transparent;
            height: 100%;
        }
        
        .category-card:hover {
            border-color: var(--primary-color);
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(67, 97, 238, 0.15);
        }
        
        .category-icon {
            width: 80px;
            height: 80px;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            font-size: 2.2rem;
            background: var(--primary-gradient);
            color: white;
        }
        
        /* Enhanced CTA Section */
        .cta-section {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            padding: 100px 0;
            position: relative;
            overflow: hidden;
        }
        
        .cta-section::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 40px 40px;
            transform: rotate(30deg);
        }
        
        .cta-title {
            font-size: 3.2rem;
            font-weight: 900;
            margin-bottom: 1.5rem;
        }
        
        /* Buttons Enhancement */
        .btn-primary {
            background: var(--primary-gradient);
            border: none;
            border-radius: 14px;
            padding: 1rem 2.5rem;
            font-weight: 700;
            transition: all 0.3s ease;
            letter-spacing: 0.5px;
        }
        
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(67, 97, 238, 0.4);
        }
        
        .btn-outline-light {
            border: 2px solid rgba(255, 255, 255, 0.4);
            background: transparent;
            border-radius: 14px;
            padding: 1rem 2.5rem;
            font-weight: 700;
        }
        
        .btn-outline-light:hover {
            background: white;
            color: var(--primary-color);
            border-color: white;
        }
        
        /* Modal Styles */
        .auth-modal .modal-dialog {
            max-width: 450px;
        }
        
        .auth-modal .modal-content {
            border-radius: 24px;
            border: none;
            box-shadow: 0 30px 80px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }
        
        .modal-header {
            background: var(--primary-gradient);
            color: white;
            padding: 2.5rem 2rem 2rem;
            border: none;
            text-align: center;
        }
        
        .modal-title {
            font-size: 1.8rem;
            font-weight: 800;
        }
        
        .modal-body {
            padding: 2.5rem 2rem;
        }
        
        .form-control {
            border: 2px solid #e0e7ff;
            border-radius: 12px;
            padding: 1rem 1.5rem;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 4px rgba(67, 97, 238, 0.1);
        }
        
        .form-label {
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 0.5rem;
        }
        
        .auth-form .btn {
            padding: 1rem;
            font-weight: 700;
            border-radius: 12px;
            margin-top: 1rem;
        }
        
        .auth-switch {
            text-align: center;
            padding-top: 1.5rem;
            border-top: 1px solid #e2e8f0;
            margin-top: 1.5rem;
        }
        
        .password-toggle {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #a0aec0;
            cursor: pointer;
        }
        
        /* Footer Enhancement */
        footer {
            background: #1a202c;
            color: #a0aec0;
            padding: 4rem 0 2rem;
        }
        
        .footer-links a {
            color: #cbd5e0;
            text-decoration: none;
            transition: all 0.3s ease;
            display: block;
            margin-bottom: 0.75rem;
        }
        
        .footer-links a:hover {
            color: white;
            transform: translateX(5px);
        }
        
        .footer-social a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            margin-right: 0.5rem;
            transition: all 0.3s ease;
        }
        
        .footer-social a:hover {
            background: var(--primary-color);
            transform: translateY(-3px);
        }
        
        /* Responsive Design */
        @media (max-width: 1200px) {
            .hero-title {
                font-size: 3.2rem;
            }
        }
        
        @media (max-width: 992px) {
            .hero-title {
                font-size: 2.8rem;
            }
            
            .section-title {
                font-size: 2.4rem;
            }
            
            .cta-title {
                font-size: 2.5rem;
            }
        }
        
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.2rem;
            }
            
            .hero-subtitle {
                font-size: 1.1rem;
            }
            
            .search-box {
                flex-direction: column;
                gap: 1rem;
                padding: 1rem;
            }
            
            .search-input, .search-btn {
                width: 100%;
            }
            
            .section-title {
                font-size: 2rem;
            }
            
            .stat-number {
                font-size: 3rem;
            }
            
            .cta-title {
                font-size: 2rem;
            }
        }
        
        @media (max-width: 576px) {
            .hero-title {
                font-size: 1.8rem;
            }
            
            .modal-body {
                padding: 2rem 1.5rem;
            }
            
            .modal-header {
                padding: 2rem 1.5rem 1.5rem;
            }
        }
        
        /* Animations */
        .fade-in {
            animation: fadeIn 0.8s ease-out;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .pulse {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
            <a class="navbar-brand" href="${contextPath}/">
                <i class="fas fa-briefcase me-2"></i>JobPortal
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <i class="fas fa-bars"></i>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <div class="navbar-nav ms-auto align-items-center gap-3">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <div class="nav-user-badge">
                                <i class="fas ${sessionScope.user.role.name() == 'JOBSEEKER' ? 'fa-user-graduate' : 
                                                sessionScope.user.role.name() == 'EMPLOYER' ? 'fa-briefcase' : 'fa-shield-alt'} me-2"></i>
                                ${sessionScope.user.username}
                            </div>
                            
                            <div class="dropdown">
                                <button class="btn btn-outline-primary dropdown-toggle" type="button" 
                                        data-bs-toggle="dropdown">
                                    <i class="fas fa-user-circle me-2"></i>Account
                                </button>
                                <ul class="dropdown-menu">
                                    <li>
                                        <a class="dropdown-item" href="${contextPath}/${sessionScope.user.role.name().toLowerCase()}">
                                            <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                                        </a>
                                    </li>
                                    
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <a class="dropdown-item text-danger" href="${contextPath}/logout">
                                            <i class="fas fa-sign-out-alt me-2"></i>Logout
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <button type="button" class="btn btn-outline-primary" data-bs-toggle="modal" data-bs-target="#loginModal">
                                <i class="fas fa-sign-in-alt me-2"></i>Login
                            </button>
                            <div class="dropdown d-inline-block">
                                <button class="btn btn-outline-primary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                    <i class="fas fa-user-plus me-2"></i>Register
                                </button>
                                <ul class="dropdown-menu">
                                    <li>
                                        <a class="dropdown-item" href="#" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="JOBSEEKER">
                                            <i class="fas fa-user-graduate me-2"></i>As Job Seeker
                                        </a>
                                    </li>
                                    <li>
                                        <a class="dropdown-item" href="#" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="EMPLOYER">
                                            <i class="fas fa-briefcase me-2"></i>As Employer
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row justify-content-center text-center">
                <div class="col-lg-10">
                    <h1 class="hero-title animate__animated animate__fadeInDown">
                        Find Your <span class="text-warning">Dream Job</span> Today
                    </h1>
                    <p class="hero-subtitle animate__animated animate__fadeInDown animate__delay-1s">
                        Connect with top employers and discover thousands of exciting opportunities across various industries worldwide
                    </p>
                    
                    <div class="search-container animate__animated animate__fadeInUp animate__delay-2s">
                        <form action="${contextPath}/job/search" method="get" class="search-box d-flex">
                            <input type="text" name="keyword" class="search-input flex-grow-1" 
                                   placeholder="Job title, keywords, or company">
                            <button type="submit" class="search-btn">
                                <i class="fas fa-search me-2"></i>Search Jobs
                            </button>
                        </form>
                    </div>
                    
                    <div class="mt-4 animate__animated animate__fadeInUp animate__delay-3s">
                        <span class="text-white-50 me-3">Quick access:</span>
                        <button type="button" class="btn btn-outline-light me-2" data-bs-toggle="modal" data-bs-target="#loginModal">
                            <i class="fas fa-sign-in-alt me-2"></i>Login
                        </button>
                        <div class="dropdown d-inline-block">
                            <button class="btn btn-outline-light dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                <i class="fas fa-user-plus me-2"></i>Register
                            </button>
                            <ul class="dropdown-menu">
                                <li>
                                    <a class="dropdown-item" href="#" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="JOBSEEKER">
                                        <i class="fas fa-user-graduate me-2"></i>As Job Seeker
                                    </a>
                                </li>
                                <li>
                                    <a class="dropdown-item" href="#" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="EMPLOYER">
                                        <i class="fas fa-briefcase me-2"></i>As Employer
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="py-5 bg-light">
        <div class="container py-5">
            <h2 class="section-title fade-in">Why Choose JobPortal?</h2>
            <p class="section-subtitle">We provide the best platform for job seekers and employers to connect</p>
            
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card fade-in">
                        <div class="feature-icon">
                            <i class="fas fa-search"></i>
                        </div>
                        <h4 class="fw-bold mb-3">Smart Job Search</h4>
                        <p class="text-muted mb-4">Advanced AI-powered search filters to find the perfect job based on your skills and preferences.</p>
                        <ul class="list-unstyled text-start">
                            <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Personalized recommendations</li>
                            <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Salary insights</li>
                            <li><i class="fas fa-check text-success me-2"></i>Location-based search</li>
                        </ul>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="feature-card fade-in" style="animation-delay: 0.2s">
                        <div class="feature-icon">
                            <i class="fas fa-building"></i>
                        </div>
                        <h4 class="fw-bold mb-3">Top Companies</h4>
                        <p class="text-muted mb-4">Connect with Fortune 500 companies, innovative startups, and industry leaders across all sectors.</p>
                        <ul class="list-unstyled text-start">
                            <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Direct company access</li>
                            <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Verified employers</li>
                            <li><i class="fas fa-check text-success me-2"></i>Company reviews</li>
                        </ul>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="feature-card fade-in" style="animation-delay: 0.4s">
                        <div class="feature-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h4 class="fw-bold mb-3">Secure Platform</h4>
                        <p class="text-muted mb-4">Your data is protected with military-grade encryption and advanced privacy controls.</p>
                        <ul class="list-unstyled text-start">
                            <li class="mb-2"><i class="fas fa-check text-success me-2"></i>End-to-end encryption</li>
                            <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Privacy controls</li>
                            <li><i class="fas fa-check text-success me-2"></i>Secure applications</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Statistics Section -->
    <section class="stats-section">
        <div class="container">
            <div class="row g-4">
                <div class="col-6 col-md-3">
                    <div class="stat-card">
                        <div class="stat-number" data-count="10000">0</div>
                        <p class="text-muted fw-medium">Active Jobs</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-card">
                        <div class="stat-number" data-count="5000">0</div>
                        <p class="text-muted fw-medium">Companies</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-card">
                        <div class="stat-number" data-count="50000">0</div>
                        <p class="text-muted fw-medium">Job Seekers</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-card">
                        <div class="stat-number" data-count="95">0</div>
                        <p class="text-muted fw-medium">Success Rate</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Job Categories -->
    <section class="py-5">
        <div class="container py-5">
            <h2 class="section-title fade-in">Popular Job Categories</h2>
            <p class="section-subtitle">Explore opportunities in high-demand fields</p>
            
            <div class="row g-4">
                <div class="col-6 col-md-3">
                    <div class="category-card">
                        <div class="category-icon">
                            <i class="fas fa-laptop-code"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Technology</h5>
                        <p class="text-muted small">1,200+ Jobs</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="category-card">
                        <div class="category-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Finance</h5>
                        <p class="text-muted small">800+ Jobs</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="category-card">
                        <div class="category-icon">
                            <i class="fas fa-stethoscope"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Healthcare</h5>
                        <p class="text-muted small">1,500+ Jobs</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="category-card">
                        <div class="category-icon">
                            <i class="fas fa-graduation-cap"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Education</h5>
                        <p class="text-muted small">600+ Jobs</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action -->
    <section class="cta-section">
        <div class="container position-relative">
            <div class="row justify-content-center text-center">
                <div class="col-lg-8">
                    <h2 class="cta-title mb-4">Ready to Start Your Career Journey?</h2>
                    <p class="lead mb-5 opacity-90">
                        Join thousands of professionals who found their dream jobs through JobPortal
                    </p>
                    
                    <div class="d-flex justify-content-center flex-wrap gap-3">
                        <button type="button" class="btn btn-light btn-lg px-4 py-3" data-bs-toggle="modal" data-bs-target="#loginModal">
                            <i class="fas fa-sign-in-alt me-2"></i>Sign In
                        </button>
                        <button type="button" class="btn btn-outline-light btn-lg px-4 py-3" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="JOBSEEKER">
                            <i class="fas fa-user-plus me-2"></i>Create Account
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-4 mb-4">
                    <h4 class="text-white mb-4">
                        <i class="fas fa-briefcase me-2"></i>JobPortal
                    </h4>
                    <p class="mb-4">Connecting talent with opportunity since 2024. Your career success is our mission.</p>
                    <div class="footer-social">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                
                <div class="col-lg-2 col-md-4 mb-4">
                    <h6 class="text-white mb-4">For Job Seekers</h6>
                    <div class="footer-links">
                        <a href="#" data-bs-toggle="modal" data-bs-target="#loginModal">Browse Jobs</a>
                        <a href="#" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="JOBSEEKER">Create Account</a>
                        <a href="#">Career Resources</a>
                        <a href="#">Resume Builder</a>
                    </div>
                </div>
                
                <div class="col-lg-2 col-md-4 mb-4">
                    <h6 class="text-white mb-4">For Employers</h6>
                    <div class="footer-links">
                        <a href="#" data-bs-toggle="modal" data-bs-target="#registerModal" data-role="EMPLOYER">Post Jobs</a>
                        <a href="#" data-bs-toggle="modal" data-bs-target="#loginModal">Find Candidates</a>
                        <a href="#">Employer Solutions</a>
                        <a href="#">Pricing Plans</a>
                    </div>
                </div>
                
                <div class="col-lg-2 col-md-4 mb-4">
                    <h6 class="text-white mb-4">Company</h6>
                    <div class="footer-links">
                        <a href="#">About Us</a>
                        <a href="#">Contact</a>
                        <a href="#">Careers</a>
                        <a href="#">Privacy Policy</a>
                    </div>
                </div>
                
                <div class="col-lg-2 mb-4">
                    <h6 class="text-white mb-4">Support</h6>
                    <div class="footer-links">
                        <a href="#">Help Center</a>
                        <a href="#">FAQs</a>
                        <a href="#">Contact Support</a>
                        <a href="#">Terms of Service</a>
                    </div>
                </div>
            </div>
            
            <hr class="border-secondary my-5">
            
            <div class="row">
                <div class="col-md-6 mb-3">
                    <p class="mb-0">&copy; 2024 JobPortal. All rights reserved.</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <a href="#" class="text-muted me-3">Privacy Policy</a>
                    <a href="#" class="text-muted me-3">Terms of Service</a>
                    <a href="#" class="text-muted">Cookie Policy</a>
                </div>
            </div>
        </div>
    </footer>

    <!-- Login Modal -->
    <div class="modal fade auth-modal" id="loginModal" tabindex="-1" aria-labelledby="loginModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-sign-in-alt me-2"></i>Welcome Back</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <c:if test="${not empty param.error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i>
                            Invalid username or password
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>
                    
                    <form id="loginForm" action="${contextPath}/login" method="post" class="auth-form">
                        <input type="hidden" name="mode" value="login" />
                        
                        <div class="mb-4">
                            <label for="loginUsername" class="form-label">Username</label>
                            <input type="text" class="form-control" id="loginUsername" name="userName" 
                                   required placeholder="Enter your username">
                        </div>
                        
                        <div class="mb-4">
                            <label for="loginPassword" class="form-label">Password</label>
                            <div class="position-relative">
                                <input type="password" class="form-control" id="loginPassword" name="password" 
                                       required placeholder="Enter your password">
                                <button type="button" class="password-toggle" id="toggleLoginPassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        
                        <div class="mb-4">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="rememberMe">
                                <label class="form-check-label" for="rememberMe">
                                    Remember me
                                </label>
                            </div>
                        </div>
                        
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-sign-in-alt me-2"></i>Sign In
                        </button>
                    </form>
                    
                    <div class="auth-switch">
                        <p class="mb-0">Don't have an account? 
                            <a href="#" class="text-primary fw-bold" data-bs-toggle="modal" data-bs-target="#registerModal" onclick="setDefaultRole('JOBSEEKER')">
                                Sign up as Job Seeker
                            </a> or 
                            <a href="#" class="text-primary fw-bold" data-bs-toggle="modal" data-bs-target="#registerModal" onclick="setDefaultRole('EMPLOYER')">
                                Employer
                            </a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Registration Modal -->
    <div class="modal fade auth-modal" id="registerModal" tabindex="-1" aria-labelledby="registerModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-user-plus me-2"></i>Create Account</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <c:if test="${not empty param.error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i>
                            Registration failed. Please try again.
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>
                    
                    <form id="registerForm" action="${contextPath}/login" method="post" class="auth-form">
                        <input type="hidden" name="mode" value="register" />
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="registerUsername" class="form-label">Username</label>
                                <input type="text" class="form-control" id="registerUsername" name="username" 
                                       required placeholder="Choose username">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="fullName" class="form-label">Full Name</label>
                                <input type="text" class="form-control" id="fullName" name="fullName" 
                                       required placeholder="Your full name">
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="registerEmail" class="form-label">Email Address</label>
                            <input type="email" class="form-control" id="registerEmail" name="email" 
                                   required placeholder="you@example.com">
                        </div>
                        
                        <div class="mb-3">
                            <label for="registerPassword" class="form-label">Password</label>
                            <div class="position-relative">
                                <input type="password" class="form-control" id="registerPassword" name="password" 
                                       required placeholder="Minimum 6 characters">
                                <button type="button" class="password-toggle" id="toggleRegisterPassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <div class="form-text">Must be at least 6 characters long</div>
                        </div>
                        
                        <div class="mb-4">
                            <label for="userType" class="form-label">I want to join as</label>
                            <div class="row g-2">
                                <div class="col-6">
                                    <input type="radio" class="btn-check" name="userType" id="jobseekerRole" value="JOBSEEKER" autocomplete="off" checked>
                                    <label class="btn btn-outline-primary w-100" for="jobseekerRole">
                                        <i class="fas fa-user-graduate me-2"></i>Job Seeker
                                    </label>
                                </div>
                                <div class="col-6">
                                    <input type="radio" class="btn-check" name="userType" id="employerRole" value="EMPLOYER" autocomplete="off">
                                    <label class="btn btn-outline-primary w-100" for="employerRole">
                                        <i class="fas fa-briefcase me-2"></i>Employer
                                    </label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="mb-4">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="terms" required>
                                <label class="form-check-label" for="terms">
                                    I agree to the <a href="#" class="text-primary">Terms of Service</a> and <a href="#" class="text-primary">Privacy Policy</a>
                                </label>
                            </div>
                        </div>
                        
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-user-plus me-2"></i>Create Account
                        </button>
                    </form>
                    
                    <div class="auth-switch">
                        <p class="mb-0">Already have an account? 
                            <a href="#" class="text-primary fw-bold" data-bs-toggle="modal" data-bs-target="#loginModal">
                                Sign in here
                            </a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Password toggle functionality
            function setupPasswordToggle(toggleId, inputId) {
                const toggleBtn = document.getElementById(toggleId);
                const passwordInput = document.getElementById(inputId);
                
                if (toggleBtn && passwordInput) {
                    toggleBtn.addEventListener('click', function() {
                        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                        passwordInput.setAttribute('type', type);
                        this.innerHTML = type === 'password' ? '<i class="fas fa-eye"></i>' : '<i class="fas fa-eye-slash"></i>';
                    });
                }
            }
            
            // Setup password toggles
            setupPasswordToggle('toggleLoginPassword', 'loginPassword');
            setupPasswordToggle('toggleRegisterPassword', 'registerPassword');
            
            // Animated counter for statistics
            const counters = document.querySelectorAll('.stat-number');
            counters.forEach(counter => {
                const target = parseInt(counter.getAttribute('data-count'));
                const suffix = counter.textContent.includes('%') ? '%' : '';
                let count = 0;
                const duration = 2000;
                const increment = target / (duration / 16);
                
                const updateCount = () => {
                    if (count < target) {
                        count += increment;
                        counter.textContent = Math.ceil(count) + suffix;
                        setTimeout(updateCount, 16);
                    } else {
                        counter.textContent = target + suffix;
                    }
                };
                
                // Start counting when element is in viewport
                const counterObserver = new IntersectionObserver((entries) => {
                    entries.forEach(entry => {
                        if (entry.isIntersecting) {
                            updateCount();
                            counterObserver.unobserve(entry.target);
                        }
                    });
                }, { threshold: 0.5 });
                
                counterObserver.observe(counter);
            });
            
            // Navbar scroll effect
            window.addEventListener('scroll', function() {
                const navbar = document.querySelector('.navbar');
                if (window.scrollY > 50) {
                    navbar.style.padding = '0.5rem 0';
                    navbar.style.boxShadow = '0 4px 20px rgba(0, 0, 0, 0.1)';
                } else {
                    navbar.style.padding = '1rem 0';
                    navbar.style.boxShadow = '0 4px 30px rgba(0, 0, 0, 0.08)';
                }
            });
            
            // Auto-focus username field when login modal opens
            const loginModal = document.getElementById('loginModal');
            if (loginModal) {
                loginModal.addEventListener('shown.bs.modal', function() {
                    document.getElementById('loginUsername').focus();
                });
            }
            
            // Auto-focus username field when register modal opens
            const registerModal = document.getElementById('registerModal');
            if (registerModal) {
                registerModal.addEventListener('shown.bs.modal', function() {
                    document.getElementById('registerUsername').focus();
                });
            }
            
            // Switch between modals
            document.querySelectorAll('[data-bs-target="#registerModal"]').forEach(link => {
                link.addEventListener('click', function() {
                    const role = this.getAttribute('data-role');
                    if (role) {
                        if (role === 'JOBSEEKER') {
                            document.getElementById('jobseekerRole').checked = true;
                        } else if (role === 'EMPLOYER') {
                            document.getElementById('employerRole').checked = true;
                        }
                    }
                });
            });
            
            // Form validation
            const registerForm = document.getElementById('registerForm');
            if (registerForm) {
                registerForm.addEventListener('submit', function(e) {
                    const password = document.getElementById('registerPassword').value;
                    if (password.length < 6) {
                        e.preventDefault();
                        alert('Password must be at least 6 characters long');
                        return false;
                    }
                });
            }
            
            // Smooth scroll for anchor links
            document.querySelectorAll('a[href^="#"]').forEach(anchor => {
                anchor.addEventListener('click', function(e) {
                    const href = this.getAttribute('href');
                    if (href.startsWith('#')) {
                        e.preventDefault();
                        const target = document.querySelector(href);
                        if (target) {
                            window.scrollTo({
                                top: target.offsetTop - 80,
                                behavior: 'smooth'
                            });
                        }
                    }
                });
            });
            
            // Add animation on scroll
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('fade-in');
                    }
                });
            }, observerOptions);
            
            document.querySelectorAll('.feature-card, .category-card').forEach(el => {
                observer.observe(el);
            });
            
            // Set default role for registration
            window.setDefaultRole = function(role) {
                if (role === 'JOBSEEKER') {
                    document.getElementById('jobseekerRole').checked = true;
                } else if (role === 'EMPLOYER') {
                    document.getElementById('employerRole').checked = true;
                }
            };
        });
    </script>
</body>
</html>