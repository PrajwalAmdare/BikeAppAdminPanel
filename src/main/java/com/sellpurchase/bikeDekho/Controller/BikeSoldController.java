package com.sellpurchase.bikeDekho.Controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.BikeSoldDataResponse;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.BikeSold;
import com.sellpurchase.bikeDekho.Service.BikeSoldService;

@Controller
public class BikeSoldController {

	@Autowired
	BikeSoldService bikeSoldService;
	
	// save bike purchase/sold data
	
	@PostMapping("/addToBikeSold")
	public ResponseEntity<ApiResponse<AddBikeDTO>> addToBikeSold(@RequestParam(required = false) Long userId, @RequestParam Long bikeId,
	                                                            @RequestParam String soldPlatform, @RequestParam(required = false) String finalAmount) {

	    ApiResponse<AddBikeDTO> response;

	    try {
	        AddBikeDTO bikeDTO = bikeSoldService.addToBikeSold(userId, bikeId, soldPlatform, finalAmount);

	        String successMessage;
	        if ("Right Choice".equals(soldPlatform)) {
	            successMessage = "Bike Sold By Right Choice";
	        } else if ("Others".equals(soldPlatform)) {
	            successMessage = "Bike Sold By Others";
	        } else {
	            successMessage = "Bike Sold By User";
	        }

	        response = new ApiResponse<>(HttpStatus.OK, successMessage, bikeDTO);
	        return ResponseEntity.ok().body(response);
	    } catch (Exception e) {
	        response = new ApiResponse<>(HttpStatus.INTERNAL_SERVER_ERROR,
	                "Failed to sell Bike: " + e.getMessage(), null);
	        return ResponseEntity.status(response.getStatus()).body(response);
	    }
	}


	
	 @GetMapping("/getAllBikePurchasedData")
	    public  ResponseEntity<Map<String, Object>> getAllBikePurchasedData(@RequestParam(required = false) Long userId) {
	        List<AddBike> bikes = bikeSoldService.getAllBikeDetailsPurchasedByUser(userId);
	        Map<String, Object> response = new HashMap<>();
	        response.put("bikesData", bikes);
	        return ResponseEntity.ok().body(response);
	    }
	
	 
	 
	 @GetMapping("/getAllBikeSoldData")
	 public ResponseEntity<Map<String, Object>> getAllBikeSoldData(@RequestParam(required = false) Long userId) {
	     String statusOfBike = "Unavailable";
	     List<AddBikeDTO> bikesData = bikeSoldService.getAllBikeSoldData(userId, statusOfBike);
	     Map<String, Object> response = new HashMap<>();
		    response.put("bikesData", bikesData);
		    
		    return ResponseEntity.ok().body(response);
	 }
	 
	


