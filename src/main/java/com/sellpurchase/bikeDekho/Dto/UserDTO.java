package com.sellpurchase.bikeDekho.Dto;

public class UserDTO {
    private Long id;
    
    private String mobileNo;
    private String otp;

    public String getOtp() {
		return otp;
	}

	public void setOtp(String otp) {
		this.otp = otp;
	}

	

    public UserDTO(Long id, String mobileNo, String otp) {
		super();
		this.id = id;
		this.mobileNo = mobileNo;
		this.otp = otp;
	}

	// Getters and setters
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

   

   
}
