package com.sellpurchase.bikeDekho.Entities;


import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class BikeSeller {
	
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private Long id;
	
	private String sellername;
	private String brand;
	private String year;
	private String models; 
    private String veriant;
    private String regState;
    private String drivenKms;
    private String location;
    private String phoneNo;
    private String vehicalNo;
    private String price;
    private String colour;
    private String milliage;
    private String email;
    private String engineNo;
	private String chassisNo;
    
    @Column(length = 1000000) 
	private byte[] bike1image;
	@javax.persistence.Transient
	private String bike1imagePreview;
	
	@Column(length = 1000000) 
	private byte[] bike2image;
	@javax.persistence.Transient
	private String bike2imagePreview;
	
	@Column(length = 1000000) 
	private byte[] bike3image;
	@javax.persistence.Transient
	private String bike3imagePreview;
	
	@Column(length = 1000000) 
	private byte[] bike4image;
	@javax.persistence.Transient
	private String bike4imagePreview;
    
	 public Long getId() {
			return id;
		}
		public void setId(Long id) {
			this.id = id;
		}
		public String getSellername() {
			return sellername;
		}
		public void setSellername(String sellername) {
			this.sellername = sellername;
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
		public String getRegState() {
			return regState;
		}
		public void setRegState(String regState) {
			this.regState = regState;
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
		public String getPhoneNo() {
			return phoneNo;
		}
		public void setPhoneNo(String phoneNo) {
			this.phoneNo = phoneNo;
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
		public String getMilliage() {
			return milliage;
		}
		public void setMilliage(String milliage) {
			this.milliage = milliage;
		}
		public String getEmail() {
			return email;
		}
		public void setEmail(String email) {
			this.email = email;
		}
		public String getEngineNo() {
			return engineNo;
		}
		public void setEngineNo(String engineNo) {
			this.engineNo = engineNo;
		}
		public String getChassisNo() {
			return chassisNo;
		}
		public void setChassisNo(String chassisNo) {
			this.chassisNo = chassisNo;
		}
		public byte[] getBike1image() {
			return bike1image;
		}
		public void setBike1image(byte[] bike1image) {
			this.bike1image = bike1image;
		}
		public String getBike1imagePreview() {
			return bike1imagePreview;
		}
		public void setBike1imagePreview(String bike1imagePreview) {
			this.bike1imagePreview = bike1imagePreview;
		}
		public byte[] getBike2image() {
			return bike2image;
		}
		public void setBike2image(byte[] bike2image) {
			this.bike2image = bike2image;
		}
		public String getBike2imagePreview() {
			return bike2imagePreview;
		}
		public void setBike2imagePreview(String bike2imagePreview) {
			this.bike2imagePreview = bike2imagePreview;
		}
		public byte[] getBike3image() {
			return bike3image;
		}
		public void setBike3image(byte[] bike3image) {
			this.bike3image = bike3image;
		}
		public String getBike3imagePreview() {
			return bike3imagePreview;
		}
		public void setBike3imagePreview(String bike3imagePreview) {
			this.bike3imagePreview = bike3imagePreview;
		}
		public byte[] getBike4image() {
			return bike4image;
		}
		public void setBike4image(byte[] bike4image) {
			this.bike4image = bike4image;
		}
		public String getBike4imagePreview() {
			return bike4imagePreview;
		}
		public void setBike4imagePreview(String bike4imagePreview) {
			this.bike4imagePreview = bike4imagePreview;
		}
}
