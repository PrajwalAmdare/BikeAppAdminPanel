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
import com.sellpurchase.bikeDekho.Entities.VeriantMaster;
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
	
	
	@PostMapping("/addveriant")
	public ResponseEntity<?> addveriant(@RequestBody VeriantMaster veriantMaster) throws Exception {
		
		try {
			this.masterService.addveriant(veriantMaster);

			return ResponseEntity.ok("Veriant Save Successful !!!");
	    } catch (Exception e) {
	        return ResponseEntity.badRequest().body("Veriant failed To save.");
	    }

	}

	/*
	 * @GetMapping("/getAllVeriant") public List<VeriantMaster>
	 * getAllVeriant(VeriantMaster veriantMaster) { List<VeriantMaster> data =
	 * masterService.findAllVeriant(); return data; }
	 */
	@PostMapping("/deleteVeriant")
	public ResponseEntity<String> deleteVeriant(@RequestBody VeriantMaster veriantMaster) {
		int i = masterService.deleteVeriant(veriantMaster.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Deleted");
	}

	// get model according to brand
	
	@GetMapping("/getModelByBrand")
	public List<BrandMaster> getAllModel(@RequestParam("brand") String brand){
		List<BrandMaster> data = masterService.findAllModel(brand);
		return data;
	}
	
	@GetMapping("/getVariantByModel")
	public List<BrandMaster> getVariant(@RequestParam("model") String model){
		List<BrandMaster> data = masterService.findAllVeriant(model);
		return data;
	}
}
