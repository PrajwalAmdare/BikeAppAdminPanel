package com.sellpurchase.bikeDekho.Controller;
import java.util.Random;

public class OtpGenerator {
  public static void main(String[] args) {
    String otp = generateOTP();
    System.out.println("Your six-digit OTP is: " + otp);
  }
  
  public static String generateOTP() {
    int otpLength = 6;
    String numbers = "0123456789";
    StringBuilder otpBuilder = new StringBuilder();
    Random random = new Random();
    for (int i = 0; i < otpLength; i++) {
      int index = random.nextInt(numbers.length());
      otpBuilder.append(numbers.charAt(index));
    } 
    return otpBuilder.toString();
  }
}

