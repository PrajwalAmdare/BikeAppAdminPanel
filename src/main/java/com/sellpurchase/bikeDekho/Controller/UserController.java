package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.UserDTO;
import com.sellpurchase.bikeDekho.Dto.UserDataDTO;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.BikeSoldRepo;
import com.sellpurchase.bikeDekho.Repo.FevBikeRepo;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import com.sellpurchase.bikeDekho.Service.TollFreeNoService;
import com.sellpurchase.bikeDekho.Service.UserService;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class UserController {
  @Autowired
  UserService bikeBuyerService;
  
  @Autowired
  TollFreeNoService tollFreeNoService;
  
  @Autowired
  FevBikeService fevBikeService;
  
  @Autowired
  FevBikeRepo favoriteBikeRepo;
  
  @Autowired
  BikeSoldRepo bikeSoldRepo;
  
  @Autowired
  BikeRepo addBikeRepo;
  
  
  @GetMapping({"/getAllUserData"})
  public List<UserRegistration> getAllBrand(UserRegistration userRegistration) {
    List<UserRegistration> data = this.bikeBuyerService.findAllUserData();
    return data;
  }
  
  @GetMapping("/findAllRegistarUserData")
  public ResponseEntity<ApiResponse<List<UserDataDTO>>> getAllBuyers() {
      // Fetch all users
      List<UserRegistration> data = this.bikeBuyerService.getAllUsers();
      
      // Convert to UserDataDTO
      List<UserDataDTO> userDTOs = data.stream()
                                        .map(user -> new UserDataDTO(
                                            user.getId(), 
                                            user.getMobileNo(), 
                                            user.getCity(),
                                            user.getOtp(), 
                                            user.getCreatedAt()))  // Assuming createdAt is a field in UserRegistration
                                        .collect(Collectors.toList());
      
      // Create ApiResponse with success message
      ApiResponse<List<UserDataDTO>> response = new ApiResponse<>(
          HttpStatus.OK, 
          "Successfully fetched all users", 
          userDTOs
      );
      
      return ResponseEntity.ok().body(response);
  }


  
  @GetMapping({"/findAllUserData"})
  public ResponseEntity<Map<String, Object>> getAllBuyer(@RequestParam Long userId) {
    List<UserRegistration> data = this.bikeBuyerService.getAllUsersExceptByid(userId);
    List<UserDTO> userDTOs = (List<UserDTO>)data.stream().map(user -> new UserDTO(user.getId(), user.getMobileNo(), user.getOtp())).collect(Collectors.toList());
    Map<String, Object> response = new HashMap<>();
    response.put("UserData", userDTOs);
    return ResponseEntity.ok().body(response);
  }
  
  @GetMapping({"/getAllUserDataByUserId"})
  public ResponseEntity<Map<String, Object>> getAllUserDataByUserId(@RequestParam Long userId) {
    UserRegistration data = this.bikeBuyerService.getAllUserDataByUserId(userId);
    UserDTO userDTO = new UserDTO(data.getId(), data.getMobileNo(), data.getOtp());
    Map<String, Object> response = new HashMap<>();
    response.put("UserData", userDTO);
    return ResponseEntity.ok().body(response);
  }
  
  @PostMapping({"/deleteBuyer"})
  public ResponseEntity<ApiResponse<String>> deleteBuyer(@RequestParam Long userId) {
      try {
    	  UserRegistration user = bikeBuyerService.findById(userId);
    	// First delete related entities
    	    favoriteBikeRepo.deleteAll(user.getFavoriteBikes());
    	    bikeSoldRepo.deleteAll(user.getSoldBikes());
    	    addBikeRepo.deleteAll(user.getBikes());
    	  bikeBuyerService.deleteBuyer(userId);
          return ResponseEntity.ok(new ApiResponse<>(HttpStatus.OK, "Buyer deleted successfully", null));
      } catch (Exception e) {
          return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                  .body(new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR, "Error deleting buyer: " + e.getMessage(), null));
      }
  }

}
