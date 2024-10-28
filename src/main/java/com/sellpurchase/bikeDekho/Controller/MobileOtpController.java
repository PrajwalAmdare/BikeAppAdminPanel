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
	/*
	 * @PostMapping("/generateMobileOtp") public ResponseEntity<Map<String, Object>>
	 * generateOtp(@RequestParam String phoneNumber) { String otp =
	 * otpService.generateOtp(); otpService.sendOtp(phoneNumber, otp);
	 * 
	 * Map<String, Object> response = new HashMap<>(); response.put("message",
	 * "Mobile Verification Code is sent successfully!"); response.put("status",
	 * "success"); response.put("data", null); // No additional data to return
	 * 
	 * return ResponseEntity.ok(response); }
	 */
    @PostMapping("/generateMobileOtp")
    public ResponseEntity<Map<String, Object>> generateOtp(@RequestParam String phoneNumber) {
        Map<String, Object> response = new HashMap<>();
        
        // Check if the phone number exists in the database
        Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber); // Adjust according to your User entity and service

        if (userOptional.isPresent()) {
            // Phone number exists, just send the OTP
            String otp = otpService.generateOtp();
            otpService.sendOtp(phoneNumber, otp);
            
            response.put("message", "OTP sent successfully to existing mobile number!");
            response.put("status", "success");
            response.put("data", null); // No additional data to return
        } else {
            // Phone number doesn't exist, save it first
        	UserRegistration newUser = new UserRegistration();
            newUser.setMobileNo(phoneNumber);
            userService.save(newUser); // Adjust to your save method

            // Now send the OTP
            String otp = otpService.generateOtp();
            otpService.sendOtp(phoneNumber, otp);

            response.put("message", "Phone number saved and OTP sent successfully!");
            response.put("status", "success");
            response.put("data", null); // No additional data to return
        }

        return ResponseEntity.ok(response);
    }
    
    
   
    
    @PostMapping("/validateMobileOtp")
    public ResponseEntity<Map<String, Object>> validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
        logger.info("Received OTP validation request for phoneNumber: {}", phoneNumber);
        
        Map<String, Object> response = new HashMap<>();
        try {
            boolean isValid = otpService.validateOtp(phoneNumber, otp);

            if (isValid) {
                Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);

                if (userOptional.isPresent()) {
                    UserRegistration user = userOptional.get();
                    response.put("message", "Code is valid!");
                    response.put("status", "success");
                    response.put("data", Map.of("userId", user.getId()));
                    logger.info("OTP validation successful for phoneNumber: {}", phoneNumber);
                    return ResponseEntity.ok(response);
                } else {
                    response.put("message", "User not found!");
                    response.put("status", "error");
                    response.put("data", null);
                    logger.warn("User not found for phoneNumber: {}", phoneNumber);
                    return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
                }
            } else {
                response.put("message", "Invalid Code!");
                response.put("status", "error");
                response.put("data", null);
                logger.warn("Invalid OTP for phoneNumber: {}", phoneNumber);
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(response);
            }
        } catch (Exception e) {
            response.put("message", "Internal server error!");
            response.put("status", "error");
            response.put("data", null);
            logger.error("Error validating OTP for phoneNumber {}: {}", phoneNumber, e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }


}
