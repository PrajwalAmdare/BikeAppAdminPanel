package com.sellpurchase.bikeDekho.Controller;


import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.BikeWithFavoriteStatus;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Repo.UserRepo;
import com.sellpurchase.bikeDekho.Service.BikeService;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.UserService;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;


@RestController
public class FevBikeController {
	
	
	
	@Autowired
	FevBikeService fevBikeService;
	
	
	
    @PostMapping("/LikeBike")
    public ResponseEntity<ApiResponse<String>> addFavoriteBike(
            @RequestParam Long userId,
            @RequestParam Long bikeId) {

        ApiResponse<String> response;

        try {
        	fevBikeService.addFavoriteBike(userId, bikeId);
            response = new ApiResponse<>(HttpStatus.OK, "Bike added to favorites successfully", null);
            return ResponseEntity.ok().body(response);
        } catch (Exception e) {
            response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to add bike to favorites", null);
            return ResponseEntity.status(response.getStatus()).body(response);
        }
    }


    
    @GetMapping("/getFavoriteBikesByBuyerId")
    public ResponseEntity<List<AddBikeDTO>> getAllBikesWithLikeStatus(@RequestParam(name = "userId") Long userId) {
        List<AddBikeDTO> bikesWithStatus = fevBikeService.getFavoriteBikesByBuyerId(userId);
        return ResponseEntity.ok().body(bikesWithStatus);
    }
    

    // Endpoint to remove a bike from favorites (dislike)
    @PostMapping("/DislikeBike")
    public ResponseEntity<ApiResponse<String>> removeFavoriteBike(
            @RequestParam(name = "userId") Long userId,
            @RequestParam(name = "bikeId") Long bikeId) {

        ApiResponse<String> response;

        try {
        	fevBikeService.removeFavoriteBike(userId, bikeId);
            response = new ApiResponse<>(HttpStatus.OK, "Bike removed from favorites successfully", null);
            return ResponseEntity.ok().body(response);
        } catch (Exception e) {
            response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to remove bike from favorites", null);
            return ResponseEntity.status(response.getStatus()).body(response);
        }
    }
	
	
	
	
	
	
	
	/*@Autowired
    BikeSellerService bikeSellerService;

    @Autowired
    BikeBuyerService bikeBuyerService;*/
	/*
	 * @Autowired BikeService bikeService;
	 */
    
   /* @Autowired
    BikeBuyerRepo buyerRepository;*/
    
	/*
	 * @Autowired FavouriteBikeRepo favouriteBikeRepo;
	 */
    
    
   /* @PostMapping("/LikeBike")
    public ResponseEntity<ApiResponse<String>> addToFavorites(@RequestParam Long buyerId, @RequestParam Long sellerId) {
        String response = bikeService.addBikeToFavorites(buyerId, sellerId);
        ApiResponse<String> apiResponse = new ApiResponse<>(HttpStatus.OK, response, null);
        return ResponseEntity.ok(apiResponse);
    }
    
    @GetMapping("/getFavoriteBikesByBuyerId")
    public ResponseEntity<List<Addbike>> getFavoriteSellers(@RequestParam Long buyerId) {

        List<BikeWithFavoriteStatus> bikesWithStatus = bikeService.getAllSellersWithFavoriteStatus(buyerId);

        // Filter out the sellers whose bikes are marked as favorites
        Set<Long> favoriteSellerIds = new HashSet<>();
        for (BikeWithFavoriteStatus bike : bikesWithStatus) {
            if (bike.isFavoriteStatus()) {
                favoriteSellerIds.add(bike.getSeller().getId());
            }
        }

        // Fetch details of the favorite sellers
        List<Addbike> favoriteSellers = new ArrayList<>();
        for (Long sellerId : favoriteSellerIds) {
        	List<Addbike> seller = bikeSellerService.findBickSellerDataByIdAPI(sellerId);
            if (seller != null) {
                favoriteSellers.add(seller.get(0));
            }
        }

        return ResponseEntity.ok(favoriteSellers);
    }

    
    @PostMapping("/DislikeBike")
    public ResponseEntity<ApiResponse<String>> removeFromFavorites(@RequestParam Long buyerId, @RequestParam Long sellerId) {
        String response = bikeService.removeBikeFromFavorites(buyerId, sellerId);
        ApiResponse<String> apiResponse = new ApiResponse<>(HttpStatus.OK, response, null);
        return ResponseEntity.ok(apiResponse);
    }
    
*/
}
