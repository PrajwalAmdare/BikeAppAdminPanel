package com.sellpurchase.bikeDekho.Controller;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.BikeWithFavoriteStatus;
import com.sellpurchase.bikeDekho.Service.BikeBuyerService;
import com.sellpurchase.bikeDekho.Service.BikeSellerService;
import com.sellpurchase.bikeDekho.Service.BikeService;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;


@RestController
public class BikeController {
	
	@Autowired
    BikeSellerService bikeSellerService;

    @Autowired
    BikeBuyerService bikeBuyerService;
    
    @Autowired
    private BikeService bikeService;
    
    
    
    @PostMapping("/LikeBike")
    public ResponseEntity<ApiResponse<String>> addToFavorites(@RequestParam Long buyerId, @RequestParam Long sellerId) {
        String response = bikeService.addBikeToFavorites(buyerId, sellerId);
        ApiResponse<String> apiResponse = new ApiResponse<>(HttpStatus.OK, response, null);
        return ResponseEntity.ok(apiResponse);
    }

    
    
    @GetMapping("/getAllBikesWithFavoriteStatus")
    public ResponseEntity<List<BikeWithFavoriteStatus>> getAllSellersWithFavoriteStatus(@RequestParam Long buyerId) {
        List<BikeWithFavoriteStatus> sellersWithStatus = bikeService.getAllSellersWithFavoriteStatus(buyerId);
        return ResponseEntity.ok(sellersWithStatus);
    }
    
    @PostMapping("/DislikeBike")
    public ResponseEntity<ApiResponse<String>> removeFromFavorites(@RequestParam Long buyerId, @RequestParam Long sellerId) {
        String response = bikeService.removeBikeFromFavorites(buyerId, sellerId);
        ApiResponse<String> apiResponse = new ApiResponse<>(HttpStatus.OK, response, null);
        return ResponseEntity.ok(apiResponse);
    }
    

}
