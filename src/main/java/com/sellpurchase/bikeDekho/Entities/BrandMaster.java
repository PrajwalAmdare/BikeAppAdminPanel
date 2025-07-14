package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class BrandMaster {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  
  private String fuelType;
  
  private String brand;
  
  public Long getId() {
    return this.id;
  }
  
  public void setId(Long id) {
    this.id = id;
  }
  
  public String getBrand() {
    return this.brand;
  }
  
  public void setBrand(String brand) {
    this.brand = brand;
  }
  
  public String getFuelType() {
    return this.fuelType;
  }
  
  public void setFuelType(String fuelType) {
    this.fuelType = fuelType;
  }
}
