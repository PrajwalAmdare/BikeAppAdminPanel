package com.sellpurchase.bikeDekho.Controller;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.UserDTO;
import com.sellpurchase.bikeDekho.Entities.TollFreeNoList;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Service.UserService;


import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.TollFreeNoService;

@RestController
public class UserController {

	@Autowired
	UserService bikeBuyerService;
	
	@Autowired
	TollFreeNoService tollFreeNoService;
	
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
		/*
		 * String password = userRegistration.getPassword(); String mobileNo =
		 * userRegistration.getMobileNo();
		 */

	    // Check if the email already exists in BikeBuyer service
	    if (bikeBuyerService.findBuyerByEmail(email) != null) {
	        response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "User registration failed: Email already exists.", null);
	        return ResponseEntity.badRequest().body(response);
	    }

	    try {
	        // Save the UserRegistration first
	        UserRegistration savedUser = bikeBuyerService.userRegister(userRegistration);

			/*
			 * // Create and set LoginModel LoginModel login = new LoginModel();
			 * login.setEmail(email); login.setPassword(password);
			 * login.setMobileNo(mobileNo); login.setUser(savedUser); // Set the reference
			 * to the saved UserRegistration
			 * 
			 * // Save the LoginModel loginService.addBuyerLogin(login);
			 */

	        response = new ApiResponse<>(HttpStatus.OK, "User Registered Successfully !!!", savedUser);
	        return ResponseEntity.ok(response);
	    } catch (Exception e) {
	        response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR, "User registration failed.", userRegistration);
	        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
	    }
	}

	
	@GetMapping("/findAllUserData")
	public ResponseEntity<Map<String, Object>> getAllBuyer(@RequestParam Long userId) {
	    List<UserRegistration> data = bikeBuyerService.getAllUsersExceptByid(userId);

	    // Convert UserRegistration list to UserDTO list
	    List<UserDTO> userDTOs = data.stream()
	        .map(user -> new UserDTO(
	            user.getId(),
	            user.getFullName(),
	            user.getMobileNo(),
	            user.getAddress(),
	            user.getEmail()))
	        .collect(Collectors.toList());

	    Map<String, Object> response = new HashMap<>();
	    response.put("UserData", userDTOs);
	    return ResponseEntity.ok().body(response);
	}
	
	@GetMapping("/getAllUserDataByUserId")
	public ResponseEntity<Map<String, Object>> getAllUserDataByUserId(@RequestParam Long userId) {
	    UserRegistration data = bikeBuyerService.getAllUserDataByUserId(userId);

	    // Convert UserRegistration to UserDTO
	    UserDTO userDTO = new UserDTO(
	        data.getId(),
	        data.getFullName(),
	        data.getMobileNo(),
	        data.getAddress(),
	        data.getEmail()
	    );

	    Map<String, Object> response = new HashMap<>();
	    response.put("UserData", userDTO);
	    return ResponseEntity.ok().body(response);
	}


	@PostMapping("/deleteBuyer")
	public ResponseEntity<String> deleteBuyer(@RequestBody UserRegistration bikeBuyer) {
		int i = bikeBuyerService.deleteBuyer(bikeBuyer.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}
	
	
	 
	   @GetMapping("/getAllTollFreeNo")
		public ResponseEntity<Map<String, List<String>>> getAllPlants() {
		 Logger logger = LoggerFactory.getLogger(MasterController.class);

			Map<String, List<String>> response = new HashMap<>();

			try {
				logger.info("Fetching all plants from the service.");
				List<TollFreeNoList> list = tollFreeNoService.getAllTollFreeNo();
				  List<String> tollFreeNoList = new ArrayList<>();

				if (list != null) {
					for (TollFreeNoList tollFreeNo : list) {
						tollFreeNoList.add(tollFreeNo.getTollFreeNo());
					}
				} else {
					logger.warn("Received null list"); 
				}

				response.put("TollFreeNo", tollFreeNoList);
				logger.info("Successfully fetched all Nos.");
				return ResponseEntity.ok(response);
			} catch (Exception e) {
				logger.error("An error occurred while retrieving toll free no data.", e);
				response.put("error", Collections.singletonList("An error occurred while retrieving toll free no data."));
				return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
			}
		}
}
