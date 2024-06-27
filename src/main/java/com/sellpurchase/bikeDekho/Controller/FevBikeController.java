package com.sellpurchase.bikeDekho.Controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class FevBikeController {

	@Autowired
	FevBikeService fevBikeService;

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

	@GetMapping("/getAllBikesByUserId") //api for home page of apk
	public ResponseEntity<List<AddBikeDTO>> getFavoriteBikesByUserId(@RequestParam Long userId) {
		List<AddBikeDTO> bikesWithStatus = fevBikeService.getFavoriteBikesByBuyerId(userId);
		return ResponseEntity.ok().body(bikesWithStatus);
	}

	@GetMapping("/getFavoriteBikesByUserId")
	public ResponseEntity<List<AddBikeDTO>> getOnlyLikedBikesByUserId(@RequestParam Long userId) {
	    List<AddBikeDTO> likedBikes = fevBikeService.getOnlyLikedBikesByUserId(userId);
	    return ResponseEntity.ok().body(likedBikes);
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
	public ResponseEntity<List<AddBikeDTO>> getBikesByUser(@RequestParam(required = false) Long userId) {
		List<AddBikeDTO> bikes = fevBikeService.getBikesByUser(userId);
		return ResponseEntity.ok().body(bikes);
	}

	@GetMapping("/getBikeDataBybikeId")
	public ResponseEntity<AddBikeDTO> getBikeById(@RequestParam Long bikeId) {
		// Call service method to retrieve bike by ID
		AddBikeDTO bikeDTO = fevBikeService.getBikesById(bikeId);

		if (bikeDTO != null) {
			return ResponseEntity.ok(bikeDTO);
		} else {
			return ResponseEntity.notFound().build();
		}
	}

	@GetMapping("/universalSearchOfBikes")
	public ResponseEntity<List<AddBikeDTO>> searchBikes(@RequestParam(required = false) String search,
			@RequestParam(required = false) Long userId) {

		List<AddBikeDTO> searchedBikes = fevBikeService.searchBikes(search, userId);

		return ResponseEntity.ok(searchedBikes);
	}

	@GetMapping("/filterBikes")
	public ResponseEntity<List<AddBikeDTO>> filterBikes(@RequestParam Long userId,
			@RequestParam(required = false) String brand, @RequestParam(required = false) String year,
			@RequestParam(required = false) String price, @RequestParam(required = false) String fuel,
			@RequestParam(required = false) String models, @RequestParam(required = false) String veriant,
			@RequestParam(required = false) String colour, @RequestParam(required = false) String noOfOwner,
			@RequestParam(required = false) String drivenKms) {

		List<AddBikeDTO> result = fevBikeService.filterBikes(brand, year, price, fuel, models, veriant, colour,
				noOfOwner, drivenKms, userId);
		return ResponseEntity.ok(result);
	}
}
