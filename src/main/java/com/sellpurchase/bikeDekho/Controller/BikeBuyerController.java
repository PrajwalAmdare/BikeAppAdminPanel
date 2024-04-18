package com.sellpurchase.bikeDekho.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;
import com.sellpurchase.bikeDekho.Service.BikeBuyerService;

@RestController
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
	public List<BikeBuyer> getAllBuyer(BikeBuyer bikeBuyer) {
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
	
}
