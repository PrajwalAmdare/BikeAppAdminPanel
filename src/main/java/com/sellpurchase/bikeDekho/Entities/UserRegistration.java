package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Transient;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonManagedReference;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

@Entity
public class UserRegistration implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
   
    private String mobileNo;
    
    private String otp;
    
    @OneToMany(mappedBy = "user")
    @JsonManagedReference
    private List<AddBike> bikes = new ArrayList<>();

    @OneToMany(mappedBy = "userRegistration")
    @JsonIgnoreProperties("userRegistration")
    private List<BikeSold> soldBikes = new ArrayList<>();
    
    
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    
    

    public String getMobileNo() {
        return mobileNo;
    }

    public void setMobileNo(String mobileNo) {
        this.mobileNo = mobileNo;
    }

   

    public List<AddBike> getBikes() {
        return bikes;
    }

    public void setBikes(List<AddBike> bikes) {
        this.bikes = bikes;
    }
    
    public void addBike(AddBike bike) {
        bikes.add(bike);
        bike.setUser(this); // Bidirectional relationship maintenance
    }

	public List<BikeSold> getSoldBikes() {
		return soldBikes;
	}

	public void setSoldBikes(List<BikeSold> soldBikes) {
		this.soldBikes = soldBikes;
	}

	public String getOtp() {
		return otp;
	}

	public void setOtp(String otp) {
		this.otp = otp;
	}
    
    
}
