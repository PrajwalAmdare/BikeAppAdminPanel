package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Service.FevBikeService;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class BikeService {
  @Autowired
  BikeRepo bikeSellerRepo;
  
  @Autowired
  FevBikeService fevBikeService;
  
  public AddBike findBikeById(Long id) {
    if (id == null || id.longValue() <= 0L)
      throw new IllegalArgumentException("Invalid product ID"); 
    Optional<AddBike> bickOptional = this.bikeSellerRepo.findById(id);
    return bickOptional.orElse(null);
  }
  
  public AddBike saveOrUpdateBike(AddBike bikeSeller) {
    return (AddBike)this.bikeSellerRepo.save(bikeSeller);
  }
  
  public List<AddBike> getAllBickSellerData() {
    return this.bikeSellerRepo.findAll();
  }
  
  public int deleteById(Long id) {
    return this.bikeSellerRepo.deleteByid(id);
  }
  
  public List<AddBike> findBickSellerDataByIdAPI(Long id) {
    return this.bikeSellerRepo.findByid(id);
  }
  
  public int getCount() {
    return this.bikeSellerRepo.countById();
  }
  
  public void savePasswordOfSeller(AddBike bikeSellerUser) {
    this.bikeSellerRepo.save(bikeSellerUser);
  }
  
  public List<AddBike> getAllSellerBikes() {
    return this.bikeSellerRepo.findAll();
  }
  
  public boolean existsBikeById(Long id) {
    return this.bikeSellerRepo.existsById(id);
  }
  
  public List<Map<String, Object>> getAllBikesData() {
    List<Object[]> results = this.bikeSellerRepo.findAllBikesWithImagesAndMobileNo();
    List<Map<String, Object>> bikesWithDetails = new ArrayList<>();
    for (Object[] row : results) {
      AddBike bike = (AddBike)row[0];
      String mobileNo = (String)row[1];
      if ("NO".equalsIgnoreCase(bike.getVidharbhaFlag())) {
        Map<String, Object> bikeData = new HashMap<>();
        bikeData.put("id", bike.getId());
        bikeData.put("brand", bike.getBrand());
        bikeData.put("models", bike.getModels());
        bikeData.put("location", bike.getLocation());
        bikeData.put("year", bike.getYear());
        bikeData.put("cityName", bike.getCityName());
        bikeData.put("price", bike.getPrice());
        bikeData.put("mobileNo", mobileNo);
        bikeData.put("bike1imageName", bike.getBike1imageName());
        bikeData.put("bike2imageName", bike.getBike2imageName());
        bikeData.put("bike3imageName", bike.getBike3imageName());
        bikeData.put("bike4imageName", bike.getBike4imageName());
        bikesWithDetails.add(bikeData);
      } 
    } 
    return bikesWithDetails;
  }
  
  public List<Map<String, Object>> getAllBikesDataShownInApp() {
    List<Object[]> results = this.bikeSellerRepo.findAllBikesWithImagesAndMobileNo();
    List<Map<String, Object>> bikesWithDetails = new ArrayList<>();
    for (Object[] row : results) {
      AddBike bike = (AddBike)row[0];
      String mobileNo = (String)row[1];
      if ("YES".equalsIgnoreCase(bike.getVidharbhaFlag())) {
        Map<String, Object> bikeData = new HashMap<>();
        bikeData.put("id", bike.getId());
        bikeData.put("brand", bike.getBrand());
        bikeData.put("models", bike.getModels());
        bikeData.put("location", bike.getLocation());
        bikeData.put("year", bike.getYear());
        bikeData.put("cityName", bike.getCityName());
        bikeData.put("price", bike.getPrice());
        bikeData.put("mobileNo", mobileNo);
        bikeData.put("bike1imageName", bike.getBike1imageName());
        bikeData.put("bike2imageName", bike.getBike2imageName());
        bikeData.put("bike3imageName", bike.getBike3imageName());
        bikeData.put("bike4imageName", bike.getBike4imageName());
        bikesWithDetails.add(bikeData);
      } 
    } 
    return bikesWithDetails;
  }
}