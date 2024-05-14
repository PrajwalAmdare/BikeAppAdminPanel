package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;
import com.sellpurchase.bikeDekho.Entities.BikeSeller;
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
    public ResponseEntity<LoginResponse> checkLogin(@RequestBody LoginModel login, HttpServletRequest req, HttpServletResponse res) throws IOException {

        String email = login.getEmail();
        String password = login.getPassword();

        LoginModel loginResult = loginService.findByEmail(email);

        if (loginResult == null) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(new LoginResponse("fail", "Email not found", email, null));
        } else {
            if (loginResult.getPassword().equals(password)) {
                return ResponseEntity.ok().body(new LoginResponse("success", "Login Successful", email, password));
            } else {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(new LoginResponse("fail", "Incorrect password", email, null));
            }
        }
    }

    
    public static class LoginResponse {
        private String status;
        private String message;
        private String email;
        private String password;

        public LoginResponse(String status, String message, String email, String password) {
            this.setStatus(status);
            this.message = message;
            this.email = email;
            this.password = password;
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

		public String getPassword() {
			return password;
		}

		public void setPassword(String password) {
			this.password = password;
		}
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

            BikeBuyer bikeBuyerUser = bikeBuyerService.findBuyerByEmail(email);
            BikeSeller bikeSellerUser = bikeSellerService.findSellerByEmail(email);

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

