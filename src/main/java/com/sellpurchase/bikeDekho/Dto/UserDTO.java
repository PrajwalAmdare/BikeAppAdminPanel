package com.sellpurchase.bikeDekho.Dto;

public class UserDTO {
    private Long id;
    
    private String mobileNo;
    

    // Constructors, getters, and setters
    public UserDTO(Long id,  String mobileNo) {
        this.id = id;
       
        this.mobileNo = mobileNo;
        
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
