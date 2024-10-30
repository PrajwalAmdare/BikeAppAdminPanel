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

    @PostMapping("/generateMobileOtp")
    public String generateOtp(@RequestParam String phoneNumber) {
        String otp = otpService.generateOtp();
        otpService.sendOtp(phoneNumber, otp);
        return "Mobile Verification Code is sent successfully!";
    }

    @PostMapping("/validateMobileOtp")
    public String validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
        boolean isValid = otpService.validateOtp(phoneNumber, otp);
        return isValid ? "Code is valid!" : "Invalid Code!";
    }

}
