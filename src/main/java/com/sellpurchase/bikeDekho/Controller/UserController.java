package com.sellpurchase.bikeDekho.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Service.UserService;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.LoginService;

@RestController
public class UserController {

	@Autowired
	UserService bikeBuyerService;
	
	@Autowired
	LoginService loginService;
	
	@Autowired
	FevBikeService fevBikeService;
	
	@PostMapping("/userRegister")
	public ResponseEntity<ApiResponse<UserRegistration>> buyerRegister(@RequestBody UserRegistration userRegistration) {
	    ApiResponse<UserRegistration> response;
	    if (userRegistration == null) {
	        response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "User registration failed: Invalid request body.", null);
	        return ResponseEntity.badRequest().body(response);
	    }

	    String email = userRegistration.getEmail();
	    String password = userRegistration.getPassword();
	    String mobileNo = userRegistration.getMobileNo();

	    // Check if the email already exists in BikeBuyer service
	    if (bikeBuyerService.findBuyerByEmail(email) != null) {
	        response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "User registration failed: Email already exists.", null);
	        return ResponseEntity.badRequest().body(response);
	    }

	    try {
	        // Save the UserRegistration first
	        UserRegistration savedUser = bikeBuyerService.userRegister(userRegistration);

	        // Create and set LoginModel
	        LoginModel login = new LoginModel();
	        login.setEmail(email);
	        login.setPassword(password);
	        login.setMobileNo(mobileNo);
	        login.setUser(savedUser);  // Set the reference to the saved UserRegistration

	        // Save the LoginModel
	        loginService.addBuyerLogin(login);

	        response = new ApiResponse<>(HttpStatus.OK, "Buyer Registered Successfully !!!", savedUser);
	        return ResponseEntity.ok(response);
	    } catch (Exception e) {
	        response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR, "Buyer registration failed.", userRegistration);
	        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
	    }
	}

	
	@GetMapping("/findAllBuyersData")
	public List<UserRegistration> getAllBuyer(UserRegistration bikeBuyer) {
		List<UserRegistration> data = bikeBuyerService.findAllBuyers();
		return data;
	}

	@PostMapping("/deleteBuyer")
	public ResponseEntity<String> deleteBuyer(@RequestBody UserRegistration bikeBuyer) {
		int i = bikeBuyerService.deleteBuyer(bikeBuyer.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}
	
}
