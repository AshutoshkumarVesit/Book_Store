package com.ebook.dao;

import com.ebook.model.Feedback;
import com.ebook.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Feedback operations
 */
public class FeedbackDAO {
    
    public FeedbackDAO() {
        // No stored connection - will use fresh connections
    }
    
    /**
     * Add new feedback
     */
    public boolean addFeedback(Feedback feedback) {
        String sql = "INSERT INTO feedback (user_id, feedback_type, rating, experience_comment, " +
                     "suggested_book_title, suggested_book_author, suggested_book_description, " +
                     "suggested_price, suggested_category, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, feedback.getUserId());
            pstmt.setString(2, feedback.getFeedbackType());
            pstmt.setInt(3, feedback.getRating());
            pstmt.setString(4, feedback.getExperienceComment());
            pstmt.setString(5, feedback.getSuggestedBookTitle());
            pstmt.setString(6, feedback.getSuggestedBookAuthor());
            pstmt.setString(7, feedback.getSuggestedBookDescription());
            pstmt.setDouble(8, feedback.getSuggestedPrice());
            pstmt.setString(9, feedback.getSuggestedCategory());
            pstmt.setString(10, feedback.getStatus());
            
            int rowsAffected = pstmt.executeUpdate();
            
            if (rowsAffected > 0) {
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    feedback.setFeedbackId(rs.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Get feedback by ID
     */
    public Feedback getFeedbackById(int feedbackId) {
        String sql = "SELECT f.*, u.full_name as user_name, u.email as user_email " +
                     "FROM feedback f " +
                     "JOIN users u ON f.user_id = u.user_id " +
                     "WHERE f.feedback_id = ?";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setInt(1, feedbackId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return extractFeedbackFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * Get all feedback with user info
     */
    public List<Feedback> getAllFeedback() {
        List<Feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT f.*, u.full_name as user_name, u.email as user_email " +
                     "FROM feedback f " +
                     "JOIN users u ON f.user_id = u.user_id " +
                     "ORDER BY f.created_at DESC";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                feedbackList.add(extractFeedbackFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }
    
    /**
     * Get feedback by user ID
     */
    public List<Feedback> getFeedbackByUserId(int userId) {
        List<Feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT f.*, u.full_name as user_name, u.email as user_email " +
                     "FROM feedback f " +
                     "JOIN users u ON f.user_id = u.user_id " +
                     "WHERE f.user_id = ? " +
                     "ORDER BY f.created_at DESC";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                feedbackList.add(extractFeedbackFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }
    
    /**
     * Get feedback by type
     */
    public List<Feedback> getFeedbackByType(String feedbackType) {
        List<Feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT f.*, u.full_name as user_name, u.email as user_email " +
                     "FROM feedback f " +
                     "JOIN users u ON f.user_id = u.user_id " +
                     "WHERE f.feedback_type = ? " +
                     "ORDER BY f.created_at DESC";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setString(1, feedbackType);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                feedbackList.add(extractFeedbackFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }
    
    /**
     * Get feedback by status
     */
    public List<Feedback> getFeedbackByStatus(String status) {
        List<Feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT f.*, u.full_name as user_name, u.email as user_email " +
                     "FROM feedback f " +
                     "JOIN users u ON f.user_id = u.user_id " +
                     "WHERE f.status = ? " +
                     "ORDER BY f.created_at DESC";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                feedbackList.add(extractFeedbackFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }
    
    /**
     * Get pending feedback count
     */
    public int getPendingFeedbackCount() {
        String sql = "SELECT COUNT(*) FROM feedback WHERE status = 'PENDING'";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * Get recent pending feedback
     */
    public List<Feedback> getRecentPendingFeedback(int limit) {
        List<Feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT f.*, u.full_name as user_name, u.email as user_email " +
                     "FROM feedback f " +
                     "JOIN users u ON f.user_id = u.user_id " +
                     "WHERE f.status = 'PENDING' " +
                     "ORDER BY f.created_at DESC LIMIT ?";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setInt(1, limit);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                feedbackList.add(extractFeedbackFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }
    
    /**
     * Update feedback status and admin response
     */
    public boolean updateFeedbackStatus(int feedbackId, String status, String adminResponse) {
        String sql = "UPDATE feedback SET status = ?, admin_response = ? WHERE feedback_id = ?";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setString(2, adminResponse);
            pstmt.setInt(3, feedbackId);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Delete feedback
     */
    public boolean deleteFeedback(int feedbackId) {
        String sql = "DELETE FROM feedback WHERE feedback_id = ?";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            pstmt.setInt(1, feedbackId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Get feedback statistics
     */
    public FeedbackStats getFeedbackStats() {
        FeedbackStats stats = new FeedbackStats();
        
        String sql = "SELECT " +
                     "(SELECT COUNT(*) FROM feedback) as total, " +
                     "(SELECT COUNT(*) FROM feedback WHERE status = 'PENDING') as pending, " +
                     "(SELECT COUNT(*) FROM feedback WHERE status = 'REVIEWED') as reviewed, " +
                     "(SELECT COUNT(*) FROM feedback WHERE status = 'ACTED') as acted, " +
                     "(SELECT COUNT(*) FROM feedback WHERE feedback_type = 'EXPERIENCE') as experience_count, " +
                     "(SELECT COUNT(*) FROM feedback WHERE feedback_type = 'BOOK_SUGGESTION') as suggestion_count, " +
                     "(SELECT AVG(rating) FROM feedback WHERE feedback_type = 'EXPERIENCE' AND rating > 0) as avg_rating";
        
        try (Connection connection = DBConnection.getNewConnection();
             PreparedStatement pstmt = connection.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                stats.setTotalFeedback(rs.getInt("total"));
                stats.setPendingCount(rs.getInt("pending"));
                stats.setReviewedCount(rs.getInt("reviewed"));
                stats.setActedCount(rs.getInt("acted"));
                stats.setExperienceCount(rs.getInt("experience_count"));
                stats.setSuggestionCount(rs.getInt("suggestion_count"));
                stats.setAverageRating(rs.getDouble("avg_rating"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }
    
    /**
     * Extract Feedback from ResultSet
     */
    private Feedback extractFeedbackFromResultSet(ResultSet rs) throws SQLException {
        Feedback feedback = new Feedback();
        feedback.setFeedbackId(rs.getInt("feedback_id"));
        feedback.setUserId(rs.getInt("user_id"));
        feedback.setUserName(rs.getString("user_name"));
        feedback.setUserEmail(rs.getString("user_email"));
        feedback.setFeedbackType(rs.getString("feedback_type"));
        feedback.setRating(rs.getInt("rating"));
        feedback.setExperienceComment(rs.getString("experience_comment"));
        feedback.setSuggestedBookTitle(rs.getString("suggested_book_title"));
        feedback.setSuggestedBookAuthor(rs.getString("suggested_book_author"));
        feedback.setSuggestedBookDescription(rs.getString("suggested_book_description"));
        feedback.setSuggestedPrice(rs.getDouble("suggested_price"));
        feedback.setSuggestedCategory(rs.getString("suggested_category"));
        feedback.setStatus(rs.getString("status"));
        feedback.setAdminResponse(rs.getString("admin_response"));
        feedback.setCreatedAt(rs.getTimestamp("created_at"));
        feedback.setUpdatedAt(rs.getTimestamp("updated_at"));
        return feedback;
    }
    
    /**
     * Inner class for Feedback Statistics
     */
    public static class FeedbackStats {
        private int totalFeedback;
        private int pendingCount;
        private int reviewedCount;
        private int actedCount;
        private int experienceCount;
        private int suggestionCount;
        private double averageRating;
        
        // Getters and Setters
        public int getTotalFeedback() { return totalFeedback; }
        public void setTotalFeedback(int totalFeedback) { this.totalFeedback = totalFeedback; }
        
        public int getPendingCount() { return pendingCount; }
        public void setPendingCount(int pendingCount) { this.pendingCount = pendingCount; }
        
        public int getReviewedCount() { return reviewedCount; }
        public void setReviewedCount(int reviewedCount) { this.reviewedCount = reviewedCount; }
        
        public int getActedCount() { return actedCount; }
        public void setActedCount(int actedCount) { this.actedCount = actedCount; }
        
        public int getExperienceCount() { return experienceCount; }
        public void setExperienceCount(int experienceCount) { this.experienceCount = experienceCount; }
        
        public int getSuggestionCount() { return suggestionCount; }
        public void setSuggestionCount(int suggestionCount) { this.suggestionCount = suggestionCount; }
        
        public double getAverageRating() { return averageRating; }
        public void setAverageRating(double averageRating) { this.averageRating = averageRating; }
    }
}
