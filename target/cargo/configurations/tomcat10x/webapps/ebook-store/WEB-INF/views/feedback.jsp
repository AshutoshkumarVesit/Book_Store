<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="context-path" content="${pageContext.request.contextPath}">
    <title>Feedback - Mayur Collection and Bookstore</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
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
        h1, h2, h3, h4, h5, h6 { font-family: 'Playfair Display', serif; }
        
        body { background: linear-gradient(135deg, #f5f1e8 0%, #e8dcc8 100%); min-height: 100vh; }
        
        .navbar-book {
            background: linear-gradient(135deg, var(--dark-brown) 0%, var(--primary-brown) 100%) !important;
            box-shadow: 0 4px 20px rgba(93, 46, 15, 0.3);
            padding: 1.2rem 2rem;
            min-height: 70px;
        }
        
        .navbar-book .navbar-brand { color: var(--golden) !important; font-family: 'Playfair Display', serif; font-weight: 700; font-size: 1.5rem; }
        .navbar-book .nav-link { color: rgba(255,255,255,0.9) !important; font-size: 1rem; padding: 0.8rem 1.2rem !important; }
        .navbar-book .nav-link:hover { color: var(--golden) !important; }
        
        .feedback-card {
            background: linear-gradient(180deg, #FFFFFF 0%, var(--light-cream) 100%);
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(93, 46, 15, 0.1);
            overflow: hidden;
        }
        
        .feedback-card .card-header {
            background: linear-gradient(135deg, var(--cream) 0%, #F5E6D3 100%);
            border-bottom: 2px solid #E8D5B5;
            padding: 1rem 1.5rem;
        }
        
        .feedback-card .card-header h5 {
            color: var(--dark-brown);
            font-weight: 600;
            margin: 0;
        }
        
        .nav-pills .nav-link {
            color: var(--dark-brown);
            border-radius: 25px;
            padding: 0.75rem 1.5rem;
            margin-right: 0.5rem;
        }
        
        .nav-pills .nav-link.active {
            background: linear-gradient(135deg, var(--golden) 0%, #B8860B 100%);
            color: var(--dark-brown);
        }
        
        .nav-pills .nav-link:hover:not(.active) {
            background: var(--cream);
        }
        
        .btn-primary {
            background: linear-gradient(135deg, var(--golden) 0%, #B8860B 100%);
            border: none;
            color: var(--dark-brown);
            font-weight: 600;
            padding: 0.75rem 2rem;
            border-radius: 25px;
        }
        
        .btn-primary:hover {
            background: linear-gradient(135deg, #F4D03F 0%, var(--golden) 100%);
            color: var(--dark-brown);
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--golden);
            box-shadow: 0 0 0 3px rgba(218, 165, 32, 0.15);
        }
        
        /* Star Rating */
        .star-rating {
            display: flex;
            flex-direction: row-reverse;
            justify-content: flex-end;
        }
        
        .star-rating input {
            display: none;
        }
        
        .star-rating label {
            cursor: pointer;
            font-size: 2rem;
            color: #ddd;
            transition: color 0.2s;
        }
        
        .star-rating label:hover,
        .star-rating label:hover ~ label,
        .star-rating input:checked ~ label {
            color: var(--golden);
        }
        
        .history-item {
            background: var(--light-cream);
            border-radius: 12px;
            padding: 1rem;
            margin-bottom: 1rem;
            border-left: 4px solid var(--golden);
        }
        
        .history-item.experience { border-left-color: var(--primary-brown); }
        .history-item.suggestion { border-left-color: #28A745; }
        
        .status-badge {
            font-size: 0.75rem;
            padding: 0.35rem 0.75rem;
            border-radius: 20px;
        }
        
        .status-pending { background: #FFF3CD; color: #856404; }
        .status-reviewed { background: #D1E7FF; color: #084298; }
        .status-acted { background: #D1F2EB; color: #0F5132; }
        
        .page-header {
            background: linear-gradient(135deg, var(--dark-brown) 0%, var(--primary-brown) 100%);
            color: white;
            padding: 3rem 0;
            margin-bottom: 2rem;
        }
        
        .page-header h1 { color: var(--cream); }
        
        .invalid-feedback { color: #DC3545; }
        
        /* ===== RESPONSIVE STYLES ===== */
        @media (max-width: 991.98px) {
            .navbar-book {
                padding: 0.8rem 1rem;
            }
            
            .navbar-book .navbar-brand {
                font-size: 1.3rem;
                max-width: 280px;
            }
            
            .page-header {
                padding: 2rem 0;
            }
            
            .page-header h1 {
                font-size: 1.75rem;
            }
        }
        
        @media (max-width: 767.98px) {
            .navbar-book {
                padding: 0.5rem 1rem;
            }
            
            .navbar-book .navbar-brand {
                font-size: 1rem;
                max-width: 200px;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
            }
            
            .navbar-book .navbar-brand i {
                display: none;
            }
            
            .navbar-collapse {
                background: linear-gradient(135deg, var(--dark-brown) 0%, var(--primary-brown) 100%);
                padding: 1rem;
                border-radius: 0 0 12px 12px;
                margin-top: 0.5rem;
            }
            
            .page-header {
                padding: 1.5rem 0;
                margin-bottom: 1rem;
            }
            
            .page-header h1 {
                font-size: 1.4rem;
            }
            
            .page-header .lead {
                font-size: 0.9rem;
            }
            
            .feedback-card .card-body {
                padding: 1.25rem;
            }
            
            .nav-pills .nav-link {
                padding: 0.6rem 1rem;
                font-size: 0.9rem;
                margin-bottom: 0.5rem;
            }
            
            .star-rating label {
                font-size: 1.5rem;
            }
        }
        
        @media (max-width: 575.98px) {
            .navbar-book .navbar-brand {
                font-size: 0.9rem;
                max-width: 160px;
            }
            
            .page-header h1 {
                font-size: 1.2rem;
            }
            
            .nav-pills {
                flex-direction: column;
            }
            
            .nav-pills .nav-link {
                width: 100%;
                text-align: center;
                margin-right: 0;
            }
            
            .feedback-card .card-body {
                padding: 1rem;
            }
            
            .star-rating label {
                font-size: 1.3rem;
            }
            
            .history-item {
                padding: 0.75rem;
            }
            
            .btn-primary {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark navbar-book sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
                <i class="fas fa-book-open me-2"></i>Mayur Collection
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/books">Books</a></li>
                    <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/feedback">Feedback</a></li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="fas fa-user-circle me-1"></i>${sessionScope.userName}
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile"><i class="fas fa-user me-2"></i>My Profile</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/my-orders"><i class="fas fa-box me-2"></i>My Orders</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt me-2"></i>Logout</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Page Header -->
    <div class="page-header text-center">
        <div class="container">
            <h1><i class="fas fa-comments me-3"></i>Share Your Feedback</h1>
            <p class="lead mb-0" style="color: rgba(255,255,255,0.8);">Help us improve your experience or suggest books you'd like to see</p>
        </div>
    </div>

    <div class="container pb-5">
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

        <div class="row g-4">
            <!-- Feedback Form -->
            <div class="col-lg-8">
                <div class="feedback-card card">
                    <div class="card-header">
                        <h5><i class="fas fa-pen me-2" style="color: var(--golden);"></i>Submit Feedback</h5>
                    </div>
                    <div class="card-body p-4">
                        <!-- Feedback Type Tabs -->
                        <ul class="nav nav-pills mb-4" id="feedbackTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="experience-tab" data-bs-toggle="pill" data-bs-target="#experience" type="button">
                                    <i class="fas fa-star me-2"></i>Rate Your Experience
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="suggestion-tab" data-bs-toggle="pill" data-bs-target="#suggestion" type="button">
                                    <i class="fas fa-book me-2"></i>Suggest a Book
                                </button>
                            </li>
                        </ul>
                        
                        <div class="tab-content" id="feedbackTabContent">
                            <!-- Experience Feedback -->
                            <div class="tab-pane fade show active" id="experience" role="tabpanel">
                                <form action="${pageContext.request.contextPath}/feedback/submit" method="post" class="needs-validation" novalidate>
                                    <input type="hidden" name="feedbackType" value="EXPERIENCE">
                                    
                                    <div class="mb-4">
                                        <label class="form-label fw-bold">How would you rate your experience?</label>
                                        <div class="star-rating">
                                            <input type="radio" name="rating" value="5" id="star5" required>
                                            <label for="star5"><i class="fas fa-star"></i></label>
                                            <input type="radio" name="rating" value="4" id="star4">
                                            <label for="star4"><i class="fas fa-star"></i></label>
                                            <input type="radio" name="rating" value="3" id="star3">
                                            <label for="star3"><i class="fas fa-star"></i></label>
                                            <input type="radio" name="rating" value="2" id="star2">
                                            <label for="star2"><i class="fas fa-star"></i></label>
                                            <input type="radio" name="rating" value="1" id="star1">
                                            <label for="star1"><i class="fas fa-star"></i></label>
                                        </div>
                                        <div class="invalid-feedback">Please select a rating.</div>
                                    </div>
                                    
                                    <div class="mb-4">
                                        <label for="experienceComment" class="form-label fw-bold">Tell us more about your experience</label>
                                        <textarea class="form-control" id="experienceComment" name="experienceComment" rows="5" 
                                                  placeholder="What did you like? What can we improve? Any suggestions?" required></textarea>
                                        <div class="invalid-feedback">Please share your feedback.</div>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-primary btn-lg">
                                        <i class="fas fa-paper-plane me-2"></i>Submit Feedback
                                    </button>
                                </form>
                            </div>
                            
                            <!-- Book Suggestion -->
                            <div class="tab-pane fade" id="suggestion" role="tabpanel">
                                <form action="${pageContext.request.contextPath}/feedback/submit" method="post" class="needs-validation" novalidate>
                                    <input type="hidden" name="feedbackType" value="BOOK_SUGGESTION">
                                    
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label for="suggestedBookTitle" class="form-label fw-bold">Book Title *</label>
                                            <input type="text" class="form-control" id="suggestedBookTitle" name="suggestedBookTitle" 
                                                   placeholder="Enter book title" required>
                                            <div class="invalid-feedback">Please enter the book title.</div>
                                        </div>
                                        <div class="col-md-6">
                                            <label for="suggestedBookAuthor" class="form-label fw-bold">Author *</label>
                                            <input type="text" class="form-control" id="suggestedBookAuthor" name="suggestedBookAuthor" 
                                                   placeholder="Enter author name" required>
                                            <div class="invalid-feedback">Please enter the author name.</div>
                                        </div>
                                        <div class="col-md-6">
                                            <label for="suggestedCategory" class="form-label fw-bold">Category</label>
                                            <select class="form-select" id="suggestedCategory" name="suggestedCategory">
                                                <option value="">Select Category</option>
                                                <c:forEach var="category" items="${categories}">
                                                    <option value="${category.categoryName}">${category.categoryName}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="col-md-6">
                                            <label for="suggestedPrice" class="form-label fw-bold">Expected Price (₹)</label>
                                            <input type="number" class="form-control" id="suggestedPrice" name="suggestedPrice" 
                                                   placeholder="e.g., 500" min="0" step="0.01">
                                        </div>
                                        <div class="col-12">
                                            <label for="suggestedBookDescription" class="form-label fw-bold">Why do you want this book?</label>
                                            <textarea class="form-control" id="suggestedBookDescription" name="suggestedBookDescription" rows="4" 
                                                      placeholder="Tell us why you're interested in this book..."></textarea>
                                        </div>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-primary btn-lg mt-4">
                                        <i class="fas fa-lightbulb me-2"></i>Submit Suggestion
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Feedback History -->
            <div class="col-lg-4">
                <div class="feedback-card card">
                    <div class="card-header">
                        <h5><i class="fas fa-history me-2" style="color: var(--golden);"></i>Your Feedback History</h5>
                    </div>
                    <div class="card-body p-3">
                        <c:choose>
                            <c:when test="${not empty myFeedback}">
                                <c:forEach var="fb" items="${myFeedback}">
                                    <div class="history-item ${fb.feedbackType == 'EXPERIENCE' ? 'experience' : 'suggestion'}">
                                        <div class="d-flex justify-content-between align-items-start mb-2">
                                            <span class="badge ${fb.feedbackType == 'EXPERIENCE' ? 'bg-info' : 'bg-success'}">
                                                <c:choose>
                                                    <c:when test="${fb.feedbackType == 'EXPERIENCE'}">
                                                        <i class="fas fa-star me-1"></i>Experience
                                                    </c:when>
                                                    <c:otherwise>
                                                        <i class="fas fa-book me-1"></i>Suggestion
                                                    </c:otherwise>
                                                </c:choose>
                                            </span>
                                            <span class="status-badge status-${fb.status.toLowerCase()}">${fb.status}</span>
                                        </div>
                                        
                                        <c:if test="${fb.feedbackType == 'EXPERIENCE'}">
                                            <div class="mb-2">
                                                <c:forEach begin="1" end="5" var="i">
                                                    <i class="fas fa-star ${i <= fb.rating ? 'text-warning' : 'text-muted'}"></i>
                                                </c:forEach>
                                            </div>
                                            <p class="small mb-0 text-muted">${fb.experienceComment}</p>
                                        </c:if>
                                        
                                        <c:if test="${fb.feedbackType == 'BOOK_SUGGESTION'}">
                                            <p class="mb-1 fw-bold">${fb.suggestedBookTitle}</p>
                                            <p class="small text-muted mb-0">by ${fb.suggestedBookAuthor}</p>
                                        </c:if>
                                        
                                        <c:if test="${not empty fb.adminResponse}">
                                            <div class="mt-2 p-2 bg-white rounded">
                                                <small class="text-muted"><i class="fas fa-reply me-1"></i>Admin Response:</small>
                                                <p class="small mb-0">${fb.adminResponse}</p>
                                            </div>
                                        </c:if>
                                        
                                        <small class="text-muted d-block mt-2">
                                            <i class="fas fa-clock me-1"></i>
                                            <fmt:formatDate value="${fb.createdAt}" pattern="dd MMM yyyy, hh:mm a"/>
                                        </small>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center py-4 text-muted">
                                    <i class="fas fa-inbox fa-3x mb-3 d-block"></i>
                                    <p>No feedback submitted yet</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="py-4" style="background: var(--dark-brown); color: var(--cream);">
        <div class="container text-center">
            <p class="mb-0">&copy; 2024 Mayur Collection and Bookstore. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Form validation
        (function () {
            'use strict'
            var forms = document.querySelectorAll('.needs-validation')
            Array.prototype.slice.call(forms).forEach(function (form) {
                form.addEventListener('submit', function (event) {
                    if (!form.checkValidity()) {
                        event.preventDefault()
                        event.stopPropagation()
                    }
                    form.classList.add('was-validated')
                }, false)
            })
        })()
    </script>
</body>
</html>
