package com.sellpurchase.bikeDekho.Dto;

import com.sellpurchase.bikeDekho.Entities.AddBike;

public class AddBikeDTO {
  private Long id;
  
  private String brand;
  
  private String year;
  
  private String models;
  
  private String veriant;
  
  private String drivenKms;
  
  private String location;
  
  private String vehicalNo;
  
  private String price;
  
  private String colour;
  
  private String insurance;
  
  private String bike1imageName;
  
  private String bike2imageName;
  
  private String bike3imageName;
  
  private String bike4imageName;
  
  private String fuel;
  
  private String noOfOwner;
  
  private String rto;
  
  private String state;
  
  private int stateId;
  
  private String district;
  
  private String statusOfBike;
  
  private String soldPlatform;
  
  private String finalAmount;
  
  private Long buyerId;
  
  private Long userId;
  
  private String isInVidharbha;
  
  private String vidharbhaFlag;
  
  private boolean likedByUser;
  
  private String serviceWarrenty;
  
  private String cityName;
  
  public AddBikeDTO(AddBike bike, boolean likedByUser) {
    this.id = bike.getId();
    this.brand = bike.getBrand();
    this.year = bike.getYear();
    this.models = bike.getModels();
    this.veriant = bike.getVeriant();
    this.drivenKms = bike.getDrivenKms();
    this.location = bike.getLocation();
    this.vehicalNo = bike.getVehicalNo();
    this.price = bike.getPrice();
    this.cityName = bike.getCityName();
    this.insurance = bike.getInsurance();
    this.bike1imageName = bike.getBike1imageName();
    this.bike2imageName = bike.getBike2imageName();
    this.bike3imageName = bike.getBike3imageName();
    this.bike4imageName = bike.getBike4imageName();
    this.fuel = bike.getFuel();
    this.noOfOwner = bike.getNoOfOwner();
    this.rto = bike.getRto();
    this.serviceWarrenty = bike.getServiceWarrenty();
    this.statusOfBike = bike.getStatusOfBike();
    this.userId = bike.getUser().getId();
    this.soldPlatform = bike.getSoldPlatform();
    this.finalAmount = bike.getFinalAmount();
    this.likedByUser = likedByUser;
    this.buyerId = bike.getBuyerId();
    this.vidharbhaFlag = bike.getVidharbhaFlag();
  }
  
  public String getCityName() {
    return this.cityName;
  }
  
  public void setCityName(String cityName) {
    this.cityName = cityName;
  }
  
  public String getServiceWarrenty() {
    return this.serviceWarrenty;
  }
  
  public void setServiceWarrenty(String serviceWarrenty) {
    this.serviceWarrenty = serviceWarrenty;
  }
  
  public Long getUserId() {
    return this.userId;
  }
  
  public void setUserId(Long userId) {
    this.userId = userId;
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
  
  public String getColour() {
    return this.colour;
  }
  
  public void setColour(String colour) {
    this.colour = colour;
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
  
  public String getState() {
    return this.state;
  }
  
  public void setState(String state) {
    this.state = state;
  }
  
  public String getDistrict() {
    return this.district;
  }
  
  public void setDistrict(String district) {
    this.district = district;
  }
  
  public boolean isLikedByUser() {
    return this.likedByUser;
  }
  
  public void setLikedByUser(boolean likedByUser) {
    this.likedByUser = likedByUser;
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
  
  public String getIsInVidharbha() {
    return this.isInVidharbha;
  }
  
  public void setIsInVidharbha(String isInVidharbha) {
    this.isInVidharbha = isInVidharbha;
  }
  
  public String getVidharbhaFlag() {
    return this.vidharbhaFlag;
  }
  
  public void setVidharbhaFlag(String vidharbhaFlag) {
    this.vidharbhaFlag = vidharbhaFlag;
  }
  
  public int getStateId() {
    return this.stateId;
  }
  
  public void setStateId(int stateId) {
    this.stateId = stateId;
  }
}
