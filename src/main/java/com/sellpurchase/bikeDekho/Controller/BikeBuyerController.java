package com.sellpurchase.bikeDekho.Controller;


import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;

import com.sellpurchase.bikeDekho.Service.BikeBuyerService;

@Controller
public class BikeBuyerController {

	@Autowired
	BikeBuyerService bikeBuyerService;
	
	@PostMapping("/buyerRegister")
	public ResponseEntity<?> buyerRegister(@RequestBody BikeBuyer bikeBuyer) {
	    try {
	        this.bikeBuyerService.buyerRegister(bikeBuyer);
	        return ResponseEntity.ok("Buyer Registered Successful !!!");
	    } catch (Exception e) {
	        return ResponseEntity.badRequest().body("Buyer  failed To register.");
	    }
	}
	
	
    @GetMapping("/findAllBuyersData")
    @ResponseBody
    public List<BikeBuyer> getAllBrand(BikeBuyer bikeBuyer) {
		List<BikeBuyer> data = bikeBuyerService.findAllBuyers();
		return data;
	}
	
	
	
	@PostMapping("/deleteBuyer")
	public ResponseEntity<String> deleteBuyer(@RequestBody BikeBuyer bikeBuyer) {
		int i = bikeBuyerService.deleteBuyer(bikeBuyer.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}
	
	/*
	 * @PostMapping("/updateRegisteredBuyer/{id}")
	 * 
	 * @ResponseBody public ResponseEntity<?> updateRegisteredBuyer(@PathVariable
	 * Long id, @RequestBody Map<String, String> formData) {
	 * System.out.println("id:"+id); try {
	 * 
	 * BikeBuyer bikeBuyer = bikeBuyerService.findById(id);
	 * bikeBuyer.setAddress(formData.get(""));
	 * bikeBuyer.setDateOfBirth(formData.get(""));
	 * bikeBuyer.setEmail(formData.get(""));
	 * bikeBuyer.setFullName(formData.get(""));
	 * bikeBuyer.setMobileNo(formData.get(""));
	 * bikeBuyerService.updateRegisteredBuyer(bikeBuyer);
	 * 
	 * 
	 * return ResponseEntity.ok("updatted.."); } catch (Exception e) { return
	 * ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).
	 * body("Failed to update: " + e.getMessage()); } }
	 */
}
