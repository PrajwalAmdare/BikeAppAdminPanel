package com.sellpurchase.bikeDekho.Dto;

public class TestDriveBookingRequestDto {
  private Long bikeId;
  
  private Long userId;
  
  private String mobileNo;
  
  public Long getBikeId() {
    return this.bikeId;
  }
  
  public void setBikeId(Long bikeId) {
    this.bikeId = bikeId;
  }
  
  public Long getUserId() {
    return this.userId;
  }
  
  public void setUserId(Long userId) {
    this.userId = userId;
  }
  
  public String getMobileNo() {
    return this.mobileNo;
  }
  
  public void setMobileNo(String mobileNo) {
    this.mobileNo = mobileNo;
  }
}
