<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
</main>
<!-- End Main Content -->

<!-- Footer -->
<footer class="bg-dark text-white pt-5 pb-4">
	<div class="container">
		<div class="row">
			<!-- Company Information -->
			<div class="col-lg-4 col-md-6 mb-4">
				<h5 class="text-white mb-4">
					<i class="fas fa-briefcase me-2"></i>JobPortal
				</h5>
				<p class="text-white-50">Connecting talented professionals with
					great opportunities. Find your dream job or the perfect candidate
					with our platform.</p>
				<div class="d-flex gap-3 mt-3">
					<a href="#" class="text-white-50 social-icon"> <i
						class="fab fa-facebook-f fa-lg"></i>
					</a> <a href="#" class="text-white-50 social-icon"> <i
						class="fab fa-twitter fa-lg"></i>
					</a> <a href="#" class="text-white-50 social-icon"> <i
						class="fab fa-linkedin-in fa-lg"></i>
					</a> <a href="#" class="text-white-50 social-icon"> <i
						class="fab fa-instagram fa-lg"></i>
					</a>
				</div>
			</div>

			<!-- Quick Links -->
			<div class="col-lg-2 col-md-6 mb-4">
				<h6 class="text-uppercase fw-bold mb-4">For Job Seekers</h6>
				<ul class="list-unstyled">
					<li class="mb-2"><a
						href="${pageContext.request.contextPath}/job/list"
						class="text-white-50 text-decoration-none">Browse Jobs</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Career Advice</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Resume Builder</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Job Alerts</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Salary Calculator</a></li>
				</ul>
			</div>

			<!-- For Employers -->
			<div class="col-lg-2 col-md-6 mb-4">
				<h6 class="text-uppercase fw-bold mb-4">For Employers</h6>
				<ul class="list-unstyled">
					<li class="mb-2"><a
						href="${pageContext.request.contextPath}/job/post"
						class="text-white-50 text-decoration-none">Post a Job</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Browse Candidates</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Recruiting
							Solutions</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Pricing Plans</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Employer Blog</a></li>
				</ul>
			</div>

			<!-- Resources -->
			<div class="col-lg-2 col-md-6 mb-4">
				<h6 class="text-uppercase fw-bold mb-4">Resources</h6>
				<ul class="list-unstyled">
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Help Center</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">FAQ</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Blog</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Community</a></li>
					<li class="mb-2"><a href="#"
						class="text-white-50 text-decoration-none">Webinars</a></li>
				</ul>
			</div>

			<!-- Contact Info -->
			<div class="col-lg-2 col-md-6 mb-4">
				<h6 class="text-uppercase fw-bold mb-4">Contact</h6>
				<ul class="list-unstyled">
					<li class="mb-2"><i
						class="fas fa-map-marker-alt me-2 text-primary"></i> <span
						class="text-white-50">123 Tech Street, City</span></li>
					<li class="mb-2"><i class="fas fa-phone me-2 text-primary"></i>
						<span class="text-white-50">+1 (555) 123-4567</span></li>
					<li class="mb-2"><i class="fas fa-envelope me-2 text-primary"></i>
						<span class="text-white-50">info@jobportal.com</span></li>
					<li class="mb-2"><i class="fas fa-clock me-2 text-primary"></i>
						<span class="text-white-50">Mon-Fri: 9AM-6PM</span></li>
				</ul>
			</div>
		</div>

		<hr class="border-white-50 my-4">

		<!-- Bottom Footer -->
		<div class="row align-items-center">
			<div class="col-md-6 mb-3 mb-md-0">
				<p class="text-white-50 mb-0">&copy; 2023 JobPortal. All rights
					reserved.</p>
			</div>
			<div class="col-md-6 text-md-end">
				<a href="#" class="text-white-50 text-decoration-none me-3">Privacy
					Policy</a> <a href="#" class="text-white-50 text-decoration-none me-3">Terms
					of Service</a> <a href="#" class="text-white-50 text-decoration-none">Cookie
					Policy</a>
			</div>
		</div>
	</div>

	<!-- Back to Top Button -->
	<div class="position-fixed bottom-0 end-0 m-3">
		<button class="btn btn-primary rounded-circle shadow back-to-top"
			style="width: 50px; height: 50px;">
			<i class="fas fa-arrow-up"></i>
		</button>
	</div>
</footer>

<!-- Bootstrap & jQuery JS -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Custom JavaScript -->
<script src="${pageContext.request.contextPath}/js/script.js"></script>

<script>
        // Back to top functionality
        $(document).ready(function() {
            // Show/hide back to top button
            $(window).scroll(function() {
                if ($(this).scrollTop() > 300) {
                    $('.back-to-top').fadeIn();
                } else {
                    $('.back-to-top').fadeOut();
                }
            });
            
            // Smooth scroll to top
            $('.back-to-top').click(function() {
                $('html, body').animate({scrollTop: 0}, 800);
                return false;
            });
            
            // Initialize tooltips
            const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            const tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
            
            // Initialize popovers
            const popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'));
            const popoverList = popoverTriggerList.map(function (popoverTriggerEl) {
                return new bootstrap.Popover(popoverTriggerEl);
            });
            
            // Auto-dismiss alerts after 5 seconds
            $('.alert').delay(5000).fadeOut('slow', function() {
                $(this).alert('close');
            });
        });
    </script>
