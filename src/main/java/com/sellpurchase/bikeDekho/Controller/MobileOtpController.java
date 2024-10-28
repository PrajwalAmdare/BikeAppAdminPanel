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
        Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);

        // Generate OTP
        String otp = otpService.generateOtp();
        
        if (userOptional.isPresent()) {
            // Phone number exists, update the OTP
            UserRegistration existingUser = userOptional.get();
            existingUser.setOtp(otp); // Save OTP to the user entity
            userService.save(existingUser);

            // Send OTP
            otpService.sendOtp(phoneNumber, otp);
            
            response.put("message", "OTP sent successfully to existing mobile number!");
            response.put("status", "success");
            response.put("data", null); 
        } else {
            // Phone number doesn't exist, save it first
            UserRegistration newUser = new UserRegistration();
            newUser.setMobileNo(phoneNumber);
            newUser.setOtp(otp); // Save OTP to the new user entity
            userService.save(newUser);

            // Send OTP
            otpService.sendOtp(phoneNumber, otp);

            response.put("message", "Phone number saved and OTP sent successfully!");
            response.put("status", "success");
            response.put("data", null); 
        }

        return ResponseEntity.ok(response);
    }

    
    
   
    
    @PostMapping("/validateMobileOtp")
    public ResponseEntity<Map<String, Object>> validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
        Map<String, Object> response = new HashMap<>();
        try {
            // Fetch user based on phone number
            Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);

            if (userOptional.isPresent()) {
                UserRegistration user = userOptional.get();
                String storedOtp = user.getOtp(); // Retrieve stored OTP

                // Check if the provided OTP matches the stored OTP
                if (otp != null && otp.equals(storedOtp)) {
                    // OTP is valid, so clear the OTP field
                    user.setOtp(null);
                    userService.save(user); // Save changes to the database

                    response.put("message", "Code is valid!");
                    response.put("status", "success");
                    response.put("data", Map.of("userId", user.getId()));
                    return ResponseEntity.ok(response);
                } else {
                    // OTP does not match
                    response.put("message", "Invalid Code!");
                    response.put("status", "error");
                    response.put("data", null);
                    return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(response);
                }
            } else {
                // No user found with the provided phone number
                response.put("message", "User not found!");
                response.put("status", "error");
                response.put("data", null);
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
        } catch (Exception e) {
            logger.error("Exception during OTP validation: ", e); // Log full stack trace for deeper analysis
            response.put("message", "An error occurred while processing your request.");
            response.put("status", "error");
            response.put("data", null);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }




}
