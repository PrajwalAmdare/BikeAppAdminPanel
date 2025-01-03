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
import com.sellpurchase.bikeDekho.Service.TestDriveBookingService;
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
	
	@Autowired
	TestDriveBookingService testDriveBookingService;

	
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
		    System.out.println("Received userId: " + userId);  // Log the userId received in the request

	        response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "User not found", null);
	        return ResponseEntity.badRequest().body(response);
	    }
	    bike.setUser(user);

	    // Check if this is an update or a new bike
	    boolean isUpdate = bike.getId() != null && bikeSellerService.existsBikeById(bike.getId());

	    AddBike existingBike = null;
	    if (isUpdate) {
	        // Fetch the existing bike details
	        existingBike = bikeSellerService.findBikeById(bike.getId());
	        if (existingBike == null) {
	            response = new ApiResponse<>(HttpStatus.NOT_FOUND, "Bike not found", null);
	            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
	        }
	        // Merge existing details with new details
	        bike.setVidharbhaFlag("YES");
	        bike = updateBikeDetails(existingBike, bike);
	    } else {
	        // For new bike, set default warranty value
	        bike.setServiceWarrenty("6 MONTH WARRANTY | 1 SERVICE FREE");
	        bike.setStatusOfBike("Available");
		    bike.setVidharbhaFlag("NO");
	    }
	    
	    // Set bike images, keeping old data if new images are not provided
	    bike = isUpdate ? setBikeImage(existingBike, bike1image, bike2image, bike3image, bike4image)
	                    : setBikeImage(bike, bike1image, bike2image, bike3image, bike4image);

	    // Save or update the bike
	    AddBike savedBike = bikeSellerService.saveOrUpdateBike(bike);

	    String message = isUpdate ? "Bike Data Updated Successfully" : "Bike Data Saved Successfully";
	    response = new ApiResponse<>(HttpStatus.OK, message, savedBike);
	    return ResponseEntity.status(response.getStatus()).body(response);
	}

	private AddBike updateBikeDetails(AddBike existingBike, AddBike newBike) {
	    if (newBike.getBrand() != null && !newBike.getBrand().isEmpty()) {
	        existingBike.setBrand(newBike.getBrand());
	    }
	    if (newBike.getYear() != null && !newBike.getYear().isEmpty()) {
	        existingBike.setYear(newBike.getYear());
	    }
	    if (newBike.getModels() != null && !newBike.getModels().isEmpty()) {
	        existingBike.setModels(newBike.getModels());
	    }
	    if (newBike.getVeriant() != null && !newBike.getVeriant().isEmpty()) {
	        existingBike.setVeriant(newBike.getVeriant());
	    }
	    if (newBike.getDrivenKms() != null && !newBike.getDrivenKms().isEmpty()) {
	        existingBike.setDrivenKms(newBike.getDrivenKms());
	    }
	    if (newBike.getLocation() != null && !newBike.getLocation().isEmpty()) {
	        existingBike.setLocation(newBike.getLocation());
	    }
	    if (newBike.getVehicalNo() != null && !newBike.getVehicalNo().isEmpty()) {
	        existingBike.setVehicalNo(newBike.getVehicalNo());
	    }
	    if (newBike.getPrice() != null && !newBike.getPrice().isEmpty()) {
	        existingBike.setPrice(newBike.getPrice());
	    }
	    if (newBike.getInsurance() != null && !newBike.getInsurance().isEmpty()) {
	        existingBike.setInsurance(newBike.getInsurance());
	    }
	    if (newBike.getFuel() != null && !newBike.getFuel().isEmpty()) {
	        existingBike.setFuel(newBike.getFuel());
	    }
	    if (newBike.getNoOfOwner() != null && !newBike.getNoOfOwner().isEmpty()) {
	        existingBike.setNoOfOwner(newBike.getNoOfOwner());
	    }
	    if (newBike.getRto() != null && !newBike.getRto().isEmpty()) {
	        existingBike.setRto(newBike.getRto());
	    }
	    if (newBike.getStatusOfBike() != null && !newBike.getStatusOfBike().isEmpty()) {
	        existingBike.setStatusOfBike(newBike.getStatusOfBike());
	    }
	    if (newBike.getSoldPlatform() != null && !newBike.getSoldPlatform().isEmpty()) {
	        existingBike.setSoldPlatform(newBike.getSoldPlatform());
	    }
	    if (newBike.getFinalAmount() != null && !newBike.getFinalAmount().isEmpty()) {
	        existingBike.setFinalAmount(newBike.getFinalAmount());
	    }
	    if (newBike.getBuyerId() != null) {
	        existingBike.setBuyerId(newBike.getBuyerId());
	    }
	    if (newBike.getVidharbhaFlag() != null && !newBike.getVidharbhaFlag().isEmpty()) {
	        existingBike.setVidharbhaFlag(newBike.getVidharbhaFlag());
	    }
	    if (newBike.getServiceWarrenty() != null && !newBike.getServiceWarrenty().isEmpty()) {
	        existingBike.setServiceWarrenty(newBike.getServiceWarrenty());
	    }
	    if (newBike.getCityName() != null && !newBike.getCityName().isEmpty()) {
	        existingBike.setCityName(newBike.getCityName());
	    }
	    if (newBike.getUser() != null) {
	    	existingBike.setUser(newBike.getUser());
	    }
          
	    
	    System.out.println("Updating bike with ID: " + existingBike.getId());
	    
	    
	    return existingBike;
	}

	private AddBike setBikeImage(AddBike bike, MultipartFile bike1image, MultipartFile bike2image,
	                             MultipartFile bike3image, MultipartFile bike4image) throws IOException {
	    // If an image is provided, update it; otherwise, retain the existing image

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

	    return bike;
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
	
	
	public Map<String, Object> getAllBikesData() {
	    List<Map<String, Object>> bikes = bikeSellerService.getAllBikesData();

	    // Prepare the response structure
	    Map<String, Object> response = new HashMap<>();
	    response.put("status", "success");
	    response.put("message", "Bike data retrieved successfully");
	    response.put("data", bikes);

	    return response;
	}
	
	@GetMapping("/getAllBikesDataShownInApp")
	public Map<String, Object> getAllBikesDataShownInApp() {
	    List<Map<String, Object>> bikes = bikeSellerService.getAllBikesDataShownInApp();

	    // Prepare the response structure
	    Map<String, Object> response = new HashMap<>();
	    response.put("status", "success");
	    response.put("message", "Bike data retrieved successfully");
	    response.put("data", bikes);

	    return response;
	}
	

	// delete seller By ID

	@PostMapping("/deleteBikeDataById")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> deleteBikeSellerDataById(@RequestParam("bikeId") Long id) {
	    Map<String, Object> response = new HashMap<>();
	    
	    // Delete related records in test_drive_booking first
	    testDriveBookingService.deleteByBikeId(id);  // Assuming you have a method to delete test_drive_booking records
	    
	    // Delete records from favorite_bike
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

	@GetMapping("/getAllCitys")
	public Map<String , List<Statedistricts>> getAllCitys() {
		List<Statedistricts> data = districtsMasterRepo.findAll();
		Map<String,List<Statedistricts>> responce = new HashMap<>();
		responce.put("AllCitys", data);
		return responce;
	}
}
