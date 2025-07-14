package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Config.SmsApiConfig;
import com.sellpurchase.bikeDekho.Service.UserService;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class OtpService {
  @Autowired
  private SmsApiConfig smsApiConfig;
  
  @Autowired
  UserService userService;
  
  private final RestTemplate restTemplate = new RestTemplate();
  
  private final Random random = new Random();
  
  private final Map<String, String> otpStorage = new HashMap<>();
  
  private static final Logger logger = LoggerFactory.getLogger(com.sellpurchase.bikeDekho.Service.OtpService.class);
  
  private static final String OTP_MESSAGE_TEMPLATE = "Your otp is {#var#}";
  
  public String generateOtp() {
    return String.format("%04d", new Object[] { Integer.valueOf(this.random.nextInt(10000)) });
  }
  
  public void sendOtp(String phoneNumber, String otp) {
    try {
      String message = "Your otp is {#var#}".replace("{#var#}", otp);
      String url = this.smsApiConfig.getApiUrl().replace("98012XXXXX", phoneNumber).replace("Your+otp+is+{#var#}", URLEncoder.encode(message, "UTF-8"));
      logger.info("Sending OTP using URL: {}", url);
      String response = (String)this.restTemplate.postForObject(url, null, String.class, new Object[0]);
      logger.info("Response from SMS API: {}", response);
      this.otpStorage.put(phoneNumber, otp);
    } catch (UnsupportedEncodingException e) {
      logger.error("Error encoding message: {}", e.getMessage());
    } catch (Exception e) {
      logger.error("Error sending OTP: {}", e.getMessage());
    } 
  }
  
  public boolean validateOtp(String phoneNumber, String otp) {
    String storedOtp = this.otpStorage.get(phoneNumber);
    return (otp != null && otp.equals(storedOtp));
  }
}
