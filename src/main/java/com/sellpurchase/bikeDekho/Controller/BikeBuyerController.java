package com.sellpurchase.bikeDekho.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;
import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Service.BikeBuyerService;
import com.sellpurchase.bikeDekho.Service.LoginService;

@RestController
public class BikeBuyerController {

	@Autowired
	BikeBuyerService bikeBuyerService;
	
	@Autowired
	LoginService loginService;
	
	@PostMapping("/buyerRegister")
    public ResponseEntity<?> buyerRegister(@RequestBody BikeBuyer bikeBuyer) {
        if (bikeBuyer == null) {
            
            return ResponseEntity.badRequest().body("Buyer registration failed: Invalid request body.");
        }

        String email = bikeBuyer.getEmail();
        String password = bikeBuyer.getPassword();
        LoginModel login = new LoginModel();
        login.setEmail(email);
        login.setPassword(password);

        try {
            this.loginService.addBuyerLogin(login);
            this.bikeBuyerService.buyerRegister(bikeBuyer);
            
           
            bikeBuyer.setMessage("Buyer Registered Successfully !!!");
            bikeBuyer.setStatus(HttpStatus.OK);
            
            return ResponseEntity.ok(bikeBuyer);
        } catch (Exception e) {
            
            bikeBuyer.setMessage("Buyer registration failed.");
            bikeBuyer.setStatus(HttpStatus.INTERNAL_SERVER_ERROR);
            
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(bikeBuyer);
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
