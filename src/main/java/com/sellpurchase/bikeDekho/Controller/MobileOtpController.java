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
        String otp = otpService.generateOtp();
        
        try {
            // Check if the phone number exists in the database
            Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);
            
            if (userOptional.isPresent()) {
                UserRegistration existingUser = userOptional.get();
                existingUser.setOtp(otp);
                userService.save(existingUser); // Save OTP to the user entity
                otpService.sendOtp(phoneNumber, otp);
                response.put("message", "OTP sent successfully to existing mobile number!");
            } else {
                UserRegistration newUser = new UserRegistration();
                newUser.setMobileNo(phoneNumber);
                newUser.setOtp(otp);
                userService.save(newUser); // Save new user with OTP
                otpService.sendOtp(phoneNumber, otp);
                response.put("message", "Phone number saved and OTP sent successfully!");
            }
            response.put("status", "success");
            response.put("data", null);
        } catch (Exception e) {
            logger.error("Error generating OTP: ", e);
            response.put("message", "An error occurred while processing your request.");
            response.put("status", "error");
            response.put("data", null);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }

        return ResponseEntity.ok(response);
    }

    @PostMapping("/validateMobileOtp")
    public ResponseEntity<Map<String, Object>> validateOtp(@RequestParam String phoneNumber, @RequestParam String otp) {
        Map<String, Object> response = new HashMap<>();
        try {
            Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);

            if (userOptional.isPresent()) {
                UserRegistration user = userOptional.get();
                String storedOtp = user.getOtp(); // Retrieve stored OTP
                
                // Log retrieved OTP for debugging
                logger.info("Validating OTP. Retrieved OTP from DB: {}, Provided OTP: {}", storedOtp, otp);

                if (storedOtp != null && otp.equals(storedOtp)) {
                    user.setOtp(null);
                    userService.save(user); // Clear OTP in the database

                    response.put("message", "Code is valid!");
                    response.put("status", "success");
                    response.put("data", Map.of("userId", user.getId()));
                    return ResponseEntity.ok(response);
                } else {
                    response.put("message", "Invalid or expired code!");
                    response.put("status", "error");
                    response.put("data", null);
                    return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(response);
                }
            } else {
                response.put("message", "User not found!");
                response.put("status", "error");
                response.put("data", null);
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
        } catch (Exception e) {
            logger.error("Exception during OTP validation: ", e);
            response.put("message", "An error occurred while processing your request.");
            response.put("status", "error");
            response.put("data", null);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

}
