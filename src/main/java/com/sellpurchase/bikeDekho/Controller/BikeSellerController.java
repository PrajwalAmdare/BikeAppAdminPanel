package com.sellpurchase.bikeDekho.Controller;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

import javax.servlet.ServletContext;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.CustomBikeResponse;
import com.sellpurchase.bikeDekho.Entities.BikeSeller;
import com.sellpurchase.bikeDekho.Entities.BikeWithFavoriteStatus;
import com.sellpurchase.bikeDekho.Entities.Districts;
import com.sellpurchase.bikeDekho.Entities.IndianStates;
import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Repo.DistrictsMasterRepo;
import com.sellpurchase.bikeDekho.Repo.StateMasterRepo;
import com.sellpurchase.bikeDekho.Service.BikeSellerService;
import com.sellpurchase.bikeDekho.Service.BikeService;
import com.sellpurchase.bikeDekho.Service.LoginService;

@RestController
public class BikeSellerController {

	@Value("${upload.directory}")
	private String uploadDirectory;

	@Autowired
	BikeSellerService bikeSellerService;

	@Autowired
	LoginService loginService;

	@Autowired
	StateMasterRepo stateMasterRepo;

	@Autowired
	DistrictsMasterRepo districtsMasterRepo;

	@Autowired
	ServletContext servletContext;

	@Autowired
	BikeService bikeService;

	@PostMapping("/saveORupdateBikeSeller")
	public ResponseEntity<ApiResponse<BikeSeller>> saveORupdateBikeSeller(
	        @RequestParam(name = "id", required = false) Optional<Long> id,
	        @RequestParam(name = "sellername", required = false) String sellername,
	        @RequestParam(name = "brand", required = false) String brand,
	        @RequestParam(name = "year", required = false) String year,
	        @RequestParam(name = "models", required = false) String models,
	        @RequestParam(name = "veriant", required = false) String veriant,
	        @RequestParam(name = "drivenKms", required = false) String drivenKms,
	        @RequestParam(name = "location", required = false) String location,
	        @RequestParam(name = "phoneNo", required = false) String phoneNo,
	        @RequestParam(name = "vehicalNo", required = false) String vehicalNo,
	        @RequestParam(name = "price", required = false) String price,
	        @RequestParam(name = "colour", required = false) String colour,
	        @RequestParam(name = "email", required = false) String email,
	        @RequestParam(name = "insurance", required = false) String insurance,
	        @RequestParam(name = "password", required = false) String password,
	        @RequestParam(name = "fuel", required = false) String fuel,
	        @RequestParam(name = "noOfOwner", required = false) String noOfOwner,
	        @RequestParam(name = "rto", required = false) String rto,
	        @RequestParam(name = "state", required = false) String state,
	        @RequestParam(name = "district", required = false) String district,
	        @RequestParam(name = "bike1image", required = false) MultipartFile bike1image,
	        @RequestParam(name = "bike2image", required = false) MultipartFile bike2image,
	        @RequestParam(name = "bike3image", required = false) MultipartFile bike3image,
	        @RequestParam(name = "bike4image", required = false) MultipartFile bike4image, Model model)
	        throws IOException {

	    ApiResponse<BikeSeller> response;

	    // Check if the email already exists in BikeSeller service
	    if (bikeSellerService.findSellerByEmail(email) != null) {
	        response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "Seller registration failed: Email already exists.", null);
	        return ResponseEntity.badRequest().body(response);
	    }

	    BikeSeller bikeSeller;
	    if (id.isPresent() && id.get() > 0) {
	        bikeSeller = bikeSellerService.findBikeById(id.get());
	        if (bikeSeller == null) {
	            response = new ApiResponse<>(HttpStatus.BAD_REQUEST, "Bike not found", null);
	            return ResponseEntity.badRequest().body(response);
	        }
	    } else {
	        bikeSeller = new BikeSeller();
	    }

	    setBikeDetails(bikeSeller, sellername, brand, year, models, veriant, drivenKms, location, phoneNo, vehicalNo,
	            price, colour, email, insurance, password, fuel, noOfOwner, rto, state, district);
	    setBikeImage(bikeSeller, bike1image, bike2image, bike3image, bike4image);

	    // Save the BikeSeller first
	    BikeSeller savedSeller = bikeSellerService.saveBikeSeller(bikeSeller);

	    // Update LoginModel
	    LoginModel loginModel = new LoginModel();
	    loginModel.setEmail(email);
	    loginModel.setPassword(password);
	    loginModel.setSeller(savedSeller);  // Set the reference to the saved BikeSeller

