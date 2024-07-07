package com.sellpurchase.bikeDekho.Controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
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
	public List<BrandMaster> getAllBrand(BrandMaster brandMaster) {
		List<BrandMaster> data = masterService.findAllBrand();
		return data;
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
	public List<BrandMaster> getBrandByFuelType(@RequestParam("fuelType") String fuelType){
		List<BrandMaster> list = masterService.getBrandByFuelType(fuelType);
		return list;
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
 