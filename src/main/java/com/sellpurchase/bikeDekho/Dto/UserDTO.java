package com.sellpurchase.bikeDekho.Dto;

public class UserDTO {
    private Long id;
    private String fullName;
    private String mobileNo;
    private String address;
    private String email;

    // Constructors, getters, and setters
    public UserDTO(Long id, String fullName, String mobileNo, String address, String email) {
        this.id = id;
        this.fullName = fullName;
        this.mobileNo = mobileNo;
        this.address = address;
        this.email = email;
    }

    // Getters and setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getMobileNo() {
        return mobileNo;
    }

    public void setMobileNo(String mobileNo) {
        this.mobileNo = mobileNo;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
}
