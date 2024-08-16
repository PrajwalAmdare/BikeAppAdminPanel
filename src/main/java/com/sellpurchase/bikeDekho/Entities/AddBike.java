package com.sellpurchase.bikeDekho.Entities;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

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


    @ManyToOne
    @JsonBackReference
    private UserRegistration user;

    @OneToMany(mappedBy = "addbike") // Update mappedBy to "addbike"
    @JsonIgnoreProperties("addbike")
    private List<FavoriteBike> favoriteBikes = new ArrayList<>();


    @OneToMany(mappedBy = "addBike")
    @JsonIgnoreProperties("addBike")
    private List<BikeSold> soldBikes = new ArrayList<>();




	public Long getId() {
		return id;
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

	public UserRegistration getUser() {
		return user;
	}

	public void setUser(UserRegistration user) {
		this.user = user;
	}

	public List<FavoriteBike> getFavoriteBikes() {
		return favoriteBikes;
	}

	public void setFavoriteBikes(List<FavoriteBike> favoriteBikes) {
		this.favoriteBikes = favoriteBikes;
	}

	public List<BikeSold> getSoldBikes() {
		return soldBikes;
	}

	public void setSoldBikes(List<BikeSold> soldBikes) {
		this.soldBikes = soldBikes;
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

}
