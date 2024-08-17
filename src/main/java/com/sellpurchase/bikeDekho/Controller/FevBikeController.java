package com.sellpurchase.bikeDekho.Controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.FevBikeDTO;
import com.sellpurchase.bikeDekho.Entities.Statedistricts;
import com.sellpurchase.bikeDekho.Repo.StateDistrcitsRepo;
import com.sellpurchase.bikeDekho.Repo.StateMasterRepo;

import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.StateDistrictsService;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class FevBikeController {

	@Autowired
	FevBikeService fevBikeService;
	
	@Autowired
	StateDistrictsService stateDistrictsService;
	

	@PostMapping("/AddToFevByuserIdBikeId")
	public ResponseEntity<ApiResponse<String>> addFavoriteBike(@RequestParam Long userId, @RequestParam Long bikeId) {

		ApiResponse<String> response;

		try {
			fevBikeService.addFavoriteBike(userId, bikeId);
			response = new ApiResponse<>(HttpStatus.OK, "Bike added to favorites successfully", null);
			return ResponseEntity.ok().body(response);
		} catch (Exception e) {
			response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR,
					"Failed to add bike to favorites: " + e.getMessage(), null);
			return ResponseEntity.status(response.getStatus()).body(response);
		}
	}

	@GetMapping("/getFavoriteBikesByUserId")
	public ResponseEntity<Map<String, Object>> getFavoriteBikesByUserId(@RequestParam Long userId) {
	    Map<String, Object> response = new HashMap<>();
	    try {
	        List<FevBikeDTO> favoriteBikes = fevBikeService.getFavoriteBikesByBuyerId(userId);
	        response.put("bikesData", favoriteBikes);
	        return ResponseEntity.ok().body(response);
	    } catch (Exception e) {
	        // Log the exception (consider using a logging framework)
	        e.printStackTrace();
	        response.put("error", "An error occurred while fetching favorite bikes");
	        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
	    }
	}


	@GetMapping("/getOnlyLikedBikesByUserId")
	public ResponseEntity<Map<String, Object>> getOnlyLikedBikesByUserId(@RequestParam Long userId) {
	    List<AddBikeDTO> likedBikes = fevBikeService.getOnlyLikedBikesByUserId(userId);
	    
	    Map<String, Object> response = new HashMap<>();
	    response.put("bikesData", likedBikes);
	    
	    return ResponseEntity.ok().body(response);
	}
	

	@PostMapping("/DislikeBikeByuserIdbikeId")
	public ResponseEntity<ApiResponse<String>> removeFavoriteBike(@RequestParam Long userId,
			@RequestParam Long bikeId) {

		ApiResponse<String> response;

		try {
			fevBikeService.removeFavoriteBike(userId, bikeId);
			response = new ApiResponse<>(HttpStatus.OK, "Bike removed from favorites successfully", null);
			return ResponseEntity.ok().body(response);
		} catch (Exception e) {
			response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR,
					"Failed to remove bike from favorites :" + e.getMessage(), null);
			return ResponseEntity.status(response.getStatus()).body(response);
		}
	}

	@GetMapping("/getAllAddedBikeByUserId")
	public ResponseEntity<Map<String, Object>> getBikesByUser(@RequestParam(required = false) Long userId) {
	    String statusOfBike = "Available";
	    String vidharbhaFlag = "NO";
	    
	    List<AddBikeDTO> bikes = fevBikeService.getBikesByUser(userId, statusOfBike, vidharbhaFlag);

	    if (bikes != null && !bikes.isEmpty()) {
	        // Iterate through each bike in the list
	        for (AddBikeDTO bike : bikes) {
	            // Fetch stateId based on stateName from AddBikeDTO
	            Integer stateId = stateDistrictsService.getStateIdByStateName(bike.getState());

	            // Set the stateId in the DTO if found
	            if (stateId != null) {
	                bike.setStateId(stateId);
	            } else {
	                // Optionally, handle cases where stateId is not found
	                bike.setStateId(-1); // Setting -1 if stateId not found (adjust as needed)
	            }
	        }
	    }

	    Map<String, Object> response = new HashMap<>();
	    response.put("bikesData", bikes);

	    return ResponseEntity.ok().body(response);
	}

	@GetMapping("/getAllAvailableBikesInVidharbhaAdmin")
	public ResponseEntity<Map<String, Object>> getAllAvailableBikesInVidharbha() {
	    String statusOfBike = "Available";
	    String isInVidharbha = "Yes"; // Using "Yes" as the value for isInVidharbha
	    List<AddBike> bikes = fevBikeService.getAllAvailableBikesInVidharbha(statusOfBike, isInVidharbha);
	    
	    Map<String, Object> response = new HashMap<>();
	    response.put("bikesData", bikes);
	    
	    return ResponseEntity.ok().body(response);
	}




	 @GetMapping("/getBikeDataBybikeId")
	    public ResponseEntity<Map<String, Object>> getBikeById(@RequestParam Long bikeId) {
	        // Call service method to retrieve bike by ID
	        AddBikeDTO bikeDTO = fevBikeService.getBikesById(bikeId);

	        if (bikeDTO != null) {
	            // Fetch stateId based on stateName from AddBikeDTO
	            Integer stateId = stateDistrictsService.getStateIdByStateName(bikeDTO.getState());

	            // Set the stateId in the DTO if found
	            if (stateId != null) {
	                bikeDTO.setStateId(stateId);
	            }

	            // Prepare the response
	            Map<String, Object> response = new HashMap<>();
	            response.put("bikeData", bikeDTO);
	            return ResponseEntity.ok().body(response);
	        } else {
	            return ResponseEntity.status(HttpStatus.NOT_FOUND)
	                                 .body(Map.of("message", "Bike not found"));
	        }
	    }




	@GetMapping("/universalSearchOfBikes")
	public ResponseEntity<Map<String, Object>> searchBikes(@RequestParam(required = false) String search,
	                                                      @RequestParam(required = false) Long userId) {

	    List<AddBikeDTO> searchedBikes = fevBikeService.searchBikes(search, userId);
	    
	    Map<String, Object> response = new HashMap<>();
	    response.put("bikesData", searchedBikes);
	    
	    return ResponseEntity.ok(response);
	}

	@GetMapping("/filterBikes")
	public ResponseEntity<Map<String, Object>> filterBikes(@RequestParam Long userId,
	                                                      @RequestParam(required = false) String brand, 
	                                                      @RequestParam(required = false) String year,
	                                                      @RequestParam(required = false) String price, 
	                                                      @RequestParam(required = false) String fuel,
	                                                      @RequestParam(required = false) String models, 
	                                                      @RequestParam(required = false) String veriant,
	                                                      @RequestParam(required = false) String colour, 
	                                                      @RequestParam(required = false) String noOfOwner,
	                                                      @RequestParam(required = false) String drivenKms) {

	    List<AddBikeDTO> result = fevBikeService.filterBikes(brand, year, price, fuel, models, veriant, colour, noOfOwner, drivenKms, userId);
	    
	    Map<String, Object> response = new HashMap<>();
	    response.put("bikesData", result);
	    
	    return ResponseEntity.ok(response);
	}
}
