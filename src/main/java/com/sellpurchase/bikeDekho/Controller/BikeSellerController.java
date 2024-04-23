package com.sellpurchase.bikeDekho.Controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Base64;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.sellpurchase.bikeDekho.Entities.BikeSeller;
import com.sellpurchase.bikeDekho.Service.BikeSellerService;

@RestController
public class BikeSellerController {

	
	@Autowired
	BikeSellerService bikeSellerService;
	
	
	// SAVE OR UPDATE seller DATA
	@PostMapping("/saveORupdateBikeSeller")
	public ResponseEntity<String> saveORupdateBikeSeller(@RequestParam(name = "id", required = false) Optional<Long> id,
			@RequestParam(name = "sellername", required = false) String sellername,
			@RequestParam(name = "brand", required = false) String brand,
			@RequestParam(name = "year", required = false) String year,
			@RequestParam(name = "models", required = false) String models,
			@RequestParam(name = "veriant", required = false) String veriant,
			@RequestParam(name = "regState", required = false) String regState,
			@RequestParam(name = "drivenKms", required = false) String drivenKms,
			@RequestParam(name = "location", required = false) String location,
			@RequestParam(name = "phoneNo", required = false) String phoneNo,
			@RequestParam(name = "vehicalNo", required = false) String vehicalNo,
			@RequestParam(name = "price", required = false) String price,
			@RequestParam(name = "colour", required = false) String colour,
			@RequestParam(name = "milliage", required = false) String milliage,
			@RequestParam(name = "email", required = false) String email,
			@RequestParam(name = "engineNo", required = false) String engineNo,
			@RequestParam(name = "chassisNo", required = false) String chassisNo,
			@RequestParam(name = "bike1image", required = false) MultipartFile bike1image,
			@RequestParam(name = "bike2image", required = false) MultipartFile bike2image,
			@RequestParam(name = "bike3image", required = false) MultipartFile bike3image,
			@RequestParam(name = "bike4image", required = false) MultipartFile bike4image,Model model)
			throws IOException {

		if (id.isPresent() && id.get() > 0) {
			try {

				BikeSeller OldID = bikeSellerService.findBikeById(id.get());
				if (OldID == null) {
					return ResponseEntity.badRequest().body("Bike not found");
				}
				setBikeDetails(OldID,sellername, brand, year, models, veriant, regState, drivenKms, location, phoneNo,vehicalNo,price,colour,milliage,email,engineNo,chassisNo);

				setBikeImage(OldID, bike1image, bike2image, bike3image, bike4image);

				bikeSellerService.saveBikeSeller(OldID);

				return ResponseEntity.ok("Bick data updated successfully");
			} catch (Exception e) {
				return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
						.body("Failed to update Bick data: " + e.getMessage());
			}
		} else {

			BikeSeller newID = new BikeSeller();

			setBikeDetails(newID,sellername, brand, year, models, veriant, regState, drivenKms, location, phoneNo,vehicalNo,price,colour,milliage,email,engineNo,chassisNo);

			setBikeImage(newID, bike1image, bike2image, bike3image, bike4image);

			bikeSellerService.saveBikeSeller(newID);
			return ResponseEntity.ok("Bick Data saved successfully");
		}
	}

	private void setBikeImage(BikeSeller bikeSeller, MultipartFile bike1image ,MultipartFile bike2image ,MultipartFile bike3image ,MultipartFile bike4image) throws IOException {
		if (bike1image != null && !bike1image.isEmpty()) {
			byte[] bike1imageData = bike1image.getBytes();
			bikeSeller.setBike1image(bike1imageData);
			saveFile(bike1imageData, "bike1_image");
		}
		
		if (bike2image != null && !bike2image.isEmpty()) {
			byte[] bike2imageData = bike2image.getBytes();
			bikeSeller.setBike2image(bike2imageData);
			saveFile(bike2imageData, "bike2_image");
		}
		
		if (bike3image != null && !bike3image.isEmpty()) {
			byte[] bike3imageData = bike3image.getBytes();
			bikeSeller.setBike3image(bike3imageData);
			saveFile(bike3imageData, "bike3_image");
		}
		
		if (bike4image != null && !bike4image.isEmpty()) {
			byte[] bike4imageData = bike4image.getBytes();
			bikeSeller.setBike4image(bike4imageData);
			saveFile(bike4imageData, "bike4_image");
		}

	}

