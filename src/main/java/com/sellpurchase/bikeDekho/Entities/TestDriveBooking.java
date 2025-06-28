package com.sellpurchase.bikeDekho.Entities;

import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import java.time.LocalDate;
import java.time.LocalTime;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;

@Entity
public class TestDriveBooking {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  
  @ManyToOne
  @JoinColumn(name = "user_id")
  private UserRegistration userRegistration;
  
  @ManyToOne
  @JoinColumn(name = "bike_id")
  private AddBike bike;
  
  private String mobileNo;
  
  private LocalDate bookingDate;
  
  private LocalTime bookingtime;
  
  public Long getId() {
    return this.id;
  }
  
  public void setId(Long id) {
    this.id = id;
  }
  
  public UserRegistration getUserRegistration() {
    return this.userRegistration;
  }
  
  public void setUserRegistration(UserRegistration userRegistration) {
    this.userRegistration = userRegistration;
  }
  
  public AddBike getBike() {
    return this.bike;
  }
  
  public void setBike(AddBike bike) {
    this.bike = bike;
  }
  
  public String getMobileNo() {
    return this.mobileNo;
  }
  
  public void setMobileNo(String mobileNo) {
    this.mobileNo = mobileNo;
  }
  
  public LocalDate getBookingDate() {
    return this.bookingDate;
  }
  
  public void setBookingDate(LocalDate bookingDate) {
    this.bookingDate = bookingDate;
  }
  
  public LocalTime getBookingtime() {
    return this.bookingtime;
  }
  
  public void setBookingtime(LocalTime bookingtime) {
    this.bookingtime = bookingtime;
  }
}
