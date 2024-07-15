package com.sellpurchase.bikeDekho.Service;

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
        String url = smsApiConfig.getApiUrl().replace("98012XXXXX", phoneNumber).replace("Dear+People%2C+have+a+great+day", "Your+OTP+is+" + otp);

        // Log the URL being called
        System.out.println("Sending OTP using URL: " + url);

        try {
            String response = restTemplate.postForObject(url, null, String.class);
            // Log the response from the SMS API
            System.out.println("Response from SMS API: " + response);
        } catch (Exception e) {
            System.err.println("Error sending OTP: " + e.getMessage());
        } 

        otpStorage.put(phoneNumber, otp);
    }

    public boolean validateOtp(String phoneNumber, String otp) {
        String storedOtp = otpStorage.get(phoneNumber);
        return otp.equals(storedOtp);
    }
}
