package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.BikeSold;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.BikeSoldRepo;
import com.sellpurchase.bikeDekho.Repo.UserRepo;
import com.sellpurchase.bikeDekho.Service.BikeService;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class BikeSoldService {
  @Autowired
  BikeSoldRepo bikeSoldRepo;
  
  @Autowired
  UserRepo userRepo;
  
  @Autowired
  BikeRepo bikeRepo;
  
  @Autowired
  BikeService bikeSellerService;
  
  public BikeSold findBikeSoldById(Long id) {
    if (id == null || id.longValue() <= 0L)
      throw new IllegalArgumentException("Invalid product ID"); 
    Optional<BikeSold> bickOptional = this.bikeSoldRepo.findById(id);
    return bickOptional.orElse(null);
  }
  
  public List<BikeSold> getAllBickSoldData() {
    return this.bikeSoldRepo.findAll();
  }
  
  public int deleteById(Long id) {
    return this.bikeSoldRepo.deleteByid(id);
  }
  
  public AddBikeDTO addToBikeSold(Long userId, Long bikeId, String soldPlatform, String finalAmount) throws Exception {
    AddBike bike = (AddBike)this.bikeRepo.findById(bikeId).orElseThrow(() -> new Exception("Bike not found"));
    if ("Available".equals(bike.getStatusOfBike())) {
      bike.setStatusOfBike("Unavailable");
      bike.setSoldPlatform(soldPlatform);
      if ("Right Choice".equals(soldPlatform)) {
        bike.setBuyerId(userId);
        bike.setFinalAmount(finalAmount);
      } else if (!"Others".equals(soldPlatform)) {
        bike.setBuyerId(userId);
        bike.setFinalAmount(finalAmount);
      } 
      AddBike savedBike = this.bikeSellerService.saveOrUpdateBike(bike);
      return new AddBikeDTO(savedBike, false);
    } 
    throw new Exception("Bike is not available for sale");
  }
  
  public List<AddBike> getAllBikeDetailsPurchasedByUser(Long userId) {
    List<BikeSold> bikeData = this.bikeSoldRepo.findByUserRegistrationId(userId);
    List<AddBike> bikeDetails = new ArrayList<>();
    if (bikeData != null && !bikeData.isEmpty())
      for (BikeSold bikeSold : bikeData) {
        Long bikeId = bikeSold.getAddBike().getId();
        List<AddBike> addBikes = this.bikeRepo.findByid(bikeId);
        if (addBikes != null && !addBikes.isEmpty())
          bikeDetails.addAll(addBikes); 
      }  
    return bikeDetails;
  }
  
  public List<AddBikeDTO> getAllBikeSoldData(Long userId, String statusOfBike) {
    List<AddBike> bikes = this.bikeRepo.findByUserIdAndStatusOfBike(userId, statusOfBike);
    return (List<AddBikeDTO>)bikes.stream().map(bike -> new AddBikeDTO(bike, false))
      .collect(Collectors.toList());
  }
}