	    loginService.saveOrUpdateLogin(loginModel);

	    response = new ApiResponse<>(HttpStatus.OK,
	            id.isPresent() ? "Bike data updated successfully" : "Bike Data saved successfully", savedSeller);
	    return ResponseEntity.status(response.getStatus()).body(response);
	}

	private void setBikeImage(BikeSeller bikeSeller, MultipartFile bike1image, MultipartFile bike2image,
			MultipartFile bike3image, MultipartFile bike4image) throws IOException {
		if (bike1image != null && !bike1image.isEmpty()) {
			String bike1imageName = saveFile(bike1image);
			if (bike1imageName != null) {
				bikeSeller.setBike1imageName(bike1imageName);

			}
		}

		if (bike2image != null && !bike2image.isEmpty()) {
			String bike2imageName = saveFile(bike2image);
			if (bike2imageName != null) {
				bikeSeller.setBike2imageName(bike2imageName);

			}
		}

		if (bike3image != null && !bike3image.isEmpty()) {
			String bike3imageName = saveFile(bike3image);
			if (bike3imageName != null) {
				bikeSeller.setBike3imageName(bike3imageName);

			}
		}

		if (bike4image != null && !bike4image.isEmpty()) {
			String bike4imageName = saveFile(bike4image);
			if (bike4imageName != null) {
				bikeSeller.setBike4imageName(bike4imageName);

			}
		}
	}

	private void setBikeDetails(BikeSeller bikeSeller, String sellername, String brand, String year, String models,
			String veriant, String drivenKms, String location, String phoneNo, String vehicalNo, String price,
			String colour, String email, String insurance, String password, String fuel, String noOfOwner, String rto,
			String state, String district) {
		bikeSeller.setSellername(sellername);
		bikeSeller.setBrand(brand);
		bikeSeller.setYear(year);
		bikeSeller.setModels(models);
		bikeSeller.setVeriant(veriant);
		bikeSeller.setDrivenKms(drivenKms);
		bikeSeller.setLocation(location);
		bikeSeller.setPhoneNo(phoneNo);
		bikeSeller.setVehicalNo(vehicalNo);
		bikeSeller.setPrice(price);
		bikeSeller.setColour(colour);
		bikeSeller.setEmail(email);
		bikeSeller.setPassword(password);
		bikeSeller.setInsurance(insurance);
		bikeSeller.setFuel(fuel);
		bikeSeller.setNoOfOwner(noOfOwner);
		bikeSeller.setRto(rto);
		bikeSeller.setState(state);
		bikeSeller.setDistrict(district);
	}

	private String saveFile(MultipartFile image) {
		String originalFileName = image.getOriginalFilename();
		String filePath = uploadDirectory + "/" + originalFileName;

		try (OutputStream outputStream = new FileOutputStream(filePath)) {
			outputStream.write(image.getBytes());
			return originalFileName;
		} catch (IOException e) {
			e.printStackTrace();
			return null;
		}

	}

	// GET ALL seller DATA

	@GetMapping("/getAllBickSellerData")
	@ResponseBody
	public List<BikeSeller> getAllBickSellerData(BikeSeller bikeSeller) {
		List<BikeSeller> data = bikeSellerService.getAllBickSellerData();

		return data;
	}

	@GetMapping("/filterBikes")
	public List<BikeSeller> filterBikes(@RequestParam(required = false) String brand,
			@RequestParam(required = false) String year, @RequestParam(required = false) String price,
			@RequestParam(required = false) String fuel, @RequestParam(required = false) String models,
			@RequestParam(required = false) String veriant, @RequestParam(required = false) String colour,
			@RequestParam(required = false) String noOfOwner, @RequestParam(required = false) String drivenKms) {
		return bikeSellerService.filterBikes(brand, year, price, fuel, models, veriant, colour, noOfOwner, drivenKms);
	}
	
	//**

	@GetMapping("/filterBikesWithFavoriteStatus")
	public ResponseEntity<Map<String, List<BikeWithFavoriteStatus>>> filterBikesWithFavoriteStatus(
	        @RequestParam Long buyerId,
	        @RequestParam(required = false) String brand,
	        @RequestParam(required = false) String year, 
	        @RequestParam(required = false) String price,
	        @RequestParam(required = false) String fuel, 
	        @RequestParam(required = false) String models,
	        @RequestParam(required = false) String veriant, 
	        @RequestParam(required = false) String colour,
	        @RequestParam(required = false) String noOfOwner, 
	        @RequestParam(required = false) String drivenKms) {
	    List<BikeWithFavoriteStatus> bikesWithStatus = bikeService.filterBikesWithFavoriteStatus(buyerId, brand, year, price, fuel, models, veriant, colour, noOfOwner, drivenKms);
	    
	    // Constructing the response map
	    Map<String, List<BikeWithFavoriteStatus>> response = new LinkedHashMap<>();
	    response.put("seller1", bikesWithStatus);
	    
	    return ResponseEntity.ok(response);
	}

