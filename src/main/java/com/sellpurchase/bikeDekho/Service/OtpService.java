package com.sellpurchase.bikeDekho.Service;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.sellpurchase.bikeDekho.Config.SmsApiConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Service
public class OtpService {

    @Autowired
    private SmsApiConfig smsApiConfig; // Line 18

    private final RestTemplate restTemplate = new RestTemplate(); // Line 20
    private final Random random = new Random(); // Line 21

    private final Map<String, String> otpStorage = new HashMap<>(); // Line 23

    private static final Logger logger = LoggerFactory.getLogger(OtpService.class); // Line 25
    private static final String OTP_MESSAGE_TEMPLATE = "Your otp is {#var#}"; // Line 26

    public String generateOtp() { // Line 28
        return String.format("%04d", random.nextInt(10000)); // Line 29
    }

    public void sendOtp(String phoneNumber, String otp) { // Line 31
        try {
            // Construct the message
            String message = OTP_MESSAGE_TEMPLATE.replace("{#var#}", otp); // Line 34

            // Construct the URL with the encoded message and the actual phone number
            String url = smsApiConfig.getApiUrl() // Line 37
                    .replace("98012XXXXX", URLEncoder.encode(phoneNumber, "UTF-8")) // Line 38
                    .replace("Your+otp+is+{#var#}", URLEncoder.encode(message, "UTF-8")); // Line 39

            // Log the URL being called for debugging
            logger.info("Sending OTP to phoneNumber: {}, using URL: {}", phoneNumber, url); // Line 42

            // Send the request and log the response
            String response = restTemplate.postForObject(url, null, String.class); // Line 45
            logger.info("Response from SMS API: {}", response); // Line 46

            // Store the OTP
            otpStorage.put(phoneNumber, otp); // Line 49
        } catch (UnsupportedEncodingException e) { // Line 51
            logger.error("Error encoding message: {}", e.getMessage()); // Line 52
        } catch (Exception e) { // Line 54
            logger.error("Error sending OTP to {}: {}", phoneNumber, e.getMessage()); // Line 55
        }
    }

    public boolean validateOtp(String phoneNumber, String otp) {
        try {
            String storedOtp = otpStorage.get(phoneNumber);
            logger.info("Attempting OTP validation. Phone: {}, Provided OTP: {}, Stored OTP: {}", phoneNumber, otp, storedOtp);

            if (storedOtp == null) {
                logger.warn("No OTP found for phone number: {}", phoneNumber);
                return false;
            }

            return otp != null && otp.equalsIgnoreCase(storedOtp); // Case-insensitive comparison
        } catch (Exception e) {
            logger.error("Exception in validateOtp method: ", e); // Log the stack trace for debugging
            return false;
        }
    }


}
