USE ebook_management;

CREATE TABLE IF NOT EXISTS feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    feedback_type VARCHAR(50) NOT NULL,
    rating INT DEFAULT 0,
    experience_comment TEXT,
    suggested_book_title VARCHAR(255),
    suggested_book_author VARCHAR(255),
    suggested_book_description TEXT,
    suggested_price DECIMAL(10,2) DEFAULT 0.00,
    suggested_category VARCHAR(100),
    status VARCHAR(20) DEFAULT 'PENDING',
    admin_response TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

SELECT 'Feedback table created!' as message;
DESCRIBE feedback;