//**
	@GetMapping("/searchBikesWithFavoriteStatus")
	public ResponseEntity<Map<String, List<BikeWithFavoriteStatus>>> searchBikesWithFavoriteStatus(
	        @RequestParam(required = false) String search, @RequestParam Long buyerId) {

	    List<BikeWithFavoriteStatus> bikesWithStatus = bikeService.searchBikesWithFavoriteStatus(search, buyerId);

	    // Constructing the response map
	    Map<String, List<BikeWithFavoriteStatus>> response = new LinkedHashMap<>();
	    response.put("seller1", bikesWithStatus);

	    return ResponseEntity.ok(response);
	}

	//**
	@GetMapping("/getAllSellersWithFavoriteStatus")
	public ResponseEntity<Map<String, List<Map<String, Object>>>> getAllSellersWithFavoriteStatus(@RequestParam Long buyerId) {
	    List<BikeWithFavoriteStatus> bikesWithStatus = bikeService.getAllSellersWithFavoriteStatus(buyerId);

	    // Constructing the response map
	    Map<String, List<Map<String, Object>>> response = new LinkedHashMap<>();
	    List<Map<String, Object>> bikeList = new ArrayList<>();

	    // Grouping bikes by seller name and then creating seller keys
	    for (BikeWithFavoriteStatus bikeWithStatus : bikesWithStatus) {
	        Map<String, Object> bikeMap = new LinkedHashMap<>();
	        bikeMap.put("seller", bikeWithStatus.getSeller());
	        bikeMap.put("favoriteStatus", bikeWithStatus.isFavoriteStatus());
	        bikeList.add(bikeMap);
	    }

	    // Adding bike list to the response map with a single key "seller1"
	    response.put("seller1", bikeList);

	    return ResponseEntity.ok(response);
	}


	
	
	 @GetMapping("/getFavoriteBikesByBuyerId")
	    public ResponseEntity<List<BikeSeller>> getFavoriteSellers(@RequestParam Long buyerId) {

	        List<BikeWithFavoriteStatus> bikesWithStatus = bikeService.getAllSellersWithFavoriteStatus(buyerId);

	        // Filter out the sellers whose bikes are marked as favorites
	        Set<Long> favoriteSellerIds = new HashSet<>();
	        for (BikeWithFavoriteStatus bike : bikesWithStatus) {
	            if (bike.isFavoriteStatus()) {
	                favoriteSellerIds.add(bike.getSeller().getId());
	            }
	        }

	        // Fetch details of the favorite sellers
	        List<BikeSeller> favoriteSellers = new ArrayList<>();
	        for (Long sellerId : favoriteSellerIds) {
	        	List<BikeSeller> seller = bikeSellerService.findBickSellerDataByIdAPI(sellerId);
	            if (seller != null) {
	                favoriteSellers.add(seller.get(0));
	            }
	        }

	        return ResponseEntity.ok(favoriteSellers);
	    }

	 
	// delete seller By ID

	@PostMapping("/deleteBickSellerDataById")
	@ResponseBody
	public ResponseEntity<String> deleteBickSellerDataById(@RequestBody BikeSeller bikeSeller) {
		int i = bikeSellerService.deleteById(bikeSeller.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}

	// FIND Seller DATA BY ID

	@PostMapping("/findBickSellerDataByIdAPI")
	@ResponseBody
	public List<BikeSeller> findBickSellerDataByIdAPI(@RequestBody BikeSeller bikeSeller) {
		System.out.println("id: " + bikeSeller.getId());
		List<BikeSeller> data1 = bikeSellerService.findBickSellerDataByIdAPI(bikeSeller.getId());
		System.out.println("data1:" + data1);

		return data1;
	}

	@GetMapping("/getBikeEnquiryDetailsById")
	@ResponseBody
	public List<BikeSeller> getBikeEnquiryDetailsById(@RequestParam("id") Long id) {
		List<BikeSeller> data = bikeSellerService.findBickSellerDataByIdAPI(id);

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
