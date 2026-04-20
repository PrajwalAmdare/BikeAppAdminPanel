package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Service.BikeService;
import com.sellpurchase.bikeDekho.Service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class JSPController {
  @Autowired
  UserService bikeBuyerService;
  
  @Autowired
  BikeService bikeSellerService;
  
  
  @GetMapping({"/home"})
  public String getIndex(Model model) {
    return "index";
  }
  
  @GetMapping({"/admin"})
  public String welcomePage() {
    return "loginPage";
  }
  
  @GetMapping({"/enquiry"})
  public String userenquiry() {
    return "enquiry";
  }
  
  @GetMapping({"/sellers"})
  public String userregistered() {
    return "sellers";
  }
  
  @GetMapping({"/registered"})
  public String userbuyers() {
    return "registered";
  }
  
  @GetMapping({"/sold"})
  public String usersold() {
    return "sold";
  }
  
  @GetMapping({"/buyers"})
  public String getBuyers() {
    return "buyers";
  }
  
  @GetMapping({"/brand"})
  public String getbrand() {
    return "brand";
  }
  
  @GetMapping({"/model"})
  public String getmodel() {
    return "model";
  }
  
  @GetMapping({"/addbike"})
  public String getaddbike() {
    return "addbike";
  }
  
  @GetMapping({"/loancalculator"})
  public String getloancalculator() {
    return "loancalculator";
  }
  
  @GetMapping({"/getViewOfBikeEnquiry"})
  public String getViewOfBikeEnquiry() {
    return "getViewOfBikeEnquiry";
  }
  
  @GetMapping({"/advertisement"})
  public String getAdvertisement() {
    return "advertisement";
  }
  
  @GetMapping({"/testDriveBooking"})
  public String getTestDriveBookingData() {
    return "testDriveBooking";
  }
  
  @GetMapping({"/updateOrBlockBike"})
  public String getupdateOrBlockBike() {
    return "updateOrBlockBike";
  }
  
  @GetMapping({"/privacy"})
  public String getprivacy() {
    return "privacy";
  }
  
  @GetMapping({"/bikesShownInApp"})
  public String getBikesShownInApp() {
    return "bikesShownInApp";
  }
  
  @GetMapping({"/contactNo"})
  public String getContactNo() {
    return "contactNo";
  }
  
  @GetMapping({"/applicationlogin"})
  public String applicationlogin() {
    return "applicationlogin";
  }
  
  @GetMapping({"/applicationLocation"})
  public String applicationLocation() {
	  return "applicationLocation";
  }
  
  @GetMapping({"/application"})
  public String getApplication() {
    return "application";
  }
  
  
  @GetMapping({"/applicationHome"})
  public String applicationHome() {
    return "applicationHome";
  }
  
  @GetMapping({"/applicationLoan"})
  public String applicationLoan() {
    return "applicationLoan";
  }
  
  
  @GetMapping({"/addBikeApplication"})
  public String addBikeApplication() {
    return "addBikeApplication";
  }
  
  @GetMapping({"/applicationBuyBike"})
  public String applicationBuyBike() {
    return "applicationBuyBike";
  }
  
  @GetMapping({"/applicationProfile"})
  public String applicationProfile() {
    return "applicationProfile";
  }
  
  @GetMapping({"/applicationFavorite"})
  public String applicationFavorite() {
	  return "applicationFavorite";
  }
  
  @GetMapping({"/applicationMyBike"})
  public String applicationMyBike() {
	  return "applicationMyBike";
  }
  
  @GetMapping({"/bikeDetailsApplication"})
  public String bikeDetailsApplication() {
	  return "bikeDetailsApplication";
  }
  
  @GetMapping({"/mobileOtpPage"})
  public String mobileOtpPage() {
	  return "mobileOtpPage";
  }
  
  @GetMapping({"/bikeDetails"})
  public String bikeDetails() {
	  return "bikeDetails";
  }
  
}