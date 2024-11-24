package com.sellpurchase.bikeDekho.Controller;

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

import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.BrandResponse;
import com.sellpurchase.bikeDekho.Entities.BrandMaster;
import com.sellpurchase.bikeDekho.Entities.ModelMaster;
import com.sellpurchase.bikeDekho.Service.MasterService;

@RestController
public class MasterController {
	
	@Autowired
	MasterService masterService;
	
	@PostMapping("/addbrand")
	public ResponseEntity<?> addBrand(@RequestBody BrandMaster brandMaster) {
	    try {
	        this.masterService.addBrand(brandMaster);
	        return ResponseEntity.ok("Brand Data Save Successful !!!");
	    } catch (Exception e) {
	        return ResponseEntity.badRequest().body("Brand Data failed To save.");
	    }
	}

	@GetMapping("/getAllBrand")
	public ResponseEntity<ApiResponse<List<BrandMaster>>> getAllBrand() {
	    try {
	        List<BrandMaster> data = masterService.findAllBrand();
	        ApiResponse<List<BrandMaster>> response = new ApiResponse<>(
	            HttpStatus.OK, 
	            "Brands fetched successfully", 
	            data
	        );
	        return new ResponseEntity<>(response, HttpStatus.OK);
	    } catch (Exception e) {
	        ApiResponse<List<BrandMaster>> response = new ApiResponse<>(
	            HttpStatus.INTERNAL_SERVER_ERROR, 
	            "Failed to fetch brands", 
	            null
	        );
	        return new ResponseEntity<>(response, HttpStatus.INTERNAL_SERVER_ERROR);
	    }
	}


	@GetMapping("/getAllModel")
	public ResponseEntity<ApiResponse<List<ModelMaster>>> getAllModel() {
	    try {
	        List<ModelMaster> data = masterService.getAllModelMasterData();
	        ApiResponse<List<ModelMaster>> response = new ApiResponse<>(
	        		 HttpStatus.OK, 
	 	            "Models fetched successfully", 
	 	            data
	        		 );
	        return new ResponseEntity<>(response, HttpStatus.OK);
	    } catch (Exception e) {
	        ApiResponse<List<ModelMaster>> response = new ApiResponse<>(
	            HttpStatus.INTERNAL_SERVER_ERROR,
	            "Failed to fetch model data",
	            null
	        );
	        return new ResponseEntity<>(response, HttpStatus.INTERNAL_SERVER_ERROR);
	    }
	}



	@PostMapping("/deleteBrand")
	public ResponseEntity<String> deleteBrand(@RequestBody BrandMaster brandMaster) {
		int i = masterService.deleteBrand(brandMaster.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}
	
	@GetMapping("/getBrandByFuelType")
	public  Map<String, List<String>> getBrandByFuelType(@RequestParam("fuelType") String fuelType){
		List<String> list = masterService.getBrandByFuelType(fuelType);
		Map<String, List<String>> response = new HashMap<>();
	    response.put("allBrands", list);
	    return response;
	}
	 
	// save model
	
	@PostMapping("saveModel")
	public ResponseEntity<?> saveModelMaster(@RequestBody ModelMaster modelMaster){
		 try {
		        this.masterService.saveModelMaster(modelMaster);
		        return ResponseEntity.ok("Model Data Save Successful !!!");
		    } catch (Exception e) {
		        return ResponseEntity.badRequest().body("Model Data failed To save.");
		    }
	}
	
	
	
	@GetMapping("getAllModelMasterData")
	public List<ModelMaster> getAllModelMasterData(){
		return masterService.getAllModelMasterData();
	}
	
	
	// Controller method to get models by brand
	@GetMapping("/getModelByBrand")
	public Map<String, List<String>> getModelByBrand(@RequestParam("brand") String brand) {
	    List<String> models = masterService.getModelByBrand(brand);
	    Map<String, List<String>> response = new HashMap<>();
	    response.put("allModel", models);
	    return response;
	}

	@GetMapping("/getVariantByModel")
    public Map<String, List<ModelMaster>> getVariantByModel(@RequestParam("model") String model) {
        List<ModelMaster> variants = masterService.getVariantByModel(model);
        Map<String, List<ModelMaster>> response = new HashMap<>();
        response.put("allVariant", variants);
        return response;
    }


	
	/*
	 * // get model according to brand
	 * 
	 * @GetMapping("/getModelByBrand") public List<BrandMaster>
	 * getAllModel(@RequestParam("brand") String brand){ List<BrandMaster> data =
	 * masterService.findAllModel(brand); return data; }
	 * 
	 * @GetMapping("/getVariantByModel") public List<BrandMaster>
	 * getVariant(@RequestParam("model") String model){ List<BrandMaster> data =
	 * masterService.findAllVeriant(model); return data; }
	 */
		

	
}
 