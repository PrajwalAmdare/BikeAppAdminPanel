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
    private String fullName;
    private String email;
    private String mobileNo;
    private String address;
    private String dateOfBirth;
    private String password;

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

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMobileNo() {
        return mobileNo;
    }

    public void setMobileNo(String mobileNo) {
        this.mobileNo = mobileNo;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getDateOfBirth() {
        return dateOfBirth;
    }

    public void setDateOfBirth(String dateOfBirth) {
        this.dateOfBirth = dateOfBirth;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getOtp() {
        return otp;
    }

    public void setOtp(String otp) {
        this.otp = otp;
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
    
    
}
