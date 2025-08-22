
package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import java.util.Collections;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.FevBikeDTO;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.StateDistrictsService;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class FevBikeController {
  @Autowired
  FevBikeService fevBikeService;
  
  @Autowired
  StateDistrictsService stateDistrictsService;
  
  @PostMapping({"/AddToFevByuserIdBikeId"})
  public ResponseEntity<ApiResponse<String>> addFavoriteBike(@RequestParam Long userId, @RequestParam Long bikeId) {
      try {
          this.fevBikeService.addFavoriteBike(userId, bikeId);
          ApiResponse<String> response = new ApiResponse<>("success", "Bike added to favorites successfully", null);
          return ResponseEntity.ok(response);  // HTTP 200 OK
      } catch (Exception e) {
          ApiResponse<String> response = new ApiResponse<>("error", "Failed to add bike to favorites: " + e.getMessage(), null);
          return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);  // HTTP 500
      }
  }

  
  @GetMapping({"/getFavoriteBikesByUserId"})
  public ResponseEntity<Map<String, Object>> getFavoriteBikesByUserId(@RequestParam Long userId, @RequestParam(required = false) String cityName) {
    Map<String, Object> response = new HashMap<>();
    try {
      List<FevBikeDTO> favoriteBikes = this.fevBikeService.getFavoriteBikesByBuyerId(userId, cityName);
      response.put("bikesData", favoriteBikes);
      return ResponseEntity.ok().body(response);
    } catch (Exception e) {
      e.printStackTrace();
      response.put("error", "An error occurred while fetching favorite bikes");
      return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
    } 
  }
  
  @GetMapping({"/getOnlyLikedBikesByUserId"})
  public ResponseEntity<Map<String, Object>> getOnlyLikedBikesByUserId(@RequestParam Long userId) {
    List<AddBikeDTO> likedBikes = this.fevBikeService.getOnlyLikedBikesByUserId(userId);
    Map<String, Object> response = new HashMap<>();
    response.put("bikesData", likedBikes);
    return ResponseEntity.ok().body(response);
  }
  
  @PostMapping({"/DislikeBikeByuserIdbikeId"})
  public ResponseEntity<ApiResponse<String>> removeFavoriteBike(@RequestParam Long userId, @RequestParam Long bikeId) {
      try {
          this.fevBikeService.removeFavoriteBike(userId, bikeId);
          ApiResponse<String> response = new ApiResponse<>("success", "Bike removed from favorites successfully", null);
          return ResponseEntity.ok(response);  // HTTP 200 OK
      } catch (Exception e) {
          ApiResponse<String> response = new ApiResponse<>("error", "Failed to remove bike from favorites: " + e.getMessage(), null);
          return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);  // HTTP 500
      }
  }

  
  @GetMapping({"/getAllAddedBikeByUserId"})
  public ResponseEntity<Map<String, Object>> getBikesByUser(@RequestParam(required = false) Long userId) {
    String statusOfBike = "Available";
    List<AddBikeDTO> bikes = this.fevBikeService.getBikesByUser(userId, statusOfBike);
    if (bikes != null && !bikes.isEmpty())
      for (AddBikeDTO bike : bikes) {
        Integer stateId = this.stateDistrictsService.getStateIdByStateName(bike.getState());
        if (stateId != null) {
          bike.setStateId(stateId.intValue());
          continue;
        } 
        bike.setStateId(-1);
      }  
    Map<String, Object> response = new HashMap<>();
    response.put("bikesData", bikes);
    return ResponseEntity.ok().body(response);
  }
  
  @GetMapping({"/getBikeDataBybikeId"})
  public ResponseEntity<Map<String, Object>> getBikeById(@RequestParam Long bikeId) {
    AddBikeDTO bikeDTO = this.fevBikeService.getBikesById(bikeId);
    if (bikeDTO != null) {
      Integer stateId = this.stateDistrictsService.getStateIdByStateName(bikeDTO.getState());
      if (stateId != null)
        bikeDTO.setStateId(stateId.intValue()); 
      Map<String, Object> response = new HashMap<>();
      response.put("bikeData", bikeDTO);
      return ResponseEntity.ok().body(response);
    } 
    Map<String,Object> data = new HashMap<String, Object>();
    data.put("message", "Bike not found");
    return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Collections.singletonMap("message", "Bike not found"));
  }
  
  @GetMapping({"/universalSearchOfBikes"})
  public ResponseEntity<Map<String, Object>> searchBikes(@RequestParam(required = false) String search, @RequestParam(required = false) Long userId, @RequestParam(required = false) String cityName) {
    List<AddBikeDTO> searchedBikes = this.fevBikeService.searchBikes(search, userId, cityName);
    Map<String, Object> response = new HashMap<>();
    response.put("bikesData", searchedBikes);
    return ResponseEntity.ok(response);
  }
  
  @GetMapping({"/filterBikes"})
  public ResponseEntity<Map<String, Object>> filterBikes(@RequestParam Long userId, @RequestParam(required = false) String brand, @RequestParam(required = false) String fuel, @RequestParam(required = false) String models, @RequestParam(required = false) String variant, @RequestParam(required = false) String colour, @RequestParam(required = false) String noOfOwner, @RequestParam(required = false) Integer minYear, @RequestParam(required = false) Integer maxYear, @RequestParam(required = false) Double minPrice, @RequestParam(required = false) Double maxPrice, @RequestParam(required = false) Integer minDrivenKms, @RequestParam(required = false) Integer maxDrivenKms, @RequestParam(required = false) String cityName) {
    List<AddBikeDTO> result = this.fevBikeService.filterBikes(brand, fuel, models, variant, colour, noOfOwner, minYear, maxYear, minPrice, maxPrice, minDrivenKms, maxDrivenKms, userId, cityName);
    Map<String, Object> response = new HashMap<>();
    response.put("bikesData", result);
    return ResponseEntity.ok(response);
  }
}