	// SAVE OR UPDATE seller DATA
	/*
	 * @PostMapping("/saveORupdateBikeSoldData") public ResponseEntity<String>
	 * saveORupdateBikeSoldData(@RequestParam(name = "id", required = false)
	 * Optional<Long> id,
	 * 
	 * @RequestParam(name = "buyerName", required = false) String buyerName,
	 * 
	 * @RequestParam(name = "sellerName", required = false) String sellerName,
	 * 
	 * @RequestParam(name = "buyersDob", required = false) String buyersDob,
	 * 
	 * @RequestParam(name = "buyersEmail", required = false) String buyersEmail,
	 * 
	 * @RequestParam(name = "buyersMobileNo", required = false) String
	 * buyersMobileNo,
	 * 
	 * @RequestParam(name = "buyersAddres", required = false) String buyersAddres,
	 * 
	 * @RequestParam(name = "sellerDob", required = false) String sellerDob,
	 * 
	 * @RequestParam(name = "sellerEmail", required = false) String sellerEmail,
	 * 
	 * @RequestParam(name = "sellerMobileNo", required = false) String
	 * sellerMobileNo,
	 * 
	 * @RequestParam(name = "sellerAddress", required = false) String sellerAddress,
	 * 
	 * @RequestParam(name = "brand", required = false) String brand,
	 * 
	 * @RequestParam(name = "variant", required = false) String variant,
	 * 
	 * @RequestParam(name = "vehiclePrice", required = false) String vehiclePrice,
	 * 
	 * @RequestParam(name = "dateOfBikeSold", required = false) String
	 * dateOfBikeSold,
	 * 
	 * @RequestParam(name = "status", required = false) String status,
	 * 
	 * @RequestParam(name = "bikeimage", required = false) MultipartFile
	 * bikeimage,Model mod) throws IOException {
	 * 
	 * if (id.isPresent() && id.get() > 0) { try {
	 * 
	 * BikeSold OldID = bikeSoldService.findBikeSoldById(id.get()); if (OldID ==
	 * null) { return ResponseEntity.badRequest().body("Bike not found"); }
	 * setBikeDetails(OldID,buyerName,sellerName,buyersDob,buyersEmail,
	 * buyersMobileNo,buyersAddres,sellerDob,sellerEmail,
	 * sellerMobileNo,sellerAddress,brand,variant,vehiclePrice,dateOfBikeSold,status
	 * );
	 * 
	 * setBikeImage(OldID, bikeimage);
	 * 
	 * bikeSoldService.saveBikeSoldDetails(OldID);
	 * 
	 * return ResponseEntity.ok("Bike Sold data updated successfully"); } catch
	 * (Exception e) { return
	 * ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
	 * .body("Failed to update Bick data: " + e.getMessage()); } } else {
	 * 
	 * BikeSold newID = new BikeSold();
	 * 
	 * setBikeDetails(newID,buyerName,sellerName,buyersDob,buyersEmail,
	 * buyersMobileNo,buyersAddres,sellerDob,sellerEmail,
	 * sellerMobileNo,sellerAddress,brand,variant,vehiclePrice,dateOfBikeSold,status
	 * );
	 * 
	 * setBikeImage(newID, bikeimage);
	 * 
	 * bikeSoldService.saveBikeSoldDetails(newID); return
	 * ResponseEntity.ok("Bike Sold Data saved successfully"); } }
	 * 
	 * 
	 * 
	 * 
	 * private void setBikeImage(BikeSold bikeSold, MultipartFile bikeimage) throws
	 * IOException { // TODO Auto-generated method stub if (bikeimage != null &&
	 * !bikeimage.isEmpty()) { byte[] bike1imageData = bikeimage.getBytes();
	 * //bikeSold.setBikeimage(bike1imageData); saveFile(bike1imageData,
	 * "bike1_image"); } }
	 */



	/*
	 * private void setBikeDetails(BikeSold bikeSold, String buyerName, String
	 * sellerName, String buyersDob, String buyersEmail, String buyersMobileNo,
	 * String buyersAddres, String sellerDob, String sellerEmail, String
	 * sellerMobileNo, String sellerAddress,String brand, String variant, String
	 * vehiclePrice, String dateOfBikeSold, String status) {
	 * 
	 * bikeSold.setBuyerName(buyerName); bikeSold.setSellerName(sellerName);
	 * bikeSold.setBuyersDob(buyersDob); bikeSold.setBuyersEmail(buyersEmail);
	 * bikeSold.setBuyersMobileNo(buyersMobileNo);
	 * bikeSold.setBuyersAddres(buyersAddres); bikeSold.setSellerDob(sellerDob);
	 * bikeSold.setSellerMobileNo(sellerMobileNo);
	 * bikeSold.setSellerEmail(sellerEmail);
	 * bikeSold.setSellerAddress(sellerAddress);
	 * 
	 * bikeSold.setBrand(brand); bikeSold.setVariant(variant);
	 * bikeSold.setVehiclePrice(vehiclePrice);
	 * bikeSold.setDateOfBikeSold(dateOfBikeSold); bikeSold.setStatus(status);
	 * 
	 * }
	 */



	// save images
	

	// GET ALL seller DATA



	
	// delete seller By ID

	@PostMapping("/deleteBikeSoldDataByid")
	@ResponseBody
	public ResponseEntity<String> deleteBikeSoldDataByid(@RequestBody BikeSold bikeSold) {
		int i = bikeSoldService.deleteById(bikeSold.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}
}