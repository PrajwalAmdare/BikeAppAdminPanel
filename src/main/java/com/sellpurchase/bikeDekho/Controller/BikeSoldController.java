package com.sellpurchase.bikeDekho.Controller;


import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.BikeSold;
import com.sellpurchase.bikeDekho.Service.BikeSoldService;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class BikeSoldController {
  @Autowired
  BikeSoldService bikeSoldService;
  
  @PostMapping({"/addToBikeSold"})
  public ResponseEntity<ApiResponse<AddBikeDTO>> addToBikeSold(
          @RequestParam(required = false) Long userId,
          @RequestParam Long bikeId,
          @RequestParam String soldPlatform,
          @RequestParam(required = false) String finalAmount) {
      try {
          String successMessage;
          AddBikeDTO bikeDTO = this.bikeSoldService.addToBikeSold(userId, bikeId, soldPlatform, finalAmount);

          if ("Right Choice".equals(soldPlatform)) {
              successMessage = "Bike Sold By Right Choice";
          } else if ("Others".equals(soldPlatform)) {
              successMessage = "Bike Sold By Others";
          } else {
              successMessage = "Bike Sold By User";
          }

          ApiResponse<AddBikeDTO> response = new ApiResponse<>("success", successMessage, bikeDTO);
          return ResponseEntity.ok(response);

      } catch (Exception e) {
          ApiResponse<AddBikeDTO> response = new ApiResponse<>("error", "Failed to sell Bike: " + e.getMessage(), null);
          return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
      }
  }

  
  @GetMapping({"/getAllBikePurchasedData"})
  public ResponseEntity<Map<String, Object>> getAllBikePurchasedData(@RequestParam(required = false) Long userId) {
    List<AddBike> bikes = this.bikeSoldService.getAllBikeDetailsPurchasedByUser(userId);
    Map<String, Object> response = new HashMap<>();
    response.put("bikesData", bikes);
    return ResponseEntity.ok().body(response);
  }
  
  @GetMapping({"/getAllBikeSoldData"})
  public ResponseEntity<Map<String, Object>> getAllBikeSoldData(@RequestParam(required = false) Long userId) {
    String statusOfBike = "Unavailable";
    List<AddBikeDTO> bikesData = this.bikeSoldService.getAllBikeSoldData(userId, statusOfBike);
    Map<String, Object> response = new HashMap<>();
    response.put("bikesData", bikesData);
    return ResponseEntity.ok().body(response);
  }
  
  @PostMapping({"/deleteBikeSoldDataByid"})
  @ResponseBody
  public ResponseEntity<String> deleteBikeSoldDataByid(@RequestBody BikeSold bikeSold) {
    int i = this.bikeSoldService.deleteById(bikeSold.getId());
    if (i > 0)
      return ResponseEntity.ok("Data Deleted Successfully!!"); 
    return ResponseEntity.badRequest().body("Data Not Found");
  }
}
