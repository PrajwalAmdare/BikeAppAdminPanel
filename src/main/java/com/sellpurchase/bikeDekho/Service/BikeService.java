package com.sellpurchase.bikeDekho.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

import java.util.stream.Stream;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;

@Service
public class BikeService {
	@Autowired
	BikeRepo bikeSellerRepo;
	
	@Autowired
	FevBikeService fevBikeService;

	public AddBike findBikeById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<AddBike> bickOptional = bikeSellerRepo.findById(id);
		return bickOptional.orElse(null);
	}

	public AddBike saveOrUpdateBike(AddBike bikeSeller) {
		return bikeSellerRepo.save(bikeSeller);
	}

	public List<AddBike> getAllBickSellerData() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.deleteByid(id);
	}

	public List<AddBike> findBickSellerDataByIdAPI(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByid(id);
	}

	public int getCount() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.countById();
	}

	/*
	 * public Addbike findSellerByEmail(String email) { // TODO Auto-generated
	 * method stub return bikeSellerRepo.findByemail(email); }
	 */

	public void savePasswordOfSeller(AddBike bikeSellerUser) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSellerUser);
	}

	public List<AddBike> getAllSellerBikes() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public boolean existsBikeById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.existsById(id);
	}

	public List<Map<String, Object>> getAllBikesData() {
	    // Fetch all bike data
	    List<Object[]> results = bikeSellerRepo.findAllBikesWithImagesAndMobileNo();
	    List<Map<String, Object>> bikesWithDetails = new ArrayList<>();

	    for (Object[] row : results) {
	        AddBike bike = (AddBike) row[0]; // AddBike entity
	        String mobileNo = (String) row[1]; // Mobile number

	        // Filter bikes where vidarbhaflag is "NO"
	        if ("NO".equalsIgnoreCase(bike.getVidharbhaFlag())) {

	            // Create a response map with bike details, images, and mobile number
	            Map<String, Object> bikeData = new HashMap<>();
	            bikeData.put("id", bike.getId());
	            bikeData.put("brand", bike.getBrand());
	            bikeData.put("models", bike.getModels());
	            bikeData.put("location", bike.getLocation());
	            bikeData.put("year", bike.getYear());
	            bikeData.put("cityName", bike.getCityName());
	            bikeData.put("price", bike.getPrice());
	            bikeData.put("mobileNo", mobileNo);

	            // Add images
	            bikeData.put("bike1imageName", bike.getBike1imageName());
	            bikeData.put("bike2imageName", bike.getBike2imageName());
	            bikeData.put("bike3imageName", bike.getBike3imageName());
	            bikeData.put("bike4imageName", bike.getBike4imageName());

	            // Add the bike data to the list
	            bikesWithDetails.add(bikeData);
	        }
	    }

	    return bikesWithDetails;
	}

	public List<Map<String, Object>> getAllBikesDataShownInApp() {
		// TODO Auto-generated method stub
		 // Fetch all bike data
	    List<Object[]> results = bikeSellerRepo.findAllBikesWithImagesAndMobileNo();
	    List<Map<String, Object>> bikesWithDetails = new ArrayList<>();

	    for (Object[] row : results) {
	        AddBike bike = (AddBike) row[0]; // AddBike entity
	        String mobileNo = (String) row[1]; // Mobile number

	        // Filter bikes where vidarbhaflag is "NO"
	        if ("YES".equalsIgnoreCase(bike.getVidharbhaFlag())) {

	            // Create a response map with bike details, images, and mobile number
	            Map<String, Object> bikeData = new HashMap<>();
	            bikeData.put("id", bike.getId());
	            bikeData.put("brand", bike.getBrand());
	            bikeData.put("models", bike.getModels());
	            bikeData.put("location", bike.getLocation());
	            bikeData.put("year", bike.getYear());
	            bikeData.put("cityName", bike.getCityName());
	            bikeData.put("price", bike.getPrice());
	            bikeData.put("mobileNo", mobileNo);

	            // Add images
	            bikeData.put("bike1imageName", bike.getBike1imageName());
	            bikeData.put("bike2imageName", bike.getBike2imageName());
	            bikeData.put("bike3imageName", bike.getBike3imageName());
	            bikeData.put("bike4imageName", bike.getBike4imageName());

	            // Add the bike data to the list
	            bikesWithDetails.add(bikeData);
	        }
	    }

	    return bikesWithDetails;
	}


	

}