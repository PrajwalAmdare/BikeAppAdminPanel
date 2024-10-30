package com.sellpurchase.bikeDekho.Controller;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Service.OtpService;
import com.sellpurchase.bikeDekho.Service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@RestController
public class MobileOtpController {

    @Autowired
    private OtpService otpService;

    @Autowired
    UserService userService;

    private static final Logger logger = LoggerFactory.getLogger(MobileOtpController.class);

    @PostMapping("/generateMobileOtp")
    public ResponseEntity<Map<String, Object>> generateOtp(@RequestParam String phoneNumber) {
        Map<String, Object> response = new HashMap<>();
        
        // Check if user already exists by phone number
        Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);
        
        if (!userOptional.isPresent()) {
            // If user does not exist, save the phone number
            UserRegistration newUser = new UserRegistration();
            newUser.setMobileNo(phoneNumber);
            userService.save(newUser);
            response.put("message", "User registered and OTP sent successfully!");
        } else {
            response.put("message", "OTP sent successfully to existing user!");
        }
        
        // Generate and send OTP
        String otp = otpService.generateOtp();
        otpService.sendOtp(phoneNumber, otp);
        response.put("status", "success");

        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    @PostMapping("/validateMobileOtp")
    public ResponseEntity<Map<String, Object>> validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
        Map<String, Object> response = new HashMap<>();
        boolean isValid = otpService.validateOtp(phoneNumber, otp);

        if (isValid) {
            Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);
            if (userOptional.isPresent()) {
                response.put("status", "success");
                response.put("message", "OTP is valid!");
                response.put("userId", userOptional.get().getId());
            } else {
                response.put("status", "error");
                response.put("message", "User not found!");
            }
        } else {
            response.put("status", "error");
            response.put("message", "Invalid OTP!");
        }

        return new ResponseEntity<>(response, HttpStatus.OK);
    }
}


