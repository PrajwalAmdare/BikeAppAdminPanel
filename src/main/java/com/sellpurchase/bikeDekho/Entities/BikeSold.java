package com.sellpurchase.bikeDekho.Entities;


import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;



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
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public UserRegistration getUserRegistration() {
		return userRegistration;
	}

	public void setUserRegistration(UserRegistration userRegistration) {
		this.userRegistration = userRegistration;
	}

	public AddBike getAddBike() {
		return addBike;
	}

	public void setAddBike(AddBike addBike) {
		this.addBike = addBike;
	}

	public String getSoldPlatform() {
		return soldPlatform;
	}

	public void setSoldPlatform(String soldPlatform) {
		this.soldPlatform = soldPlatform;
	}

	public String getPrice() {
		return price;
	}

	public void setPrice(String price) {
		this.price = price;
	}
	
	
	

}