	private void setBikeDetails(BikeSeller bikeSeller,String sellername, String brand ,String year ,String models, String veriant,String  regState,String drivenKms,String location,String phoneNo,String vehicalNo,String price,String colour,String milliage,String email,String engineNo,String chassisNo) {
		bikeSeller.setSellername(sellername);
		bikeSeller.setBrand(brand);
		bikeSeller.setYear(year);
		bikeSeller.setModels(models);
		bikeSeller.setVeriant(veriant);
		bikeSeller.setRegState(regState);
		bikeSeller.setDrivenKms(drivenKms);
		bikeSeller.setLocation(location);
		bikeSeller.setPhoneNo(phoneNo);
		bikeSeller.setVehicalNo(vehicalNo);
		bikeSeller.setPrice(price);
		bikeSeller.setColour(colour);
		bikeSeller.setMilliage(milliage);
		bikeSeller.setEmail(email);
		bikeSeller.setEngineNo(engineNo);
		bikeSeller.setChassisNo(chassisNo);

	}
	
	
	// save images
	private String saveFile(byte[] imageData, String fileNamePrefix) {
		String uploadDirectory =" /*D:\\Infosai\\Project\\BikeSellPurchesApp\\BikeSellPurchesApp\\sellpurchesapp\\src\\main\\webapp\\uploadFiles*/";
		String fileName = fileNamePrefix + "_" + System.currentTimeMillis() + ".jpg";
		String filePath = uploadDirectory + fileName;

		try (OutputStream outputStream = new FileOutputStream(filePath)) {
			outputStream.write(imageData);
			return filePath;
		} catch (IOException e) {
			e.printStackTrace();
			return null;
		}
	}

	// GET ALL seller DATA
	
	

	@GetMapping("/getAllBickSellerData")
	@ResponseBody
	public List<BikeSeller> getAllBickSellerData(BikeSeller bikeSeller) {
		List<BikeSeller> data = bikeSellerService.getAllBickSellerData();
		data.forEach(s -> {
			byte[] Bike1imageData = s.getBike1image();
			if (Bike1imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike1imageData);
				s.setBike1imagePreview(encodePhoto);
			}
			
			byte[] Bike2imageData = s.getBike2image();
			if (Bike2imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike2imageData);
				s.setBike2imagePreview(encodePhoto);
			}
			
			byte[] Bike3imageData = s.getBike3image();
			if (Bike3imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike3imageData);
				s.setBike3imagePreview(encodePhoto);
			}
			
			byte[] Bike4imageData = s.getBike4image();
			if (Bike4imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike4imageData);
				s.setBike4imagePreview(encodePhoto);
			}
		});
		return data;
	}

	// delete seller By ID

	@PostMapping("/deleteBickSellerDataById")
	@ResponseBody
	public ResponseEntity<String> deleteBickSellerDataById(@RequestBody BikeSeller bikeSeller) {
		int i = bikeSellerService.deleteById(bikeSeller.getId());
		if (i > 0) {
			return ResponseEntity.ok("Data Deleted Successfully!!");
		} else
			return ResponseEntity.badRequest().body("Data Not Found");
	}

	// FIND Seller DATA BY ID
	@PostMapping("/findBickSellerDataByIdAPI")
	@ResponseBody
	public List<BikeSeller> findBickSellerDataByIdAPI(@RequestBody BikeSeller bikeSeller) {
		System.out.println("id: " + bikeSeller.getId());
		List<BikeSeller> data1 = bikeSellerService.findBickSellerDataByIdAPI(bikeSeller.getId());
		System.out.println("data1:" + data1);
		data1.forEach(s -> {
			byte[] Bike1imageData = s.getBike1image();
			if (Bike1imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike1imageData);
				s.setBike1imagePreview(encodePhoto);
			}
			
			byte[] Bike2imageData = s.getBike2image();
			if (Bike2imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike2imageData);
				s.setBike2imagePreview(encodePhoto);
			}
			
			byte[] Bike3imageData = s.getBike3image();
			if (Bike3imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike3imageData);
				s.setBike3imagePreview(encodePhoto);
			}
			
			byte[] Bike4imageData = s.getBike4image();
			if (Bike4imageData != null) {
				String encodePhoto = Base64.getEncoder().encodeToString(Bike4imageData);
				s.setBike4imagePreview(encodePhoto);
			}
			
		});
		return data1;
	}


}
