package com.sellpurchase.bikeDekho.Controller;


import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Service.BikeService;
import com.sellpurchase.bikeDekho.Service.EmailService;
import com.sellpurchase.bikeDekho.Service.UserService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class LoginController {
  @Autowired
  UserService userService;
  
  @Autowired
  BikeService bikeSellerService;
  
  @Autowired
  EmailService emailService;
  
  @GetMapping({"/findAllLoginData"})
  public List<UserRegistration> getAllBuyer(UserRegistration userRegistration) {
    List<UserRegistration> data = this.userService.findAllLoginData();
    return data;
  }
}


