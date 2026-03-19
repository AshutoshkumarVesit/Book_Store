package com.ebook.servlet;

import com.ebook.dao.FeedbackDAO;
import com.ebook.dao.CategoryDAO;
import com.ebook.model.Feedback;
import com.ebook.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for handling Feedback operations
 * Both for customers submitting feedback and admin viewing/managing feedback
 */
@WebServlet(name = "FeedbackServlet", urlPatterns = {
    "/feedback",
    "/feedback/submit",
    "/feedback/my-feedback",
    "/admin/feedback",
    "/admin/feedback/details",
    "/admin/feedback/update"
})
public class FeedbackServlet extends HttpServlet {
    
    private FeedbackDAO feedbackDAO;
    private CategoryDAO categoryDAO;
    
    @Override
    public void init() throws ServletException {
        feedbackDAO = new FeedbackDAO();
        categoryDAO = new CategoryDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getServletPath();
        
        // Check for admin routes
        if (action.startsWith("/admin/")) {
            if (!isAdmin(request)) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            switch (action) {
                case "/admin/feedback":
                    showAdminFeedback(request, response);
                    break;
                case "/admin/feedback/details":
                    showFeedbackDetails(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/feedback");
            }
        } else {
            // Customer routes - require login
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("userId") == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            switch (action) {
                case "/feedback":
                    showFeedbackForm(request, response);
                    break;
                case "/feedback/my-feedback":
                    showMyFeedback(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/feedback");
            }
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getServletPath();
        
        // Check for admin routes
        if (action.startsWith("/admin/")) {
            if (!isAdmin(request)) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            if ("/admin/feedback/update".equals(action)) {
                updateFeedbackStatus(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/feedback");
            }
        } else {
            // Customer routes - require login
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("userId") == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            if ("/feedback/submit".equals(action)) {
                submitFeedback(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/feedback");
            }
        }
    }
    
    /**
     * Check if user is admin
     */
    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        
        String role = (String) session.getAttribute("userRole");
        return "ADMIN".equalsIgnoreCase(role);
    }
    
    /**
     * Show feedback submission form for customers
     */
    private void showFeedbackForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get categories for book suggestion dropdown
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        
        // Get user's previous feedback
        int userId = (int) request.getSession().getAttribute("userId");
        List<Feedback> myFeedback = feedbackDAO.getFeedbackByUserId(userId);
        request.setAttribute("myFeedback", myFeedback);
        
        request.getRequestDispatcher("/WEB-INF/views/feedback.jsp").forward(request, response);
    }
    
    /**
     * Show user's submitted feedback history
     */
    private void showMyFeedback(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int userId = (int) request.getSession().getAttribute("userId");
        List<Feedback> feedbackList = feedbackDAO.getFeedbackByUserId(userId);
        request.setAttribute("feedbackList", feedbackList);
        
        request.getRequestDispatcher("/WEB-INF/views/feedback.jsp").forward(request, response);
    }
    
    /**
     * Submit new feedback
     */
    private void submitFeedback(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int userId = (int) request.getSession().getAttribute("userId");
        String feedbackType = request.getParameter("feedbackType");
        
        Feedback feedback = new Feedback();
        feedback.setUserId(userId);
        feedback.setFeedbackType(feedbackType);
        feedback.setStatus("PENDING");
        
        if ("EXPERIENCE".equals(feedbackType)) {
            // Experience feedback
            String ratingStr = request.getParameter("rating");
            int rating = ratingStr != null && !ratingStr.isEmpty() ? Integer.parseInt(ratingStr) : 0;
            String comment = request.getParameter("experienceComment");
            
            feedback.setRating(rating);
            feedback.setExperienceComment(comment);
            
        } else if ("BOOK_SUGGESTION".equals(feedbackType)) {
            // Book suggestion
            feedback.setSuggestedBookTitle(request.getParameter("suggestedBookTitle"));
            feedback.setSuggestedBookAuthor(request.getParameter("suggestedBookAuthor"));
            feedback.setSuggestedBookDescription(request.getParameter("suggestedBookDescription"));
            
            String priceStr = request.getParameter("suggestedPrice");
            double price = priceStr != null && !priceStr.isEmpty() ? Double.parseDouble(priceStr) : 0.0;
            feedback.setSuggestedPrice(price);
            
            feedback.setSuggestedCategory(request.getParameter("suggestedCategory"));
        }
        
        if (feedbackDAO.addFeedback(feedback)) {
            request.setAttribute("successMessage", "Thank you! Your feedback has been submitted successfully.");
        } else {
            request.setAttribute("errorMessage", "Failed to submit feedback. Please try again.");
        }
        
        // Reload the form
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        
        List<Feedback> myFeedback = feedbackDAO.getFeedbackByUserId(userId);
        request.setAttribute("myFeedback", myFeedback);
        
        request.getRequestDispatcher("/WEB-INF/views/feedback.jsp").forward(request, response);
    }
    
    /**
     * Show all feedback for admin
     */
    private void showAdminFeedback(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get filter parameters
        String typeFilter = request.getParameter("type");
        String statusFilter = request.getParameter("status");
        
        List<Feedback> feedbackList;
        
        if (typeFilter != null && !typeFilter.isEmpty()) {
            feedbackList = feedbackDAO.getFeedbackByType(typeFilter);
        } else if (statusFilter != null && !statusFilter.isEmpty()) {
            feedbackList = feedbackDAO.getFeedbackByStatus(statusFilter);
        } else {
            feedbackList = feedbackDAO.getAllFeedback();
        }
        
        request.setAttribute("feedbackList", feedbackList);
        request.setAttribute("typeFilter", typeFilter);
        request.setAttribute("statusFilter", statusFilter);
        
        // Get statistics
        FeedbackDAO.FeedbackStats stats = feedbackDAO.getFeedbackStats();
        request.setAttribute("stats", stats);
        
        // Get pending count for sidebar
        int pendingFeedback = feedbackDAO.getPendingFeedbackCount();
        request.setAttribute("pendingFeedback", pendingFeedback);
        
        request.getRequestDispatcher("/WEB-INF/views/admin/feedback.jsp").forward(request, response);
    }
    
    /**
     * Show feedback details for admin
     */
    private void showFeedbackDetails(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/feedback");
            return;
        }
        
        int feedbackId = Integer.parseInt(idStr);
        Feedback feedback = feedbackDAO.getFeedbackById(feedbackId);
        
        if (feedback == null) {
            response.sendRedirect(request.getContextPath() + "/admin/feedback");
            return;
        }
        
        request.setAttribute("feedback", feedback);
        
        // Get pending count for sidebar
        int pendingFeedback = feedbackDAO.getPendingFeedbackCount();
        request.setAttribute("pendingFeedback", pendingFeedback);
        
        request.getRequestDispatcher("/WEB-INF/views/admin/feedback-details.jsp").forward(request, response);
    }
    
    /**
     * Update feedback status (admin action)
     */
    private void updateFeedbackStatus(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("feedbackId");
        String status = request.getParameter("status");
        String adminResponse = request.getParameter("adminResponse");
        
        if (idStr == null || idStr.isEmpty() || status == null || status.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/feedback");
            return;
        }
        
        int feedbackId = Integer.parseInt(idStr);
        
        if (feedbackDAO.updateFeedbackStatus(feedbackId, status, adminResponse)) {
            request.getSession().setAttribute("successMessage", "Feedback status updated successfully!");
        } else {
            request.getSession().setAttribute("errorMessage", "Failed to update feedback status.");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/feedback");
    }
}
