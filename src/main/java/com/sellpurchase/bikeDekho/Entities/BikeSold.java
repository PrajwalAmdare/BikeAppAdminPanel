package com.sellpurchase.bikeDekho.Entities;


import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;

@Entity
public class BikeSold {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  
  private String soldPlatform;
  
  private String price;
  
  @ManyToOne
  @JsonIgnoreProperties({"soldBikes", "bikes"})
  private UserRegistration userRegistration;
  
  @ManyToOne
  @JsonIgnoreProperties({"soldBikes", "user", "favoriteBikes"})
  private AddBike addBike;
  
  public Long getId() {
    return this.id;
  }
  
  public void setId(Long id) {
    this.id = id;
  }
  
  public UserRegistration getUserRegistration() {
    return this.userRegistration;
  }
  
  public void setUserRegistration(UserRegistration userRegistration) {
    this.userRegistration = userRegistration;
  }
  
  public AddBike getAddBike() {
    return this.addBike;
  }
  
  public void setAddBike(AddBike addBike) {
    this.addBike = addBike;
  }
  
  public String getSoldPlatform() {
    return this.soldPlatform;
  }
  
  public void setSoldPlatform(String soldPlatform) {
    this.soldPlatform = soldPlatform;
  }
  
  public String getPrice() {
    return this.price;
  }
  
  public void setPrice(String price) {
    this.price = price;
  }
}
