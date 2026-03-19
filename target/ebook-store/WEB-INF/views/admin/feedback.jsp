<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Feedback - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/admin.css" rel="stylesheet">
    <style>
        :root {
            --primary-brown: #8B4513;
            --dark-brown: #5D2E0F;
            --golden: #DAA520;
            --light-golden: #F4D03F;
            --cream: #FFF8DC;
            --light-cream: #FFFEF7;
        }
        
        * { font-family: 'Poppins', sans-serif; }
        h1, h2, h3, h4, h5, .card-title { font-family: 'Playfair Display', serif; }
        
        .page-title {
            color: var(--dark-brown);
            font-weight: 700;
            position: relative;
            display: inline-block;
        }
        
        .page-title::after {
            content: '';
            position: absolute;
            bottom: -8px;
            left: 0;
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, var(--golden), transparent);
        }
        
        .stat-card {
            background: linear-gradient(180deg, #FFFFFF 0%, var(--light-cream) 100%);
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(93, 46, 15, 0.1);
            overflow: hidden;
            transition: all 0.4s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 50px rgba(93, 46, 15, 0.15);
        }
        
        .stat-card.total { border-top: 4px solid var(--primary-brown); }
        .stat-card.pending { border-top: 4px solid #FFC107; }
        .stat-card.reviewed { border-top: 4px solid #17A2B8; }
        .stat-card.acted { border-top: 4px solid #28A745; }
        
        .stat-card .card-body { padding: 1.5rem; }
        
        .stat-card .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
        }
        
        .stat-card.total .stat-icon { background: rgba(139, 69, 19, 0.15); color: var(--primary-brown); }
        .stat-card.pending .stat-icon { background: rgba(255, 193, 7, 0.15); color: #FFC107; }
        .stat-card.reviewed .stat-icon { background: rgba(23, 162, 184, 0.15); color: #17A2B8; }
        .stat-card.acted .stat-icon { background: rgba(40, 167, 69, 0.15); color: #28A745; }
        
        .stat-card .stat-value {
            font-family: 'Playfair Display', serif;
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--dark-brown);
        }
        
        .stat-card .stat-label {
            text-transform: uppercase;
            font-size: 0.7rem;
            letter-spacing: 1px;
            color: #8B7355;
        }
        
        .admin-card {
            background: linear-gradient(180deg, #FFFFFF 0%, var(--light-cream) 100%);
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(93, 46, 15, 0.1);
            overflow: hidden;
        }
        
        .admin-card .card-header {
            background: linear-gradient(135deg, var(--cream) 0%, #F5E6D3 100%);
            border-bottom: 2px solid #E8D5B5;
            padding: 1rem 1.5rem;
        }
        
        .admin-card .card-header h5 {
            color: var(--dark-brown);
            font-weight: 600;
            margin: 0;
        }
        
        .admin-card .card-header i { color: var(--golden); }
        
        .btn-primary {
            background: linear-gradient(135deg, var(--golden) 0%, #B8860B 100%);
            border: none;
            color: var(--dark-brown);
            font-weight: 600;
        }
        
        .btn-primary:hover {
            background: linear-gradient(135deg, #F4D03F 0%, var(--golden) 100%);
            color: var(--dark-brown);
        }
        
        .btn-outline-primary {
            border-color: var(--golden);
            color: var(--primary-brown);
        }
        
        .btn-outline-primary:hover {
            background: var(--golden);
            border-color: var(--golden);
            color: var(--dark-brown);
        }
        
        .table thead th {
            background: var(--cream);
            color: var(--dark-brown);
            font-weight: 600;
            border-bottom: 2px solid #E8D5B5;
        }
        
        .table tbody tr:hover { background: rgba(218, 165, 32, 0.08); }
        
        .table a { color: var(--primary-brown); }
        .table a:hover { color: var(--golden); }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--golden);
            box-shadow: 0 0 0 3px rgba(218, 165, 32, 0.15);
        }
        
        .breadcrumb-item a { color: var(--primary-brown); }
        .breadcrumb-item a:hover { color: var(--golden); }
        .breadcrumb-item.active { color: #8B7355; }
        
        .feedback-item {
            border-left: 4px solid var(--golden);
            background: var(--light-cream);
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
        }
        
        .feedback-item:hover {
            box-shadow: 0 5px 20px rgba(93, 46, 15, 0.1);
        }
        
        .feedback-item.experience { border-left-color: var(--primary-brown); }
        .feedback-item.suggestion { border-left-color: #28A745; }
        
        .star-display {
            color: var(--golden);
        }
        
        .star-display .fa-star.empty {
            color: #ddd;
        }
        
        .rating-card {
            background: linear-gradient(135deg, var(--golden) 0%, #B8860B 100%);
            color: var(--dark-brown);
            border-radius: 12px;
            padding: 1rem;
        }
        
        .rating-card .rating-value {
            font-size: 2.5rem;
            font-weight: 700;
            font-family: 'Playfair Display', serif;
        }
    </style>
</head>
<body>
    <div class="d-flex">
        <!-- Sidebar -->
        <nav class="sidebar">
            <div class="sidebar-header">
                <a class="sidebar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="fas fa-book-open"></i>Mayur Admin
                </a>
            </div>
            <ul class="nav flex-column p-3">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/books">
                        <i class="fas fa-book me-2"></i>Books
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/orders">
                        <i class="fas fa-shopping-bag me-2"></i>Orders
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/sell-requests">
                        <i class="fas fa-hand-holding-usd me-2"></i>Sell Requests
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active position-relative" href="${pageContext.request.contextPath}/admin/feedback">
                        <i class="fas fa-comments me-2"></i>Feedback
                        <c:if test="${pendingFeedback > 0}">
                            <span class="badge bg-warning text-dark">${pendingFeedback}</span>
                        </c:if>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/low-stock">
                        <i class="fas fa-exclamation-triangle me-2"></i>Low Stock Alerts
                    </a>
                </li>
                <li class="nav-item mt-3">
                    <hr style="border-color: rgba(218, 165, 32, 0.3);">
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home">
                        <i class="fas fa-store me-2"></i>View Store
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-danger" href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt me-2"></i>Logout
                    </a>
                </li>
            </ul>
        </nav>

        <!-- Main Content -->
        <main class="main-content flex-grow-1">
            <!-- Top Navbar -->
            <nav class="top-header d-flex justify-content-between align-items-center">
                <button class="btn btn-link text-white" id="sidebarToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <span class="text-white">
                    <i class="fas fa-user-circle me-2"></i>Welcome, ${sessionScope.userName}
                </span>
            </nav>

            <div class="container-fluid p-4">
                <!-- Breadcrumb -->
                <nav aria-label="breadcrumb" class="mb-4">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item active">Feedback</li>
                    </ol>
                </nav>

                <!-- Success/Error Messages -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="successMessage" scope="session"/>
                </c:if>
                
                <c:if test="${not empty sessionScope.errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-circle me-2"></i>${sessionScope.errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="errorMessage" scope="session"/>
                </c:if>

                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2 class="page-title mb-0">
                        <i class="fas fa-comments me-2" style="color: var(--golden);"></i>Customer Feedback
                    </h2>
                </div>

                <!-- Statistics Cards -->
                <div class="row g-3 mb-4">
                    <div class="col-6 col-md-3">
                        <div class="stat-card total card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Total Feedback</div>
                                        <div class="stat-value">${stats.totalFeedback}</div>
                                    </div>
                                    <div class="stat-icon">
                                        <i class="fas fa-comments"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card pending card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Pending</div>
                                        <div class="stat-value">${stats.pendingCount}</div>
                                    </div>
                                    <div class="stat-icon">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card reviewed card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Reviewed</div>
                                        <div class="stat-value">${stats.reviewedCount}</div>
                                    </div>
                                    <div class="stat-icon">
                                        <i class="fas fa-eye"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card acted card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Acted Upon</div>
                                        <div class="stat-value">${stats.actedCount}</div>
                                    </div>
                                    <div class="stat-icon">
                                        <i class="fas fa-check-circle"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Additional Stats Row -->
                <div class="row g-3 mb-4">
                    <div class="col-md-4">
                        <div class="rating-card text-center">
                            <div class="rating-value">
                                <fmt:formatNumber value="${stats.averageRating}" pattern="#.#"/>
                                <i class="fas fa-star ms-1" style="font-size: 1.5rem;"></i>
                            </div>
                            <div class="small">Average Rating</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="admin-card card h-100">
                            <div class="card-body text-center">
                                <div class="stat-value text-primary">${stats.experienceCount}</div>
                                <div class="stat-label">Experience Reviews</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="admin-card card h-100">
                            <div class="card-body text-center">
                                <div class="stat-value text-success">${stats.suggestionCount}</div>
                                <div class="stat-label">Book Suggestions</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Filters -->
                <div class="admin-card card mb-4">
                    <div class="card-body py-3">
                        <form action="${pageContext.request.contextPath}/admin/feedback" method="get" class="row g-3 align-items-center">
                            <div class="col-md-4">
                                <label class="form-label small text-muted mb-1">Filter by Type</label>
                                <select name="type" class="form-select" onchange="this.form.submit()">
                                    <option value="">All Types</option>
                                    <option value="EXPERIENCE" ${typeFilter == 'EXPERIENCE' ? 'selected' : ''}>Experience Feedback</option>
                                    <option value="BOOK_SUGGESTION" ${typeFilter == 'BOOK_SUGGESTION' ? 'selected' : ''}>Book Suggestions</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small text-muted mb-1">Filter by Status</label>
                                <select name="status" class="form-select" onchange="this.form.submit()">
                                    <option value="">All Status</option>
                                    <option value="PENDING" ${statusFilter == 'PENDING' ? 'selected' : ''}>Pending</option>
                                    <option value="REVIEWED" ${statusFilter == 'REVIEWED' ? 'selected' : ''}>Reviewed</option>
                                    <option value="ACTED" ${statusFilter == 'ACTED' ? 'selected' : ''}>Acted Upon</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small text-muted mb-1">&nbsp;</label>
                                <a href="${pageContext.request.contextPath}/admin/feedback" class="btn btn-outline-secondary d-block">
                                    <i class="fas fa-refresh me-1"></i>Clear Filters
                                </a>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Feedback List -->
                <div class="admin-card card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5><i class="fas fa-list me-2"></i>All Feedback</h5>
                        <span class="badge bg-secondary">${feedbackList.size()} items</span>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty feedbackList}">
                                <c:forEach var="fb" items="${feedbackList}">
                                    <div class="feedback-item ${fb.feedbackType == 'EXPERIENCE' ? 'experience' : 'suggestion'}">
                                        <div class="row">
                                            <div class="col-md-8">
                                                <div class="d-flex align-items-center mb-2">
                                                    <span class="badge ${fb.feedbackType == 'EXPERIENCE' ? 'bg-primary' : 'bg-success'} me-2">
                                                        <c:choose>
                                                            <c:when test="${fb.feedbackType == 'EXPERIENCE'}">
                                                                <i class="fas fa-star me-1"></i>Experience
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="fas fa-book me-1"></i>Book Suggestion
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                    <span class="badge ${fb.status == 'PENDING' ? 'bg-warning text-dark' : fb.status == 'REVIEWED' ? 'bg-info' : 'bg-success'}">
                                                        ${fb.status}
                                                    </span>
                                                </div>
                                                
                                                <h6 class="mb-1">
                                                    <i class="fas fa-user me-2 text-muted"></i>${fb.userName}
                                                    <small class="text-muted">(${fb.userEmail})</small>
                                                </h6>
                                                
                                                <c:if test="${fb.feedbackType == 'EXPERIENCE'}">
                                                    <div class="star-display mb-2">
                                                        <c:forEach begin="1" end="5" var="i">
                                                            <i class="fas fa-star ${i <= fb.rating ? '' : 'empty'}"></i>
                                                        </c:forEach>
                                                        <span class="ms-2 text-muted">(${fb.rating}/5)</span>
                                                    </div>
                                                    <p class="mb-0 text-muted">${fb.experienceComment}</p>
                                                </c:if>
                                                
                                                <c:if test="${fb.feedbackType == 'BOOK_SUGGESTION'}">
                                                    <p class="mb-1">
                                                        <strong>Book:</strong> ${fb.suggestedBookTitle} 
                                                        <span class="text-muted">by ${fb.suggestedBookAuthor}</span>
                                                    </p>
                                                    <c:if test="${not empty fb.suggestedCategory}">
                                                        <p class="mb-1"><strong>Category:</strong> ${fb.suggestedCategory}</p>
                                                    </c:if>
                                                    <c:if test="${fb.suggestedPrice > 0}">
                                                        <p class="mb-1"><strong>Expected Price:</strong> ₹<fmt:formatNumber value="${fb.suggestedPrice}" pattern="#,##0.00"/></p>
                                                    </c:if>
                                                    <c:if test="${not empty fb.suggestedBookDescription}">
                                                        <p class="mb-0 text-muted small">${fb.suggestedBookDescription}</p>
                                                    </c:if>
                                                </c:if>
                                                
                                                <c:if test="${not empty fb.adminResponse}">
                                                    <div class="mt-2 p-2 bg-white rounded border">
                                                        <small class="text-muted"><i class="fas fa-reply me-1"></i>Admin Response:</small>
                                                        <p class="mb-0 small">${fb.adminResponse}</p>
                                                    </div>
                                                </c:if>
                                                
                                                <small class="text-muted d-block mt-2">
                                                    <i class="fas fa-clock me-1"></i>
                                                    <fmt:formatDate value="${fb.createdAt}" pattern="dd MMM yyyy, hh:mm a"/>
                                                </small>
                                            </div>
                                            <div class="col-md-4 d-flex align-items-center justify-content-end">
                                                <button type="button" class="btn btn-outline-primary btn-sm" 
                                                        data-bs-toggle="modal" data-bs-target="#updateModal${fb.feedbackId}">
                                                    <i class="fas fa-edit me-1"></i>Update Status
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <!-- Update Modal -->
                                    <div class="modal fade" id="updateModal${fb.feedbackId}" tabindex="-1">
                                        <div class="modal-dialog">
                                            <div class="modal-content">
                                                <div class="modal-header" style="background: var(--cream);">
                                                    <h5 class="modal-title" style="color: var(--dark-brown);">
                                                        <i class="fas fa-edit me-2" style="color: var(--golden);"></i>Update Feedback Status
                                                    </h5>
                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                </div>
                                                <form action="${pageContext.request.contextPath}/admin/feedback/update" method="post">
                                                    <div class="modal-body">
                                                        <input type="hidden" name="feedbackId" value="${fb.feedbackId}">
                                                        
                                                        <div class="mb-3">
                                                            <label class="form-label fw-bold">Status</label>
                                                            <select name="status" class="form-select" required>
                                                                <option value="PENDING" ${fb.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                                                                <option value="REVIEWED" ${fb.status == 'REVIEWED' ? 'selected' : ''}>Reviewed</option>
                                                                <option value="ACTED" ${fb.status == 'ACTED' ? 'selected' : ''}>Acted Upon</option>
                                                            </select>
                                                        </div>
                                                        
                                                        <div class="mb-3">
                                                            <label class="form-label fw-bold">Admin Response (Optional)</label>
                                                            <textarea name="adminResponse" class="form-control" rows="3" 
                                                                      placeholder="Enter your response to the customer...">${fb.adminResponse}</textarea>
                                                            <div class="form-text">This response will be visible to the customer.</div>
                                                        </div>
                                                    </div>
                                                    <div class="modal-footer">
                                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                                        <button type="submit" class="btn btn-primary">
                                                            <i class="fas fa-save me-1"></i>Save Changes
                                                        </button>
                                                    </div>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center py-5">
                                    <i class="fas fa-inbox fa-4x text-muted mb-3"></i>
                                    <h5 class="text-muted">No feedback found</h5>
                                    <p class="text-muted">Customer feedback will appear here when submitted.</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Sidebar toggle
        document.getElementById('sidebarToggle').addEventListener('click', function() {
            document.querySelector('.sidebar').classList.toggle('collapsed');
            document.querySelector('.main-content').classList.toggle('expanded');
        });
    </script>
</body>
</html>
