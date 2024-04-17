package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class BikeSold {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;
	private String buyerName;
	private String sellerName;
	private String buyersDob;
	private String buyersEmail;
	private String buyersMobileNo;
	private String buyersAddres;
	private String sellerDob;
	private String sellerEmail;
	private String sellerMobileNo;
	private String sellerAddress;
	private String model;

	private String brand;
	private String variant;
	private String vehiclePrice;
	private String dateOfBikeSold;
	private String status;
	
	@Column(length = 1000000) 
	private byte[] bikeimage;
	@javax.persistence.Transient
	private String bikeimagePreview;
	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public String getBuyerName() {
		return buyerName;
	}
	public void setBuyerName(String buyerName) {
		this.buyerName = buyerName;
	}
	public String getSellerName() {
		return sellerName;
	}
	public void setSellerName(String sellerName) {
		this.sellerName = sellerName;
	}
	public String getBuyersDob() {
		return buyersDob;
	}
	public void setBuyersDob(String buyersDob) {
		this.buyersDob = buyersDob;
	}
	public String getBuyersEmail() {
		return buyersEmail;
	}
	public void setBuyersEmail(String buyersEmail) {
		this.buyersEmail = buyersEmail;
	}
	public String getBuyersMobileNo() {
		return buyersMobileNo;
	}
	public void setBuyersMobileNo(String buyersMobileNo) {
		this.buyersMobileNo = buyersMobileNo;
	}
	public String getBuyersAddres() {
		return buyersAddres;
	}
	public void setBuyersAddres(String buyersAddres) {
		this.buyersAddres = buyersAddres;
	}
	public String getSellerDob() {
		return sellerDob;
	}
	public void setSellerDob(String sellerDob) {
		this.sellerDob = sellerDob;
	}
	public String getSellerEmail() {
		return sellerEmail;
	}
	public void setSellerEmail(String sellerEmail) {
		this.sellerEmail = sellerEmail;
	}
	public String getSellerMobileNo() {
		return sellerMobileNo;
	}
	public void setSellerMobileNo(String sellerMobileNo) {
		this.sellerMobileNo = sellerMobileNo;
	}
	public String getSellerAddress() {
		return sellerAddress;
	}
	public void setSellerAddress(String sellerAddress) {
		this.sellerAddress = sellerAddress;
	}
	
	public String getVehiclePrice() {
		return vehiclePrice;
	}
	public void setVehiclePrice(String vehiclePrice) {
		this.vehiclePrice = vehiclePrice;
	}
	public String getDateOfBikeSold() {
		return dateOfBikeSold;
	}
	public void setDateOfBikeSold(String dateOfBikeSold) {
		this.dateOfBikeSold = dateOfBikeSold;
	}
	public byte[] getBikeimage() {
		return bikeimage;
	}
	public void setBikeimage(byte[] bikeimage) {
		this.bikeimage = bikeimage;
	}
	public String getBikeimagePreview() {
		return bikeimagePreview;
	}
	public void setBikeimagePreview(String bikeimagePreview) {
		this.bikeimagePreview = bikeimagePreview;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getModel() {
		return model;
	}
	public void setModel(String model) {
		this.model = model;
	}
	public String getBrand() {
		return brand;
	}
	public void setBrand(String brand) {
		this.brand = brand;
	}
	public String getVariant() {
		return variant;
	}
	public void setVariant(String variant) {
		this.variant = variant;
	}
	

}
