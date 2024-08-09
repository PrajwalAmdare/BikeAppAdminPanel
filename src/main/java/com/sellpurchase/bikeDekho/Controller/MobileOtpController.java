package com.sellpurchase.bikeDekho.Controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Service.OtpService;

@RestController
public class MobileOtpController {

    @Autowired
    private OtpService otpService;

    @PostMapping("/generateMobileOtp")
    public ResponseEntity<Map<String, Object>> generateOtp(@RequestParam String phoneNumber) {
        String otp = otpService.generateOtp();
        otpService.sendOtp(phoneNumber, otp);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Mobile Verification Code is sent successfully!");
        response.put("status", "success");
        response.put("data", null); // No additional data to return
        
        return ResponseEntity.ok(response);
    }

    @PostMapping("/validateMobileOtp")
    public ResponseEntity<Map<String, Object>> validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
        boolean isValid = otpService.validateOtp(phoneNumber, otp);
        
        Map<String, Object> response = new HashMap<>();
        if (isValid) {
            response.put("message", "Code is valid!");
            response.put("status", "success");
            response.put("data", null); // No additional data to return
            return ResponseEntity.ok(response);
        } else {
            response.put("message", "Invalid Code!");
            response.put("status", "error");
            response.put("data", null); // No additional data to return
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(response); // Return 400 Bad Request
        }
    }


}
