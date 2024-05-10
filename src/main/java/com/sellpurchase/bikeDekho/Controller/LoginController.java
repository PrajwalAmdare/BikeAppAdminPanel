package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Service.LoginService;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@RestController
public class LoginController {

	@Autowired
	LoginService loginService;
	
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

    // Define LoginModel and loginService here
    // LoginModel and loginService are assumed to be already defined elsewhere in your codebase.

    // Define LoginResponse class to represent JSON response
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

       
        // You can generate getters and setters for the fields if needed.
    }

}

