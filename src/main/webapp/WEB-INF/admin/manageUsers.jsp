<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Admin Panel</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Include all CSS/JS from dashboard.jsp -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom.css">
    
    <style>
 
    /* Add to your existing styles */
    
    /* Modal enhancements */
    .modal-lg {
        max-width: 900px;
    }
    
    .modal-body {
        max-height: 70vh;
        overflow-y: auto;
    }
    
    /* User avatar in modal */
    .user-initial-avatar {
        width: 100px;
        height: 100px;
        border-radius: 50%;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: bold;
        margin: 0 auto;
    }
    
    /* Card styling in modal */
    .modal .card {
        border: 1px solid #e3e6f0;
        border-radius: 0.35rem;
        box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
    }
    
    .modal .card-header {
        background-color: #f8f9fc;
        border-bottom: 1px solid #e3e6f0;
    }
    
    /* Table styling in modal */
    .modal .table-borderless td {
        padding: 0.75rem 0;
        vertical-align: middle;
    }
    
    .modal .table-borderless tr:not(:last-child) {
        border-bottom: 1px solid #e3e6f0;
    }
    
    /* Activity timeline */
    .activity-timeline {
        position: relative;
        padding-left: 20px;
    }
    
    .activity-item {
        position: relative;
        margin-bottom: 20px;
    }
    
    .activity-indicator {
        position: absolute;
        left: -20px;
        top: 0;
        width: 12px;
        height: 12px;
        border-radius: 50%;
        background-color: #3498db;
        border: 2px solid white;
        box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
    }
    
    .activity-content {
        padding-left: 10px;
    }
    
    .activity-content small {
        color: #6c757d;
        font-size: 0.85em;
    }
    
    .activity-content p {
        margin-bottom: 0;
        color: #2c3e50;
    }
    
    /* Toast notifications */
    .toast {
        min-width: 300px;
        box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
    }
    
        .admin-sidebar {
            background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%);
            min-height: 100vh;
            color: white;
            position: fixed;
            width: 250px;
            top: 0;
            left: 0;
            z-index: 1000;
            padding-top: 20px;
        }
        
        .admin-main {
            margin-left: 250px;
            padding: 20px;
            background-color: #f8f9fa;
            min-height: 100vh;
        }
        
        .sidebar-link {
            color: #ecf0f1;
            padding: 12px 20px;
            display: block;
            text-decoration: none;
            border-left: 4px solid transparent;
            transition: all 0.3s;
        }
        
        .sidebar-link:hover, .sidebar-link.active {
            background-color: rgba(255,255,255,0.1);
            border-left-color: #3498db;
            color: white;
        }
        
        .admin-header {
            background: white;
            padding: 15px 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .stat-card {
            border: none;
            border-radius: 10px;
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .badge-job {
            font-size: 0.75em;
            padding: 0.4em 0.8em;
        }
        
        .badge-active {
            background-color: #2ecc71;
        }
        
        .badge-expired {
            background-color: #e74c3c;
        }
        
        .badge-pending {
            background-color: #f39c12;
        }
        
        .job-company {
            font-weight: 500;
            color: #2c3e50;
        }
        
        .job-title {
            color: #3498db;
            font-weight: 600;
        }
        
        .action-buttons .btn {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
        }
    </style>
</head>
<body>
     <jsp:include page="sidebar.jsp" />


    <!-- Main Content -->
    <div class="admin-main">
        <div class="admin-header">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="mb-0">Manage Users</h4>
                    <p class="text-muted mb-0">Manage job seekers, employers, and administrators</p>
                </div>
                <
            </div>
        </div>

        <!-- User Filters -->
        <div class="card mb-4">
            <div class="card-body">
                <form id="userFilterForm">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label">Search</label>
                            <input type="text" class="form-control" placeholder="Search users...">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Role</label>
                            <select class="form-select">
                                <option value="">All Roles</option>
                                <option value="JOBSEEKER">JOBSEEKER</option>
                                <option value="EMPLOYER">EMPLOYER</option>
                            </select>
                        </div>
                        
                        <div class="col-md-3">
                            <label class="form-label">&nbsp;</label>
                            <div>
                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="fas fa-filter me-2"></i>Filter
                                </button>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <!-- Users Table -->
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover" id="usersTable">
                        <thead>
                            <tr>
                                <th>
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="selectAll">
                                    </div>
                                </th>
                                <th>User</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Joined Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Sample Data - Replace with real data -->
		                <c:forEach var="u" items="${users}" varStatus="status">
						    <tr data-user-id="${u.id}">
						        <td>
						            <div class="form-check">
						                <input class="form-check-input user-checkbox" type="checkbox" value="${u.id}">
						            </div>
						        </td>
						        <td>
						            <div class="d-flex align-items-center">
						                <div class="flex-shrink-0">
						                    <div class="bg-primary rounded-circle d-flex align-items-center justify-content-center" 
						                         style="width: 40px; height: 40px;">
						                        <i class="fas fa-user text-white"></i>
						                    </div>
						                </div>
						                <div class="flex-grow-1 ms-3">
						                    <h6 class="mb-0">${u.fullName}</h6>
						                    <small class="text-muted">@${u.username}</small>
						                </div>
						            </div>
						        </td>
						        <td>${u.email}</td>
						        <td>
						            <span class="badge 
						                ${u.role == 'ADMIN' ? 'bg-danger' : 
						                  u.role == 'EMPLOYER' ? 'bg-info' : 'bg-primary'}">
						                ${u.role}
						            </span>
						        </td>
						        
						        <td>${u.created_at}</td>
						        <td>
						            <div class="btn-group" role="group">
						                <button class="btn btn-sm btn-outline-primary view-user-btn" 
						                        title="View Profile" data-bs-toggle="tooltip">
						                    <i class="fas fa-eye"></i>
						                </button>
						               
						                <button class="btn btn-sm btn-outline-danger delete-user-btn" 
						                        title="Delete" data-bs-toggle="tooltip" data-user-id="${u.id}">
						                    <i class="fas fa-trash"></i>
						                </button>
						            </div>
						        </td>
						    </tr>
						</c:forEach>
                            <!-- Add more rows as needed -->
                        </tbody>
                    </table>
                </div>
                
                <!-- Bulk Actions -->
                
            </div>
        </div>
    </div>

    

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
$(document).ready(function() {
    // Initialize DataTable
    const usersTable = $('#usersTable').DataTable({
        "order": [[1, "asc"]],
        "pageLength": 25,
        "language": {
            "search": "Search users:",
            "lengthMenu": "Show _MENU_ entries",
            "info": "Showing _START_ to _END_ of _TOTAL_ users"
        },
        "columnDefs": [
            {
                "orderable": false,
                "targets": [0, 5]
            },
            {
                "searchable": false,
                "targets": [0, 5]
            }
        ]
    });

    // Custom search for role filter
    function filterByRole(role) {
        if (!role || role === '') {
            usersTable.columns(3).search('').draw();
            return;
        }
        
        $.fn.dataTable.ext.search.push(
            function(settings, data, dataIndex) {
                const roleText = data[3] || '';
                return roleText.includes(role);
            }
        );
        usersTable.draw();
        $.fn.dataTable.ext.search.pop();
    }

    // Filter form submission
    $('#userFilterForm').on('submit', function(e) {
        e.preventDefault();
        const searchTerm = $(this).find('input[type="text"]').val();
        const role = $(this).find('select').eq(0).val();
        
        usersTable.search(searchTerm).draw();
        filterByRole(role);
        
        return false;
    });

    // Reset filters
    $(document).on('click', '#resetFilters', function() {
        $('#userFilterForm')[0].reset();
        usersTable.search('').columns().search('').draw();
        $.fn.dataTable.ext.search = [];
        usersTable.draw();
    });

    // Select All checkbox functionality
    $('#selectAll').on('click', function() {
        const isChecked = $(this).prop('checked');
        $('.user-checkbox').prop('checked', isChecked);
        updateBulkActions();
    });

    // Individual checkbox functionality
    $(document).on('change', '.user-checkbox', function() {
        const totalCheckboxes = $('.user-checkbox').length;
        const checkedCheckboxes = $('.user-checkbox:checked').length;
        
        $('#selectAll').prop('checked', totalCheckboxes === checkedCheckboxes);
        updateBulkActions();
    });

    // FIXED: View User Profile in Modal
    $(document).on('click', '.view-user-btn', function(e) {
        e.preventDefault();
        e.stopPropagation();
        
        const userId = $(this).closest('tr').data('user-id');
        console.log('View user clicked, ID:', userId); // Debug log
        
        if (userId) {
            // Show loading in modal
            showUserLoadingModal();
            
            // Fetch user data via AJAX
            $.ajax({
                url: '${pageContext.request.contextPath}/admin?action=getuserapi',
                type: 'GET',
                data: { id: userId },
                dataType: 'json',
                success: function(response) {
                    console.log('User API response:', response); // Debug log
                    if (response.success && response.user) {
                        showUserModal(response.user);
                    } else {
                        showToast(response.message || 'Failed to load user data', 'danger');
                        // Close loading modal
                        $('#viewUserModal').modal('hide');
                    }
                },
                error: function(xhr, status, error) {
                    console.error('Error loading user:', error);
                    showToast('Error loading user data: ' + error, 'danger');
                    // Close loading modal
                    $('#viewUserModal').modal('hide');
                }
            });
        }
    });

    // FIXED: Delete User
    $(document).on('click', '.delete-user-btn', function(e) {
        e.preventDefault();
        e.stopPropagation();
        
        const userId = $(this).data('user-id');
        const $row = $(this).closest('tr');
        const userName = $row.find('h6.mb-0').text();
        
        if (confirm('Are you sure you want to delete user "' + userName + '"? This action cannot be undone.')) {
            // Show loading
            const $button = $(this);
            const originalHtml = $button.html();
            $button.prop('disabled', true).html('<i class="fas fa-spinner fa-spin"></i>');
            
            // AJAX call to delete user
            $.ajax({
                url: '${pageContext.request.contextPath}/admin?action=deleteuser',
                type: 'POST',
                data: { 
                    id: userId
                },
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                },
                success: function(response) {
                    console.log('Delete response:', response); // Debug log
                    if (response.success) {
                        // Remove row from table
                        usersTable.row($row).remove().draw();
                        showToast(response.message, 'success');
                    } else {
                        showToast(response.message || 'Failed to delete user', 'danger');
                        $button.prop('disabled', false).html(originalHtml);
                    }
                },
                error: function(xhr, status, error) {
                    console.error('Delete error:', error);
                    showToast('Error deleting user: ' + error, 'danger');
                    $button.prop('disabled', false).html(originalHtml);
                }
            });
        }
    });

    // Bulk delete
    $(document).on('click', '#deleteSelected', function() {
        const selectedUsers = [];
        $('.user-checkbox:checked').each(function() {
            const userId = $(this).val();
            if (userId) {
                selectedUsers.push(userId);
            }
        });
        
        if (selectedUsers.length > 0) {
            if (confirm('Are you sure you want to delete ' + selectedUsers.length + ' selected user(s)?')) {
                // AJAX call to delete multiple users
                $.ajax({
                    url: '${pageContext.request.contextPath}/admin?action=deleteusers',
                    type: 'POST',
                    data: { 
                        userIds: selectedUsers
                    },
                    headers: {
                        'X-Requested-With': 'XMLHttpRequest'
                    },
                    success: function(response) {
                        if (response.success) {
                            // Remove rows from table
                            $('.user-checkbox:checked').each(function() {
                                const $row = $(this).closest('tr');
                                usersTable.row($row).remove();
                            });
                            usersTable.draw();
                            updateBulkActions();
                            showToast(response.message, 'success');
                        } else {
                            showToast(response.message, 'danger');
                        }
                    },
                    error: function(xhr, status, error) {
                        console.error('Bulk delete error:', error);
                        showToast('Error deleting users: ' + error, 'danger');
                    }
                });
            }
        }
    });

    // Update bulk actions visibility
    function updateBulkActions() {
        const checkedCount = $('.user-checkbox:checked').length;
        const $bulkActions = $('.bulk-actions');
        
        if (checkedCount > 0) {
            if ($bulkActions.length === 0) {
                const bulkActionsHtml = 
                    '<div class="bulk-actions card-footer bg-light border-top">' +
                    '    <div class="d-flex justify-content-between align-items-center">' +
                    '        <div>' +
                    '            <span class="text-muted">' +
                    '                <span id="selectedCount">' + checkedCount + '</span> user(s) selected' +
                    '            </span>' +
                    '        </div>' +
                    '        <div class="btn-group">' +
                    '            <button type="button" class="btn btn-outline-danger btn-sm" id="deleteSelected">' +
                    '                <i class="fas fa-trash me-1"></i> Delete Selected' +
                    '            </button>' +
                    '        </div>' +
                    '    </div>' +
                    '</div>';
                $('.card').append(bulkActionsHtml);
            } else {
                $('#selectedCount').text(checkedCount);
            }
        } else {
            $('.bulk-actions').remove();
        }
    }

    // Function to show loading modal
    function showUserLoadingModal() {
        const loadingModalHtml = 
            '<div class="modal fade" id="viewUserModal" tabindex="-1" aria-hidden="true">' +
            '    <div class="modal-dialog modal-lg">' +
            '        <div class="modal-content">' +
            '            <div class="modal-header">' +
            '                <h5 class="modal-title">Loading User Details</h5>' +
            '                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>' +
            '            </div>' +
            '            <div class="modal-body text-center py-5">' +
            '                <div class="spinner-border text-primary" role="status">' +
            '                    <span class="visually-hidden">Loading...</span>' +
            '                </div>' +
            '                <p class="mt-3">Loading user information...</p>' +
            '            </div>' +
            '        </div>' +
            '    </div>' +
            '</div>';
        
        $('#viewUserModal').remove();
        $('body').append(loadingModalHtml);
        
        const modal = new bootstrap.Modal(document.getElementById('viewUserModal'));
        modal.show();
    }

    // Function to show user data in modal
    function showUserModal(user) {
        console.log('Showing user modal for:', user); // Debug log
        
        // Format join date
        const joinDate = user.created_at ? 
            new Date(user.created_at).toLocaleDateString('en-US', {
                month: 'long',
                day: 'numeric',
                year: 'numeric'
            }) : 'N/A';
        
        // Get role badge class
        let roleBadgeClass = 'bg-secondary';
        let roleDisplay = user.role;
        
        switch(user.role) {
            case 'ADMIN':
                roleBadgeClass = 'bg-danger';
                roleDisplay = 'Administrator';
                break;
            case 'EMPLOYER':
                roleBadgeClass = 'bg-info';
                roleDisplay = 'Employer';
                break;
            case 'JOBSEEKER':
                roleBadgeClass = 'bg-primary';
                roleDisplay = 'Job Seeker';
                break;
        }
        
        // Get user initials for avatar
        const userInitial = user.fullName ? user.fullName.charAt(0).toUpperCase() : 'U';
        
        const modalHtml = 
            '<div class="modal fade" id="viewUserModal" tabindex="-1" aria-hidden="true">' +
            '    <div class="modal-dialog modal-lg">' +
            '        <div class="modal-content">' +
            '            <div class="modal-header">' +
            '                <h5 class="modal-title">User Profile</h5>' +
            '                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>' +
            '            </div>' +
            '            <div class="modal-body">' +
            '                <div class="row">' +
            '                    <div class="col-md-4 text-center">' +
            '                        <div class="card border-0">' +
            '                            <div class="card-body">' +
            '                                <div class="mb-3">' +
            '                                    <div class="bg-primary rounded-circle d-inline-flex align-items-center justify-content-center" ' +
            '                                         style="width: 100px; height: 100px;">' +
            '                                        <span class="text-white" style="font-size: 2.5rem; font-weight: bold;">' + userInitial + '</span>' +
            '                                    </div>' +
            '                                </div>' +
            '                                <h4 class="mb-1">' + (user.fullName || 'N/A') + '</h4>' +
            '                                <p class="text-muted mb-2">@' + (user.username || 'N/A') + '</p>' +
            '                                <span class="badge ' + roleBadgeClass + ' mb-2">' + roleDisplay + '</span>' +
            '                                <div class="mt-3">' +
            '                                    <span class="badge bg-success">Active</span>' +
            '                                </div>' +
            '                            </div>' +
            '                        </div>' +
            '                        ' +
            '                        <div class="card mt-3">' +
            '                            <div class="card-body">' +
            '                                <h6 class="card-title">Quick Stats</h6>' +
            '                                <div class="row text-center">' +
            '                                    <div class="col-6">' +
            '                                        <div class="mb-2">' +
            '                                            <i class="fas fa-calendar-alt text-success"></i>' +
            '                                        </div>' +
            '                                        <h5>' + joinDate + '</h5>' +
            '                                        <small class="text-muted">Joined</small>' +
            '                                    </div>' +
            '                                    <div class="col-6">' +
            '                                        <div class="mb-2">' +
            '                                            <i class="fas fa-user-check text-primary"></i>' +
            '                                        </div>' +
            '                                        <h5>Active</h5>' +
            '                                        <small class="text-muted">Status</small>' +
            '                                    </div>' +
            '                                </div>' +
            '                            </div>' +
            '                        </div>' +
            '                    </div>' +
            '                    ' +
            '                    <div class="col-md-8">' +
            '                        <div class="card">' +
            '                            <div class="card-body">' +
            '                                <h5 class="card-title">User Details</h5>' +
            '                                <table class="table table-borderless">' +
            '                                    <tr>' +
            '                                        <td width="30%"><strong>User ID:</strong></td>' +
            '                                        <td>#' + user.id + '</td>' +
            '                                    </tr>' +
            '                                    <tr>' +
            '                                        <td><strong>Email:</strong></td>' +
            '                                        <td>' + (user.email || 'N/A') + '</td>' +
            '                                    </tr>' +
            '                                    <tr>' +
            '                                        <td><strong>Full Name:</strong></td>' +
            '                                        <td>' + (user.fullName || 'N/A') + '</td>' +
            '                                    </tr>' +
            '                                    <tr>' +
            '                                        <td><strong>Username:</strong></td>' +
            '                                        <td>' + (user.username || 'N/A') + '</td>' +
            '                                    </tr>' +
            '                                    <tr>' +
            '                                        <td><strong>Role:</strong></td>' +
            '                                        <td><span class="badge ' + roleBadgeClass + '">' + roleDisplay + '</span></td>' +
            '                                    </tr>' +
            '                                    <tr>' +
            '                                        <td><strong>Account Status:</strong></td>' +
            '                                        <td><span class="badge bg-success">Active</span></td>' +
            '                                    </tr>' +
            '                                    <tr>' +
            '                                        <td><strong>Member Since:</strong></td>' +
            '                                        <td>' + joinDate + '</td>' +
            '                                    </tr>' +
            '                                </table>' +
            '                            </div>' +
            '                        </div>' +
            '                        ' +
            
 
            '                    </div>' +
            '                </div>' +
            '            </div>' +
            '            <div class="modal-footer">' +
            '                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>' +
                        
            '                <button type="button" class="btn btn-danger" onclick="deleteUserFromModal(' + user.id + ')">' +
            '                    <i class="fas fa-trash me-1"></i>Delete' +
            '                </button>' +
            '            </div>' +
            '        </div>' +
            '    </div>' +
            '</div>';
        
        // Remove existing modal and add new one
        $('#viewUserModal').remove();
        $('body').append(modalHtml);
        
        // Add CSS for activity timeline
        $('<style>')
            .prop('type', 'text/css')
            .html(`
                .activity-timeline {
                    position: relative;
                    padding-left: 20px;
                }
                .activity-item {
                    position: relative;
                    margin-bottom: 20px;
                }
                .activity-indicator {
                    position: absolute;
                    left: -20px;
                    top: 0;
                    width: 12px;
                    height: 12px;
                    border-radius: 50%;
                    background-color: #3498db;
                    border: 2px solid white;
                    box-shadow: 0 0 0 3px #3498db33;
                }
                .activity-content {
                    padding-left: 10px;
                }
            `)
            .appendTo('head');
        
        const modal = new bootstrap.Modal(document.getElementById('viewUserModal'));
        modal.show();
    }

    // Helper function for role-specific information
    function getRoleSpecificInfo(role, userId) {
        let html = '';
        switch(role) {
            case 'JOBSEEKER':
                html = 
                    '<p><strong>Job Seeker Profile</strong></p>' +
                    '<p>This user is looking for job opportunities.</p>' +
                    '<button class="btn btn-sm btn-outline-primary mt-2" onclick="viewJobSeekerProfile(' + userId + ')">' +
                    '    <i class="fas fa-file-alt me-1"></i>View Profile Details' +
                    '</button>';
                break;
            case 'EMPLOYER':
                html = 
                    '<p><strong>Employer Profile</strong></p>' +
                    '<p>Company representative with hiring privileges.</p>' +
                    '<button class="btn btn-sm btn-outline-info mt-2" onclick="viewEmployerDetails(' + userId + ')">' +
                    '    <i class="fas fa-building me-1"></i>View Company Info' +
                    '</button>';
                break;
            case 'ADMIN':
                html = 
                    '<p><strong>Administrator Profile</strong></p>' +
                    '<p>System administrator with full access privileges.</p>' +
                    '<button class="btn btn-sm btn-outline-warning mt-2" onclick="viewAdminPrivileges(' + userId + ')">' +
                    '    <i class="fas fa-shield-alt me-1"></i>View Permissions' +
                    '</button>';
                break;
            default:
                html = '<p>No additional information available.</p>';
        }
        return html;
    }

    // Function to delete user from modal
    function deleteUserFromModal(userId) {
        $('#viewUserModal').modal('hide');
        
        // Find the row and delete button
        const $row = $('tr[data-user-id="' + userId + '"]');
        if ($row.length) {
            $row.find('.delete-user-btn').trigger('click');
        } else {
            // If row not found in current view, show confirmation
            if (confirm('Are you sure you want to delete this user?')) {
                deleteUserDirectly(userId);
            }
        }
    }

    // Direct delete function
    function deleteUserDirectly(userId) {
        $.ajax({
            url: '${pageContext.request.contextPath}/admin?action=deleteuser',
            type: 'POST',
            data: { 
                id: userId
            },
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            },
            success: function(response) {
                if (response.success) {
                    // Remove row from table
                    const $row = $('tr[data-user-id="' + userId + '"]');
                    if ($row.length) {
                        usersTable.row($row).remove().draw();
                    }
                    showToast(response.message, 'success');
                } else {
                    showToast(response.message, 'danger');
                }
            },
            error: function(xhr, status, error) {
                console.error('Delete error:', error);
                showToast('Error deleting user: ' + error, 'danger');
            }
        });
    }

    

    // Placeholder functions for role-specific actions
    function viewJobSeekerProfile(userId) {
        alert('Viewing job seeker profile for user #' + userId);
        // Implement actual functionality
    }

    function viewEmployerDetails(userId) {
        alert('Viewing employer details for user #' + userId);
        // Implement actual functionality
    }

    function viewAdminPrivileges(userId) {
        alert('Viewing admin privileges for user #' + userId);
        // Implement actual functionality
    }

    // Toast notification function
    function showToast(message, type = 'info') {
        let iconClass = 'info-circle';
        if (type === 'success') {
            iconClass = 'check-circle';
        } else if (type === 'danger') {
            iconClass = 'exclamation-circle';
        }
        
        const toastHtml = 
            '<div class="toast align-items-center text-bg-' + type + ' border-0 position-fixed" ' +
            'style="bottom: 20px; right: 20px; z-index: 1050;" role="alert">' +
            '    <div class="d-flex">' +
            '        <div class="toast-body">' +
            '            <i class="fas fa-' + iconClass + ' me-2"></i>' +
            '            ' + message +
            '        </div>' +
            '        <button type="button" class="btn-close btn-close-white me-2 m-auto" ' +
            '                data-bs-dismiss="toast"></button>' +
            '    </div>' +
            '</div>';
        
        $('.toast').remove();
        $('body').append(toastHtml);
        
        const toastEl = document.querySelector('.toast');
        const toast = new bootstrap.Toast(toastEl, { delay: 3000 });
        toast.show();
    }

    // Initialize tooltips
    $('[data-bs-toggle="tooltip"]').tooltip();
});
</script>
</body>
</html>