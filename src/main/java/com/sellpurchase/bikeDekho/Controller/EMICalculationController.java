package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Service.EMICalculationService;
import com.sellpurchase.bikeDekho.Service.EMICalculationService.EMIResult;

@RestController
public class EMICalculationController {

	 @Autowired
	    private EMICalculationService emiCalculationService;

	 @PostMapping("/computeFlatEMI")
	    public ResponseEntity<?> computeFlatEMI(
	            @RequestParam double principal,
	            @RequestParam double annualRate,
	            @RequestParam int termMonths,
	            @RequestParam double downPayment
	    ) {
	        if (downPayment > principal) {
	            return new ResponseEntity<>("Down Payment cannot be greater than the Principal amount.", HttpStatus.BAD_REQUEST);
	        }
	        
	        EMIResult result = emiCalculationService.computeFlatEMI(
	                principal,
	                annualRate,
	                termMonths,
	                downPayment
	        );
	        
	        return new ResponseEntity<>(result, HttpStatus.OK);
	    }

	    public static class EMIRequest {
	        private double principal;
	        private double annualRate;
	        private int termMonths;
	        private double downPayment;

	        // Getters and Setters
	        public double getPrincipal() {
	            return principal;
	        }

	        public void setPrincipal(double principal) {
	            this.principal = principal;
	        }

	        public double getAnnualRate() {
	            return annualRate;
	        }

	        public void setAnnualRate(double annualRate) {
	            this.annualRate = annualRate;
	        }

	        public int getTermMonths() {
	            return termMonths;
	        }

	        public void setTermMonths(int termMonths) {
	            this.termMonths = termMonths;
	        }

	        public double getDownPayment() {
	            return downPayment;
	        }

	        public void setDownPayment(double downPayment) {
	            this.downPayment = downPayment;
	        }
	    }
	}