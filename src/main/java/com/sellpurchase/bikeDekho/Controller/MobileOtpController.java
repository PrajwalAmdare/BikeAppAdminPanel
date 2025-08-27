package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.OtpValidationResponse;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Service.OtpService;
import com.sellpurchase.bikeDekho.Service.UserService;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MobileOtpController {
  @Autowired
  private OtpService otpService;
  
  @Autowired
  UserService userService;
  
  private static final Logger logger = LoggerFactory.getLogger(com.sellpurchase.bikeDekho.Controller.MobileOtpController.class);
  
  @PostMapping("/generateMobileOtp")
  public ResponseEntity<ApiResponse<Map<String, Object>>> generateOtp(@RequestParam String phoneNumber) {
      Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);

      String otp = otpService.generateOtp();
      otpService.sendOtp(phoneNumber, otp);

      boolean isExistingUser = userOptional.isPresent();
      String message = isExistingUser
              ? "OTP sent successfully to existing user!"
              : "OTP sent successfully to new user!";

      // put extra data inside response
      Map<String, Object> responseData = new HashMap<>();
      responseData.put("isExistingUser", isExistingUser);

      ApiResponse<Map<String, Object>> response = new ApiResponse<>("success", message, responseData);
      return ResponseEntity.ok(response);
  }


  @PostMapping("/validateMobileOtp")
  public ResponseEntity<OtpValidationResponse> validateOtp(
          @RequestParam String phoneNumber,
          @RequestParam(required = false) String city,
          @RequestParam String otp) {

      boolean isValid = otpService.validateOtp(phoneNumber, otp);

      if (!isValid) {
          return ResponseEntity.badRequest()
                  .body(new OtpValidationResponse("error", "Invalid OTP!", null, null, null));
      }

      Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);

      if (userOptional.isPresent()) {
          UserRegistration user = userOptional.get();
          return ResponseEntity.ok(
                  new OtpValidationResponse("success", "OTP is valid!",
                          user.getId(),
                          user.getCity(),       // ✅ return city for existing user
                          null)                 // createdAt not needed here
          );
      } else {
          UserRegistration newUser = new UserRegistration();
          newUser.setMobileNo(phoneNumber);
          newUser.setCity(city);
          userService.save(newUser);

          return ResponseEntity.ok(
                  new OtpValidationResponse("success", "New user registered!",
                          newUser.getId(),
                          newUser.getCity(),     // ✅ return saved city
                          newUser.getCreatedAt() // ✅ only for new user
                  )
          );
      }
  }






}
