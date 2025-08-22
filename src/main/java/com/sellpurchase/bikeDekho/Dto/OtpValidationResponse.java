package com.sellpurchase.bikeDekho.Dto;

import java.time.LocalDateTime;

public class OtpValidationResponse {
    private String status;
    private String message;
    private Long userId;
    private LocalDateTime createdAt; // use LocalDateTime if you want formatted timestamp

    public OtpValidationResponse(String status, String message, Long userId, LocalDateTime createdAt) {
        this.status = status;
        this.message = message;
        this.userId = userId;
        this.createdAt = createdAt;
    }

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}

   
}

