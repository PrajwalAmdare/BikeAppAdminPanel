package com.sellpurchase.bikeDekho.Config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SmsApiConfig {
  @Value("${sms.api.url}")
  private String apiUrl;
  
  @Value("${sms.api.key}")
  private String apiKey;
  
  public String getApiUrl() {
    return this.apiUrl;
  }
  
  public String getApiKey() {
    return this.apiKey;
  }
}
