package com.ebook.model;

import java.sql.Timestamp;

/**
 * Feedback Model class representing user feedback and book suggestions
 */
public class Feedback {
    
    private int feedbackId;
    private int userId;
    private String userName; // For display purposes
    private String userEmail; // For display purposes
    private String feedbackType; // EXPERIENCE or BOOK_SUGGESTION
    private int rating; // 1-5 star rating for experience feedback
    private String experienceComment;
    private String suggestedBookTitle;
    private String suggestedBookAuthor;
    private String suggestedBookDescription;
    private double suggestedPrice;
    private String suggestedCategory;
    private String status; // PENDING, REVIEWED, ACTED
    private String adminResponse;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Default constructor
    public Feedback() {
        this.feedbackType = "EXPERIENCE";
        this.status = "PENDING";
        this.rating = 0;
        this.suggestedPrice = 0.0;
    }
    
    // Constructor for experience feedback
    public Feedback(int userId, int rating, String experienceComment) {
        this();
        this.userId = userId;
        this.feedbackType = "EXPERIENCE";
        this.rating = rating;
        this.experienceComment = experienceComment;
    }
    
    // Constructor for book suggestion
    public Feedback(int userId, String suggestedBookTitle, String suggestedBookAuthor, 
                    String suggestedBookDescription, double suggestedPrice, String suggestedCategory) {
        this();
        this.userId = userId;
        this.feedbackType = "BOOK_SUGGESTION";
        this.suggestedBookTitle = suggestedBookTitle;
        this.suggestedBookAuthor = suggestedBookAuthor;
        this.suggestedBookDescription = suggestedBookDescription;
        this.suggestedPrice = suggestedPrice;
        this.suggestedCategory = suggestedCategory;
    }
    
    // Getters and Setters
    public int getFeedbackId() {
        return feedbackId;
    }
    
    public void setFeedbackId(int feedbackId) {
        this.feedbackId = feedbackId;
    }
    
    public int getUserId() {
        return userId;
    }
    
    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    public String getUserName() {
        return userName;
    }
    
    public void setUserName(String userName) {
        this.userName = userName;
    }
    
    public String getUserEmail() {
        return userEmail;
    }
    
    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }
    
    public String getFeedbackType() {
        return feedbackType;
    }
    
    public void setFeedbackType(String feedbackType) {
        this.feedbackType = feedbackType;
    }
    
    public int getRating() {
        return rating;
    }
    
    public void setRating(int rating) {
        this.rating = rating;
    }
    
    public String getExperienceComment() {
        return experienceComment;
    }
    
    public void setExperienceComment(String experienceComment) {
        this.experienceComment = experienceComment;
    }
    
    public String getSuggestedBookTitle() {
        return suggestedBookTitle;
    }
    
    public void setSuggestedBookTitle(String suggestedBookTitle) {
        this.suggestedBookTitle = suggestedBookTitle;
    }
    
    public String getSuggestedBookAuthor() {
        return suggestedBookAuthor;
    }
    
    public void setSuggestedBookAuthor(String suggestedBookAuthor) {
        this.suggestedBookAuthor = suggestedBookAuthor;
    }
    
    public String getSuggestedBookDescription() {
        return suggestedBookDescription;
    }
    
    public void setSuggestedBookDescription(String suggestedBookDescription) {
        this.suggestedBookDescription = suggestedBookDescription;
    }
    
    public double getSuggestedPrice() {
        return suggestedPrice;
    }
    
    public void setSuggestedPrice(double suggestedPrice) {
        this.suggestedPrice = suggestedPrice;
    }
    
    public String getSuggestedCategory() {
        return suggestedCategory;
    }
    
    public void setSuggestedCategory(String suggestedCategory) {
        this.suggestedCategory = suggestedCategory;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getAdminResponse() {
        return adminResponse;
    }
    
    public void setAdminResponse(String adminResponse) {
        this.adminResponse = adminResponse;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public Timestamp getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    // Helper methods
    public boolean isExperienceFeedback() {
        return "EXPERIENCE".equals(feedbackType);
    }
    
    public boolean isBookSuggestion() {
        return "BOOK_SUGGESTION".equals(feedbackType);
    }
    
    public boolean isPending() {
        return "PENDING".equals(status);
    }
    
    public boolean isReviewed() {
        return "REVIEWED".equals(status);
    }
    
    public boolean isActed() {
        return "ACTED".equals(status);
    }
    
    @Override
    public String toString() {
        return "Feedback{" +
                "feedbackId=" + feedbackId +
                ", userId=" + userId +
                ", feedbackType='" + feedbackType + '\'' +
                ", rating=" + rating +
                ", status='" + status + '\'' +
                ", createdAt=" + createdAt +
                '}';
    }
}
