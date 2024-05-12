package com.sellpurchase.bikeDekho.Controller;
import java.util.Random;

public class OtpGenerator {

    public static void main(String[] args) {
	        String otp = generateOTP();
	        System.out.println("Your six-digit OTP is: " + otp);
	    }

	    public static String generateOTP() {
	        // Define the OTP length
	        int otpLength = 6;

	        // Define characters allowed in the OTP
	        String numbers = "0123456789";

	        // Use StringBuilder to efficiently build the OTP
	        StringBuilder otpBuilder = new StringBuilder();

	        // Create an instance of Random class
	        Random random = new Random();

	        // Generate the OTP
	        for (int i = 0; i < otpLength; i++) {
	            // Generate a random index from 0 to length of numbers string
	            int index = random.nextInt(numbers.length());

	            // Append the character at the randomly generated index to the OTP
	            otpBuilder.append(numbers.charAt(index));
	        }

	        // Convert StringBuilder to String and return
	        return otpBuilder.toString();
	    }
	}


