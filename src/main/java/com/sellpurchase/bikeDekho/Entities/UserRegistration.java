package com.sellpurchase.bikeDekho.Entities;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.BikeSold;
import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

@Entity
public class UserRegistration implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	private String mobileNo;
	
	private String city;

	private String otp;

	@CreationTimestamp
	private LocalDateTime createdAt;

	@UpdateTimestamp
	private LocalDateTime updatedAt;

	@OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
	@JsonManagedReference
	private List<AddBike> bikes = new ArrayList<>();

	@OneToMany(mappedBy = "userRegistration", cascade = CascadeType.ALL, orphanRemoval = true)
	@JsonIgnoreProperties({ "userRegistration" })
	private List<BikeSold> soldBikes = new ArrayList<>();


	@OneToMany(mappedBy = "userRegistration", cascade = CascadeType.ALL, orphanRemoval = true)
	@JsonManagedReference
	private List<FavoriteBike> favoriteBikes = new ArrayList<>();

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}

	public LocalDateTime getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(LocalDateTime updatedAt) {
		this.updatedAt = updatedAt;
	}

	public List<FavoriteBike> getFavoriteBikes() {
		return favoriteBikes;
	}

	public void setFavoriteBikes(List<FavoriteBike> favoriteBikes) {
		this.favoriteBikes = favoriteBikes;
	}

	public static long getSerialversionuid() {
		return serialVersionUID;
	}

	public Long getId() {
		return this.id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getMobileNo() {
		return this.mobileNo;
	}

	public void setMobileNo(String mobileNo) {
		this.mobileNo = mobileNo;
	}

	public List<AddBike> getBikes() {
		return this.bikes;
	}

	public void setBikes(List<AddBike> bikes) {
		this.bikes = bikes;
	}

	public void addBike(AddBike bike) {
		this.bikes.add(bike);
		bike.setUser(this);
	}

	public List<BikeSold> getSoldBikes() {
		return this.soldBikes;
	}

	public void setSoldBikes(List<BikeSold> soldBikes) {
		this.soldBikes = soldBikes;
	}

	public String getOtp() {
		return this.otp;
	}

	public void setOtp(String otp) {
		this.otp = otp;
	}
}
