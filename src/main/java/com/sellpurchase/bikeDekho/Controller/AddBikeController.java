package com.sellpurchase.bikeDekho.Controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletContext;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.Statedistricts;
import com.sellpurchase.bikeDekho.Entities.States;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.DistrictsMasterRepo;
import com.sellpurchase.bikeDekho.Repo.StateMasterRepo;
import com.sellpurchase.bikeDekho.Service.BikeService;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.UserService;

@RestController
public class AddBikeController {

	@Value("${upload.directory}")
	private String uploadDirectory;

	@Autowired
	BikeService bikeSellerService;

	@Autowired
	UserService userService;

	@Autowired
	StateMasterRepo stateMasterRepo;

	@Autowired
	DistrictsMasterRepo districtsMasterRepo;

	@Autowired
	ServletContext servletContext;
	
	@Autowired
	FevBikeService fevBikeService;

	
	@PostMapping("/saveORupdateBike")
	public ResponseEntity<ApiResponse<AddBike>> saveORupdateBikeSeller(@ModelAttribute AddBike bike,
	                                                                   @RequestParam(name = "bike1image", required = false) MultipartFile bike1image,
	                                                                   @RequestParam(name = "bike2image", required = false) MultipartFile bike2image,
	                                                                   @RequestParam(name = "bike3image", required = false) MultipartFile bike3image,
	                                                                   @RequestParam(name = "bike4image", required = false) MultipartFile bike4image,
	                                                                   @RequestParam(name = "userId") Long userId) throws IOException {

	    ApiResponse<AddBike> response;

	    // Set the UserRegistration reference
	    UserRegistration user = userService.findUserById(userId);
	    if (user == null) {
	        response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "User not found", null);
	        return ResponseEntity.badRequest().body(response);
	    }
	    bike.setUser(user);

	    // Check if it's an update
	    if (bike.getId() != null) {
	        // Fetch the existing bike from the database
	        AddBike existingBike = bikeSellerService.findBikeById(bike.getId());
	        if (existingBike != null) {
	            // Preserve existing images if no new image is provided
	            if (bike1image == null || bike1image.isEmpty()) {
	                bike.setBike1imageName(existingBike.getBike1imageName());
	            }
	            if (bike2image == null || bike2image.isEmpty()) {
	                bike.setBike2imageName(existingBike.getBike2imageName());
	            }
	            if (bike3image == null || bike3image.isEmpty()) {
	                bike.setBike3imageName(existingBike.getBike3imageName());
	            }
	            if (bike4image == null || bike4image.isEmpty()) {
	                bike.setBike4imageName(existingBike.getBike4imageName());
	            }
	        }
	    }

	    // Set new bike images if provided
	    setBikeImage(bike, bike1image, bike2image, bike3image, bike4image);

	    // Save or update the bike
	    String statusOfBike = "Available";
	    bike.setStatusOfBike(statusOfBike);
	    String isInVidharbha = bike.getIsInVidharbha();
	    if ("Yes".equals(isInVidharbha)) {
	        bike.setVidharbhaFlag("Yes");
	    } else {
	        bike.setVidharbhaFlag("No");
	    }
	    AddBike savedBike = bikeSellerService.saveOrUpdateBike(bike);

	    // Include userId in response data
	    savedBike.getUser().setPassword(null); // Assuming you don't want to expose password in response
	    savedBike.getUser().setOtp(null); // Assuming you don't want to expose OTP in response

	    response = new ApiResponse<>(HttpStatus.OK, bike.getId() != null ? "Bike Data Updated Successfully" : "Bike Data Saved Successfully", savedBike);
	    return ResponseEntity.status(response.getStatus()).body(response);
	}

	private void setBikeImage(AddBike bike, MultipartFile bike1image, MultipartFile bike2image,
	                          MultipartFile bike3image, MultipartFile bike4image) throws IOException {
	    if (bike1image != null && !bike1image.isEmpty()) {
	        bike.setBike1imageName(saveFile(bike1image));
	    }
	    if (bike2image != null && !bike2image.isEmpty()) {
	        bike.setBike2imageName(saveFile(bike2image));
	    }
	    if (bike3image != null && !bike3image.isEmpty()) {
	        bike.setBike3imageName(saveFile(bike3image));
	    }
	    if (bike4image != null && !bike4image.isEmpty()) {
	        bike.setBike4imageName(saveFile(bike4image));
	    }
	}

	private String saveFile(MultipartFile image) throws IOException {
	    String originalFileName = image.getOriginalFilename();
	    String filePath = uploadDirectory + "/" + originalFileName;

	    try (OutputStream outputStream = new FileOutputStream(filePath)) {
	        outputStream.write(image.getBytes());
	        return originalFileName;
	    } catch (IOException e) {
	        e.printStackTrace();
	        throw e;
	    }
	}


	// GET ALL seller DATA

	@GetMapping("/getAllBikesData")
	@ResponseBody
	public List<AddBike> getAllBikesData(AddBike bike) {
		List<AddBike> data = bikeSellerService.getAllBickSellerData();

		return data;
	}
	

	// delete seller By ID

	@PostMapping("/deleteBikeDataById")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> deleteBikeSellerDataById(@RequestParam("bikeId") Long id) {
	    Map<String, Object> response = new HashMap<>();
	    
	    // Delete records from favorite_bike first
	    fevBikeService.deleteByAddBikeId(id);
	    
	    // Then delete the record from add_bike
	    int i = bikeSellerService.deleteById(id);
	    
	    if (i > 0) {
	        response.put("status", "success");
	        response.put("message", "Data Deleted Successfully!!");
	        return ResponseEntity.ok(response);
	    } else {
	        response.put("status", "error");
	        response.put("message", "Data Not Found");
	        return ResponseEntity.badRequest().body(response);
	    }
	}



	// FIND Seller DATA BY ID

	@PostMapping("/findBikeDataByIdAPI")
	@ResponseBody
	public List<AddBike> findBickSellerDataByIdAPI(@RequestBody AddBike bike) {
		System.out.println("id: " + bike.getId());
		List<AddBike> data1 = bikeSellerService.findBickSellerDataByIdAPI(bike.getId());
		System.out.println("data1:" + data1);

		return data1;
	}

	@GetMapping("/getBikeEnquiryDetailsById")
	@ResponseBody
	public List<AddBike> getBikeEnquiryDetailsById(@RequestParam("id") Long id) {
		List<AddBike> data = bikeSellerService.findBickSellerDataByIdAPI(id);

		return data;
	}

	@GetMapping("/getAllState")
	@ResponseBody
	public Map<String, List<States>> getAllState() {
	    List<States> data = stateMasterRepo.findAll();
	    Map<String, List<States>> response = new HashMap<>();
	    response.put("AllStates", data);
	    return response;
	}


	@GetMapping("/getAllDistrictsByStateId")
	@ResponseBody
	public Map<String, List<Statedistricts>> getAllDistrictsByStateId(@RequestParam("stateId") int stateId) {
	    List<Statedistricts> data = districtsMasterRepo.findBystateId(stateId);
	    Map<String, List<Statedistricts>> response = new HashMap<>();
	    response.put("allDistricts", data);
	    return response;
	}

}
