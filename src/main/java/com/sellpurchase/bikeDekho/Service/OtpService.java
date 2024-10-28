package com.sellpurchase.bikeDekho.Service;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.Random;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.sellpurchase.bikeDekho.Config.SmsApiConfig;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Service
public class OtpService {

    @Autowired
    private SmsApiConfig smsApiConfig; // Line 18
    @Autowired

    UserService userService;

    private final RestTemplate restTemplate = new RestTemplate(); // Line 20
    private final Random random = new Random(); // Line 21

  

    private static final Logger logger = LoggerFactory.getLogger(OtpService.class); // Line 25
    private static final String OTP_MESSAGE_TEMPLATE = "Your otp is {#var#}"; // Line 26

    public String generateOtp() { // Line 28
        return String.format("%04d", random.nextInt(10000)); // Line 29
    }

    public void sendOtp(String phoneNumber, String otp) {
        try {
            String message = OTP_MESSAGE_TEMPLATE.replace("{#var#}", otp);

            String url = smsApiConfig.getApiUrl()
                    .replace("98012XXXXX", URLEncoder.encode(phoneNumber, "UTF-8"))
                    .replace("Your+otp+is+{#var#}", URLEncoder.encode(message, "UTF-8"));

            logger.info("Sending OTP to phoneNumber: {}, using URL: {}", phoneNumber, url);

            // Send the request and log the response
            String response = restTemplate.postForObject(url, null, String.class);
            logger.info("Response from SMS API: {}", response);

            // Optional: If you want to save OTP to the database again (if required here)
            Optional<UserRegistration> userOptional = userService.findByMobileNo(phoneNumber);
            if (userOptional.isPresent()) {
                UserRegistration user = userOptional.get();
                user.setOtp(otp);
                userService.save(user);
            }

        } catch (UnsupportedEncodingException e) {
            logger.error("Error encoding message: {}", e.getMessage());
        } catch (Exception e) {
            logger.error("Error sending OTP to {}: {}", phoneNumber, e.getMessage());
        }
    }



	/*
	 * // Validating OTP public boolean validateOtp(String phoneNumber, String otp)
	 * { try { String storedOtp = otpStorage.get(phoneNumber); logger.
	 * info("Attempting OTP validation. Phone: {}, Provided OTP: {}, Stored OTP: {}"
	 * , phoneNumber, otp, storedOtp);
	 * 
	 * if (storedOtp == null) { logger.warn("No OTP found for phone number: {}",
	 * phoneNumber); return false; // No stored OTP }
	 * 
	 * boolean isValid = otp != null && otp.equalsIgnoreCase(storedOtp);
	 * logger.info("OTP validation result for {}: {}", phoneNumber, isValid); return
	 * isValid; } catch (Exception e) {
	 * logger.error("Exception in validateOtp method: ", e); return false; } }
	 */





}
