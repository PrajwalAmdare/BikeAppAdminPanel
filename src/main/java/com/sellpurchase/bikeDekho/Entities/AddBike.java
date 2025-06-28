package com.sellpurchase.bikeDekho.Entities;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.sellpurchase.bikeDekho.Entities.BikeSold;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;

@Entity
public class AddBike implements Serializable {
  private static final long serialVersionUID = 1L;
  
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  
  private String brand;
  
  private String year;
  
  private String models;
  
  private String veriant;
  
  private String drivenKms;
  
  private String location;
  
  private String vehicalNo;
  
  private String price;
  
  private String insurance;
  
  private String bike1imageName;
  
  private String bike2imageName;
  
  private String bike3imageName;
  
  private String bike4imageName;
  
  private String fuel;
  
  private String noOfOwner;
  
  private String rto;
  
  private String statusOfBike;
  
  private String soldPlatform;
  
  private String finalAmount;
  
  private Long buyerId;
  
  private String vidharbhaFlag;
  
  private String serviceWarrenty;
  
  private String cityName;
  
  @ManyToOne
  @JsonBackReference
  private UserRegistration user;
  
  @OneToMany(mappedBy = "addbike")
  @JsonIgnoreProperties({"addbike"})
  private List<FavoriteBike> favoriteBikes = new ArrayList<>();
  
  @OneToMany(mappedBy = "addBike")
  @JsonIgnoreProperties({"addBike"})
  private List<BikeSold> soldBikes = new ArrayList<>();
  
  public String getCityName() {
    return this.cityName;
  }
  
  public void setCityName(String cityName) {
    this.cityName = cityName;
  }
  
  public static long getSerialversionuid() {
    return 1L;
  }
  
  public String getServiceWarrenty() {
    return this.serviceWarrenty;
  }
  
  public void setServiceWarrenty(String serviceWarrenty) {
    this.serviceWarrenty = serviceWarrenty;
  }
  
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
  
  public String getYear() {
    return this.year;
  }
  
  public void setYear(String year) {
    this.year = year;
  }
  
  public String getModels() {
    return this.models;
  }
  
  public void setModels(String models) {
    this.models = models;
  }
  
  public String getVeriant() {
    return this.veriant;
  }
  
  public void setVeriant(String veriant) {
    this.veriant = veriant;
  }
  
  public String getDrivenKms() {
    return this.drivenKms;
  }
  
  public void setDrivenKms(String drivenKms) {
    this.drivenKms = drivenKms;
  }
  
  public String getLocation() {
    return this.location;
  }
  
  public void setLocation(String location) {
    this.location = location;
  }
  
  public String getVehicalNo() {
    return this.vehicalNo;
  }
  
  public void setVehicalNo(String vehicalNo) {
    this.vehicalNo = vehicalNo;
  }
  
  public String getPrice() {
    return this.price;
  }
  
  public void setPrice(String price) {
    this.price = price;
  }
  
  public String getInsurance() {
    return this.insurance;
  }
  
  public void setInsurance(String insurance) {
    this.insurance = insurance;
  }
  
  public String getBike1imageName() {
    return this.bike1imageName;
  }
  
  public void setBike1imageName(String bike1imageName) {
    this.bike1imageName = bike1imageName;
  }
  
  public String getBike2imageName() {
    return this.bike2imageName;
  }
  
  public void setBike2imageName(String bike2imageName) {
    this.bike2imageName = bike2imageName;
  }
  
  public String getBike3imageName() {
    return this.bike3imageName;
  }
  
  public void setBike3imageName(String bike3imageName) {
    this.bike3imageName = bike3imageName;
  }
  
  public String getBike4imageName() {
    return this.bike4imageName;
  }
  
  public void setBike4imageName(String bike4imageName) {
    this.bike4imageName = bike4imageName;
  }
  
  public String getFuel() {
    return this.fuel;
  }
  
  public void setFuel(String fuel) {
    this.fuel = fuel;
  }
  
  public String getNoOfOwner() {
    return this.noOfOwner;
  }
  
  public void setNoOfOwner(String noOfOwner) {
    this.noOfOwner = noOfOwner;
  }
  
  public String getRto() {
    return this.rto;
  }
  
  public void setRto(String rto) {
    this.rto = rto;
  }
  
  public UserRegistration getUser() {
    return this.user;
  }
  
  public void setUser(UserRegistration user) {
    this.user = user;
  }
  
  public List<FavoriteBike> getFavoriteBikes() {
    return this.favoriteBikes;
  }
  
  public void setFavoriteBikes(List<FavoriteBike> favoriteBikes) {
    this.favoriteBikes = favoriteBikes;
  }
  
  public List<BikeSold> getSoldBikes() {
    return this.soldBikes;
  }
  
  public void setSoldBikes(List<BikeSold> soldBikes) {
    this.soldBikes = soldBikes;
  }
  
  public String getStatusOfBike() {
    return this.statusOfBike;
  }
  
  public void setStatusOfBike(String statusOfBike) {
    this.statusOfBike = statusOfBike;
  }
  
  public String getSoldPlatform() {
    return this.soldPlatform;
  }
  
  public void setSoldPlatform(String soldPlatform) {
    this.soldPlatform = soldPlatform;
  }
  
  public String getFinalAmount() {
    return this.finalAmount;
  }
  
  public void setFinalAmount(String finalAmount) {
    this.finalAmount = finalAmount;
  }
  
  public Long getBuyerId() {
    return this.buyerId;
  }
  
  public void setBuyerId(Long buyerId) {
    this.buyerId = buyerId;
  }
  
  public String getVidharbhaFlag() {
    return this.vidharbhaFlag;
  }
  
  public void setVidharbhaFlag(String vidharbhaFlag) {
    this.vidharbhaFlag = vidharbhaFlag;
  }
}
