package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Entities.Addbike;
import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Service.BikeBuyerService;
import com.sellpurchase.bikeDekho.Service.BikeSellerService;
import com.sellpurchase.bikeDekho.Service.EmailService;
import com.sellpurchase.bikeDekho.Service.LoginService;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;


@RestController
public class LoginController {

	@Autowired
	LoginService loginService;
	
	@Autowired
	BikeBuyerService bikeBuyerService;
	
	@Autowired
	BikeSellerService bikeSellerService;
	
	@Autowired
	EmailService emailService;
	
	@PostMapping("/loginAction")
	public ResponseEntity<Map<String, Object>> checkLogin(@RequestBody LoginModel login, HttpServletRequest req, HttpServletResponse res) throws IOException {

	    String email = login.getEmail();
	    String password = login.getPassword();

	    LoginModel loginResult = loginService.findByEmail(email);

	    if (loginResult == null) {
	        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(createResponse("fail", "Email not found", email, null, null, null));
	    } else {
	        if (loginResult.getPassword().equals(password)) {
	            Long buyerId = loginResult.getBuyer() != null ? loginResult.getBuyer().getId() : null;
	            Long sellerId = loginResult.getSeller() != null ? loginResult.getSeller().getId() : null;

	            return ResponseEntity.ok().body(createResponse("success", "Login Successful", email, password, buyerId, sellerId));
	        } else {
	            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(createResponse("fail", "Incorrect password", email, null, null, null));
	        }
	    }
	}

	private Map<String, Object> createResponse(String status, String message, String email, String password, Long buyerId, Long sellerId) {
	    Map<String, Object> response = new HashMap<>();
	    response.put("status", status);
	    response.put("message", message);
	    response.put("email", email);
	    if (password != null) {
	        response.put("password", password);
	    }
	    if (buyerId != null) {
	        response.put("buyerId", buyerId);
	    }
	    if (sellerId != null) {
	        response.put("sellerId", sellerId);
	    }
	    return response;
	}



    // forgot password
    
    @PostMapping("/forgotPassword")
    public ResponseEntity<ForgotPasswordResponse> forgotPassword(@RequestParam("email") String email) {
        LoginModel user = loginService.findByEmail(email);
        if (user == null) {
            return ResponseEntity.badRequest().body(new ForgotPasswordResponse("error", "User not found", null, null));
        }

        String otp = OtpGenerator.generateOTP();

        String subject = "Forgot Password OTP";
        String text = "Your OTP is: " + otp;
        
        loginService.saveOtpForLogin(user, otp);
        emailService.sendEmail(email, subject, text);
         
        ForgotPasswordResponse response = new ForgotPasswordResponse("success", "OTP sent successfully", email, otp);
        return ResponseEntity.ok(response);
    }

    
    public class ForgotPasswordResponse {
        private String status;
        private String message;
        private String email;
        private String otp;

        public ForgotPasswordResponse() {
        }

        public ForgotPasswordResponse(String status, String message, String email, String otp) {
            this.status = status;
            this.message = message;
            this.email = email;
            this.otp = otp;
        }

		public String getStatus() {
			return status;
		}

		public void setStatus(String status) {
			this.status = status;
		}

		public String getMessage() {
			return message;
		}

		public void setMessage(String message) {
			this.message = message;
		}

		public String getEmail() {
			return email;
		}

		public void setEmail(String email) {
			this.email = email;
		}

		public String getOtp() {
			return otp;
		}

		public void setOtp(String otp) {
			this.otp = otp;
		}

      }
   // reset password
    @PostMapping("/resetPassword")
    public Map<String, String> resetPasswordWithOTP(@RequestParam("email") String email,
                                                    @RequestParam("otp") String otp,
                                                    @RequestParam("newPassword") String newPassword) {
        Map<String, String> response = new HashMap<>();

        LoginModel loginModelUser = loginService.findByEmail(email);
        if (loginModelUser != null && otp.equals(loginModelUser.getOtp())) {
            // Update password in LoginModel
            loginModelUser.setPassword(newPassword);
            loginModelUser.setOtp(null);
            loginService.saveLoginModelUser(loginModelUser);

            UserRegistration bikeBuyerUser = bikeBuyerService.findBuyerByEmail(email);
            Addbike bikeSellerUser = bikeSellerService.findSellerByEmail(email);

            if (bikeBuyerUser != null) {
                bikeBuyerUser.setPassword(newPassword);
                bikeBuyerService.savePasswordOfBuyer(bikeBuyerUser);
                response.put("status", "success");
                response.put("message", "Password reset successfully for BikeBuyer");
                response.put("email", email);
                response.put("password", newPassword);
                return response;
            } else if (bikeSellerUser != null) {
                bikeSellerUser.setPassword(newPassword);
                bikeSellerService.savePasswordOfSeller(bikeSellerUser);
                response.put("status", "success");
                response.put("message", "Password reset successfully for BikeSeller");
                response.put("email", email);
                response.put("password", newPassword);
                return response;
            } else {
                response.put("status", "error");
                response.put("message", "Associated user not found");
                return response;
            }
        }

        // If OTP or email does not match
        response.put("status", "error");
        response.put("message", "Invalid OTP or email");
        return response;
    }


      
}

