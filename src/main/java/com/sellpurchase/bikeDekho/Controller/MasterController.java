package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.BrandMaster;
import com.sellpurchase.bikeDekho.Entities.ModelMaster;
import com.sellpurchase.bikeDekho.Service.MasterService;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MasterController {
  @Autowired
  MasterService masterService;
  
  @PostMapping({"/addbrand"})
  public ResponseEntity<?> addBrand(@RequestBody BrandMaster brandMaster) {
    try {
      this.masterService.addBrand(brandMaster);
      return ResponseEntity.ok("Brand Data Save Successful !!!");
    } catch (Exception e) {
      return ResponseEntity.badRequest().body("Brand Data failed To save.");
    } 
  }
  
  @GetMapping({"/getAllBrand"})
  public ResponseEntity<ApiResponse<List<BrandMaster>>> getAllBrand() {
      try {
          List<BrandMaster> data = this.masterService.findAllBrand();
          ApiResponse<List<BrandMaster>> response = new ApiResponse<>("success", "Brands fetched successfully", data);
          return ResponseEntity.ok(response);  // HTTP 200 OK
      } catch (Exception e) {
          ApiResponse<List<BrandMaster>> response = new ApiResponse<>("error", "Failed to fetch brands", null);
          return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);  // HTTP 500
      }
  }

  
  @GetMapping({"/getAllModel"})
  public ResponseEntity<ApiResponse<List<ModelMaster>>> getAllModel() {
      try {
          List<ModelMaster> data = this.masterService.getAllModelMasterData();
          ApiResponse<List<ModelMaster>> response = new ApiResponse<>("success", "Models fetched successfully", data);
          return ResponseEntity.ok(response);  // HTTP 200
      } catch (Exception e) {
          ApiResponse<List<ModelMaster>> response = new ApiResponse<>("error", "Failed to fetch model data", null);
          return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);  // HTTP 500
      }
  }

  
  @PostMapping({"/deleteBrand"})
  public ResponseEntity<String> deleteBrand(@RequestBody BrandMaster brandMaster) {
    int i = this.masterService.deleteBrand(brandMaster.getId());
    if (i > 0)
      return ResponseEntity.ok("Data Deleted Successfully!!"); 
    return ResponseEntity.badRequest().body("Data Not Found");
  }
  
  @PostMapping({"/deleteModelByid"})
  public ResponseEntity<String> deleteModelByid(@RequestBody ModelMaster modelMaster) {
    int i = this.masterService.deleteModel(modelMaster.getId());
    if (i > 0)
      return ResponseEntity.ok("Data Deleted Successfully!!"); 
    return ResponseEntity.badRequest().body("Data Not Found");
  }
  
  @GetMapping({"/getBrandByFuelType"})
  public Map<String, List<String>> getBrandByFuelType(@RequestParam("fuelType") String fuelType) {
    List<String> list = this.masterService.getBrandByFuelType(fuelType);
    Map<String, List<String>> response = new HashMap<>();
    response.put("allBrands", list);
    return response;
  }
  
  @PostMapping({"saveModel"})
  public ResponseEntity<?> saveModelMaster(@RequestBody ModelMaster modelMaster) {
    try {
      this.masterService.saveModelMaster(modelMaster);
      return ResponseEntity.ok("Model Data Save Successful !!!");
    } catch (Exception e) {
      return ResponseEntity.badRequest().body("Model Data failed To save.");
    } 
  }
  
  @GetMapping({"getAllModelMasterData"})
  public List<ModelMaster> getAllModelMasterData() {
    return this.masterService.getAllModelMasterData();
  }
  
  @GetMapping({"/getModelByBrand"})
  public Map<String, List<String>> getModelByBrand(@RequestParam("brand") String brand) {
    List<String> models = this.masterService.getModelByBrand(brand);
    Map<String, List<String>> response = new HashMap<>();
    response.put("allModel", models);
    return response;
  }
  
  @GetMapping({"/getVariantByModel"})
  public Map<String, List<ModelMaster>> getVariantByModel(@RequestParam("model") String model) {
    List<ModelMaster> variants = this.masterService.getVariantByModel(model);
    Map<String, List<ModelMaster>> response = new HashMap<>();
    response.put("allVariant", variants);
    return response;
  }
} 