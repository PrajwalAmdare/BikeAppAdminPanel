package com.sellpurchase.bikeDekho.Dto;

import java.time.LocalDateTime;

public class UserDataDTO {
    private Long id;
    private String mobileNo;
    private String otp;
    private LocalDateTime createdAt; // New field for createdAt timestamp
    private String city;
    // Constructor to initialize UserDTO with all fields
    public UserDataDTO(Long id, String mobileNo,String city, String otp, LocalDateTime createdAt) {
        this.id = id;
        this.mobileNo = mobileNo;
        this.city = city;
        this.otp = otp;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getMobileNo() {
        return mobileNo;
    }

    public void setMobileNo(String mobileNo) {
        this.mobileNo = mobileNo;
    }

    public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public String getOtp() {
        return otp;
    }

    public void setOtp(String otp) {
        this.otp = otp;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}
