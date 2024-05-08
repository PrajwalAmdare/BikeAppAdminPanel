package com.sellpurchase.bikeDekho.Controller;

import java.io.IOException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;


import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Service.LoginService;

@Controller
public class LoginController {

	@Autowired
	LoginService loginService;
	
	
	@PostMapping("/loginAction")
	public ResponseEntity<String> checkLogin(@RequestBody LoginModel loginn, HttpServletRequest req, HttpServletResponse res) throws IOException {

	    String email = loginn.getEmail();
	    String password = loginn.getPassword();
	    
	    LoginModel login = loginService.findByEmail(email);

	    if (login == null) {
	        return ResponseEntity.ok().body("Email not found");
	    } else {
	        if (login.getPassword().equals(password)) {
	            return ResponseEntity.ok().body("Login Successful...");
	        } else {
	            return ResponseEntity.ok().body("Incorrect password");
	        }
	    }
	}

}
