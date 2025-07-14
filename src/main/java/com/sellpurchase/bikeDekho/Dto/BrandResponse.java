package com.sellpurchase.bikeDekho.Dto;

public class BrandResponse {
  private Long id;
  
  private String fuelType;
  
  private String brand;
  
  public BrandResponse(Long id, String fuelType, String brand) {
    this.id = id;
    this.fuelType = fuelType;
    this.brand = brand;
  }
  
  public String getFuelType() {
    return this.fuelType;
  }
  
  public Long getId() {
    return this.id;
  }
  
  public void setId(Long id) {
    this.id = id;
  }
  
  public void setFuelType(String fuelType) {
    this.fuelType = fuelType;
  }
  
  public String getBrand() {
    return this.brand;
  }
  
  public void setBrand(String brand) {
    this.brand = brand;
  }
}
