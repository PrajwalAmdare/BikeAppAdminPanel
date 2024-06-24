package com.sellpurchase.bikeDekho.Controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.List;
import java.util.Optional;

import javax.servlet.ServletContext;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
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
import com.sellpurchase.bikeDekho.Entities.Districts;
import com.sellpurchase.bikeDekho.Entities.IndianStates;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.DistrictsMasterRepo;
import com.sellpurchase.bikeDekho.Repo.StateMasterRepo;
import com.sellpurchase.bikeDekho.Service.BikeService;
import com.sellpurchase.bikeDekho.Service.LoginService;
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
	LoginService loginService;

	@Autowired
	StateMasterRepo stateMasterRepo;

	@Autowired
	DistrictsMasterRepo districtsMasterRepo;

	@Autowired
	ServletContext servletContext;

	/*
	 * @Autowired BikeService bikeService;
	 */

	@PostMapping("/saveORupdateBike")
	public ResponseEntity<ApiResponse<AddBike>> saveORupdateBikeSeller(
	        @ModelAttribute AddBike bike,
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

	    // Set bike images
	    setBikeImage(bike, bike1image, bike2image, bike3image, bike4image);

	    // Save or update the bike
	    AddBike savedBike = bikeSellerService.saveOrUpdateBike(bike);

	    response = new ApiResponse<>(HttpStatus.OK,
	            bike.getId() != null ? "Bike data updated successfully" : "Bike data saved successfully", savedBike);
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
	
	
	

	@GetMapping("/filterBikes")
	public List<AddBike> filterBikes(@RequestParam(required = false) String brand,
			@RequestParam(required = false) String year, @RequestParam(required = false) String price,
			@RequestParam(required = false) String fuel, @RequestParam(required = false) String models,
			@RequestParam(required = false) String veriant, @RequestParam(required = false) String colour,
			@RequestParam(required = false) String noOfOwner, @RequestParam(required = false) String drivenKms) {
		return bikeSellerService.filterBikes(brand, year, price, fuel, models, veriant, colour, noOfOwner, drivenKms);
	}

	// **

//**
	
	/*
	 * @GetMapping("/searchBikesWithFavoriteStatus") public
	 * ResponseEntity<Map<String, List<BikeWithFavoriteStatus>>>
	 * searchBikesWithFavoriteStatus(
	 * 
	 * @RequestParam(required = false) String search, @RequestParam Long buyerId) {
	 * 
	 * List<BikeWithFavoriteStatus> bikesWithStatus =
	 * bikeService.searchBikesWithFavoriteStatus(search, buyerId);
	 * 
	 * // Constructing the response map Map<String, List<BikeWithFavoriteStatus>>
	 * response = new LinkedHashMap<>(); response.put("seller1", bikesWithStatus);
	 * 
	 * return ResponseEntity.ok(response); }
	 */
	// **
	/*
	 * @GetMapping("/getAllSellersWithFavoriteStatus") public
	 * ResponseEntity<Map<String, List<Map<String, Object>>>>
	 * getAllSellersWithFavoriteStatus(@RequestParam Long buyerId) {
	 * List<BikeWithFavoriteStatus> bikesWithStatus =
	 * bikeService.getAllSellersWithFavoriteStatus(buyerId);
	 * 
	 * // Constructing the response map Map<String, List<Map<String, Object>>>
	 * response = new LinkedHashMap<>(); List<Map<String, Object>> bikeList = new
	 * ArrayList<>();
	 * 
	 * // Grouping bikes by seller name and then creating seller keys for
	 * (BikeWithFavoriteStatus bikeWithStatus : bikesWithStatus) { Map<String,
	 * Object> bikeMap = new LinkedHashMap<>(); bikeMap.put("seller",
	 * bikeWithStatus.getSeller()); bikeMap.put("favoriteStatus",
	 * bikeWithStatus.isFavoriteStatus()); bikeList.add(bikeMap); }
	 * 
	 * // Adding bike list to the response map with a single key "seller1"
	 * response.put("seller1", bikeList);
	 * 
	 * return ResponseEntity.ok(response); }
	 * 
	 */

	// delete seller By ID

	@PostMapping("/deleteBickSellerDataById")
	@ResponseBody
	public ResponseEntity<String> deleteBickSellerDataById(@RequestBody AddBike bike) {
		int i = bikeSellerService.deleteById(bike.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}

	// FIND Seller DATA BY ID

	@PostMapping("/findBickSellerDataByIdAPI")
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
	public List<IndianStates> getAllState() {
		List<IndianStates> data = stateMasterRepo.findAll();
		return data;
	}

	@GetMapping("/getAllDistrictsByStateId")
	@ResponseBody
	public List<Districts> getAllDistrictsByStateId(@RequestParam("stateId") int stateId) {
		List<Districts> data = districtsMasterRepo.findBystateId(stateId);
		return data;
	}
}
