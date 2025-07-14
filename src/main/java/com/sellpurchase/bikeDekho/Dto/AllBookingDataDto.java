package com.sellpurchase.bikeDekho.Dto;

public class AllBookingDataDto {
  private Long userId;
  
  private String mobileNo;
  
  private Long bikeId;
  
  private String bikeBrand;
  
  private String bikeModel;
  
  private String bikeVerient;
  
  private String bikePrice;
  
  private String bikeOwnerMobileNo;
  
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
  
  public Long getBikeId() {
    return this.bikeId;
  }
  
  public void setBikeId(Long bikeId) {
    this.bikeId = bikeId;
  }
  
  public String getBikeBrand() {
    return this.bikeBrand;
  }
  
  public void setBikeBrand(String bikeBrand) {
    this.bikeBrand = bikeBrand;
  }
  
  public String getBikeModel() {
    return this.bikeModel;
  }
  
  public void setBikeModel(String bikeModel) {
    this.bikeModel = bikeModel;
  }
  
  public String getBikeVerient() {
    return this.bikeVerient;
  }
  
  public void setBikeVerient(String bikeVerient) {
    this.bikeVerient = bikeVerient;
  }
  
  public String getBikePrice() {
    return this.bikePrice;
  }
  
  public void setBikePrice(String bikePrice) {
    this.bikePrice = bikePrice;
  }
  
  public String getBikeOwnerMobileNo() {
    return this.bikeOwnerMobileNo;
  }
  
  public void setBikeOwnerMobileNo(String bikeOwnerMobileNo) {
    this.bikeOwnerMobileNo = bikeOwnerMobileNo;
  }
}
