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

    private final RestTemplate restTemplate = new RestTemplate();
    private final Random random = new Random();

    private final Map<String, String> otpStorage = new HashMap<>();

    private static final Logger logger = LoggerFactory.getLogger(OtpService.class);
    private static final String OTP_MESSAGE_TEMPLATE = "Your otp is {#var#}";

    public String generateOtp() {
        return String.format("%04d", random.nextInt(10000));
    }

    public void sendOtp(String phoneNumber, String otp) {
        try {
            // Construct the message
            String message = OTP_MESSAGE_TEMPLATE.replace("{#var#}", otp);

            // Construct the URL with the encoded message
            String url = smsApiConfig.getApiUrl()
                    .replace("98012XXXXX", phoneNumber)
                    .replace("Your+otp+is+{#var#}", URLEncoder.encode(message, "UTF-8"));

            // Log the URL being called
            logger.info("Sending OTP using URL: {}", url);

            // Send the request and log the response
            String response = restTemplate.postForObject(url, null, String.class);
            logger.info("Response from SMS API: {}", response);

            // Store the OTP
            otpStorage.put(phoneNumber, otp);
        } catch (UnsupportedEncodingException e) {
            logger.error("Error encoding message: {}", e.getMessage());
        } catch (Exception e) {
            logger.error("Error sending OTP: {}", e.getMessage());
        }
    }

    public boolean validateOtp(String phoneNumber, String otp) {
        String storedOtp = otpStorage.get(phoneNumber);
        return otp != null && otp.equals(storedOtp);
    }




}
