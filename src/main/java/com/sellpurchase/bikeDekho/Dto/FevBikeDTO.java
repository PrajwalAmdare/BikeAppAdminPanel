  package com.sellpurchase.bikeDekho.Dto;

import com.sellpurchase.bikeDekho.Entities.AddBike;

public class FevBikeDTO {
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
    private String district;
    private String statusOfBike;
    private String soldPlatform;
    private String finalAmount;
    private Long buyerId;
    private String isInVidharbha;
    private String vidharbhaFlag;
    private boolean isLikedByUser;
    private String serviceWarrenty;
    private String cityName;
    // Constructor that accepts AddBike and isLikedByUser
    public FevBikeDTO(AddBike bike, boolean isLikedByUser) {
        if (bike != null) {
            this.id = bike.getId();
            this.brand = bike.getBrand();
            this.year = bike.getYear();
            this.models = bike.getModels();
            this.veriant = bike.getVeriant();
            this.drivenKms = bike.getDrivenKms();
            this.location = bike.getLocation();
            this.vehicalNo = bike.getVehicalNo();
            this.price = bike.getPrice();
            this.insurance = bike.getInsurance();
            this.bike1imageName = bike.getBike1imageName();
            this.bike2imageName = bike.getBike2imageName();
            this.bike3imageName = bike.getBike3imageName();
            this.bike4imageName = bike.getBike4imageName();
            this.fuel = bike.getFuel();
            this.noOfOwner = bike.getNoOfOwner();
            this.rto = bike.getRto();
            this.cityName = bike.getCityName();
            this.serviceWarrenty = bike.getServiceWarrenty();
            this.statusOfBike = bike.getStatusOfBike();
            this.soldPlatform = bike.getSoldPlatform();
            this.finalAmount = bike.getFinalAmount();
            this.buyerId = bike.getBuyerId();
            this.vidharbhaFlag = bike.getVidharbhaFlag();
        }
        this.isLikedByUser = isLikedByUser;
    }

    // Getters and Setters

    public Long getId() {
        return id;
    }

    public String getCityName() {
		return cityName;
	}

	public void setCityName(String cityName) {
		this.cityName = cityName;
	}

	public void setId(Long id) {
        this.id = id;
    }

    public String getBrand() {
        return brand;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public String getYear() {
        return year;
    }

    public void setYear(String year) {
        this.year = year;
    }

    public String getModels() {
        return models;
    }

    public void setModels(String models) {
        this.models = models;
    }

    public String getVeriant() {
        return veriant;
    }

    public void setVeriant(String veriant) {
        this.veriant = veriant;
    }

    public String getDrivenKms() {
        return drivenKms;
    }

    public void setDrivenKms(String drivenKms) {
        this.drivenKms = drivenKms;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getVehicalNo() {
        return vehicalNo;
    }

    public void setVehicalNo(String vehicalNo) {
        this.vehicalNo = vehicalNo;
    }

    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    public String getColour() {
        return colour;
    }

    public void setColour(String colour) {
        this.colour = colour;
    }

    public String getInsurance() {
        return insurance;
    }

    public void setInsurance(String insurance) {
        this.insurance = insurance;
    }

    public String getBike1imageName() {
        return bike1imageName;
    }

    public void setBike1imageName(String bike1imageName) {
        this.bike1imageName = bike1imageName;
    }

    public String getBike2imageName() {
        return bike2imageName;
    }

    public void setBike2imageName(String bike2imageName) {
        this.bike2imageName = bike2imageName;
    }

    public String getBike3imageName() {
        return bike3imageName;
    }

    public void setBike3imageName(String bike3imageName) {
        this.bike3imageName = bike3imageName;
    }

    public String getBike4imageName() {
        return bike4imageName;
    }

    public void setBike4imageName(String bike4imageName) {
        this.bike4imageName = bike4imageName;
    }

    public String getFuel() {
        return fuel;
    }

    public void setFuel(String fuel) {
        this.fuel = fuel;
    }

    public String getNoOfOwner() {
        return noOfOwner;
    }

    public void setNoOfOwner(String noOfOwner) {
        this.noOfOwner = noOfOwner;
    }

    public String getRto() {
        return rto;
    }

    public void setRto(String rto) {
        this.rto = rto;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getStatusOfBike() {
        return statusOfBike;
    }

    public void setStatusOfBike(String statusOfBike) {
        this.statusOfBike = statusOfBike;
    }

    public String getSoldPlatform() {
        return soldPlatform;
    }

    public void setSoldPlatform(String soldPlatform) {
        this.soldPlatform = soldPlatform;
    }

    public String getFinalAmount() {
        return finalAmount;
    }

    public void setFinalAmount(String finalAmount) {
        this.finalAmount = finalAmount;
    }

    public Long getBuyerId() {
        return buyerId;
    }

    public void setBuyerId(Long buyerId) {
        this.buyerId = buyerId;
    }

    public String getIsInVidharbha() {
        return isInVidharbha;
    }

    public void setIsInVidharbha(String isInVidharbha) {
        this.isInVidharbha = isInVidharbha;
    }

    public String getVidharbhaFlag() {
        return vidharbhaFlag;
    }

    public void setVidharbhaFlag(String vidharbhaFlag) {
        this.vidharbhaFlag = vidharbhaFlag;
    }

    public boolean isLikedByUser() {
        return isLikedByUser;
    }

    public void setLikedByUser(boolean isLikedByUser) {
        this.isLikedByUser = isLikedByUser;
    }

	public String getServiceWarrenty() {
		return serviceWarrenty;
	}

	public void setServiceWarrenty(String serviceWarrenty) {
		this.serviceWarrenty = serviceWarrenty;
	}
}
