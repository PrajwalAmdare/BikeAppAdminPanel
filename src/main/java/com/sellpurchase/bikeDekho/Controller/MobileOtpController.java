package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Service.OtpService;

@RestController
public class MobileOtpController {
      
	  @Autowired
	    private OtpService otpService;
	
	
	  @PostMapping("/generateMobileOtp")
	    public String generateOtp(@RequestParam String phoneNumber) {
	        String otp = otpService.generateOtp();
	        otpService.sendOtp(phoneNumber, otp);
	        return "Mobile Verification Code is  sent successfully!";
	    }

	    @PostMapping("/validateMobileOtp")
	    public String validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
	        boolean isValid = otpService.validateOtp(phoneNumber, otp);
	        return isValid ? "Code is valid!" : "Invalid Code!";
	    }
}
