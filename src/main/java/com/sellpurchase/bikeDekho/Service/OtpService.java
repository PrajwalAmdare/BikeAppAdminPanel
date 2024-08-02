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

@Service
public class OtpService {

    @Autowired
    private SmsApiConfig smsApiConfig;

    private final RestTemplate restTemplate = new RestTemplate();
    private final Random random = new Random();

    private final Map<String, String> otpStorage = new HashMap<>();

    public String generateOtp() {
        return String.format("%04d", random.nextInt(10000));
    }

    public void sendOtp(String phoneNumber, String otp) {
        try {
            // Encode the message
            String message = URLEncoder.encode("Your Mobile Verification code is" + otp, "UTF-8");

            // Construct the URL with the encoded message
            String url = smsApiConfig.getApiUrl().replace("98012XXXXX", phoneNumber) + "&message=" + message;

            // Log the URL being called
            System.out.println("Sending OTP using URL: " + url);

            // Send the request and log the response
            String response = restTemplate.postForObject(url, null, String.class);
            System.out.println("Response from SMS API: " + response);

            // Store the OTP
            otpStorage.put(phoneNumber, otp);
        } catch (UnsupportedEncodingException e) {
            System.err.println("Error encoding message: " + e.getMessage());
        } catch (Exception e) {
            System.err.println("Error sending OTP: " + e.getMessage());
        }
    }
    public boolean validateOtp(String phoneNumber, String otp) {
        String storedOtp = otpStorage.get(phoneNumber);
        return otp.equals(storedOtp);
    }
}
