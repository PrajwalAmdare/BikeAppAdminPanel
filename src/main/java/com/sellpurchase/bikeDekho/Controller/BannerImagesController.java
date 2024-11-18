 package com.sellpurchase.bikeDekho.Controller;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.sellpurchase.bikeDekho.Dto.BannerImagesResponse;
import com.sellpurchase.bikeDekho.Entities.BannerImages;
import com.sellpurchase.bikeDekho.Service.BannerImagesService;



@RestController
public class BannerImagesController {
	@Autowired
	BannerImagesService bannerImagesService;
	
	
	@Value("${upload.directory}")
	private String uploadDirectory;
	
	@PostMapping("/saveBannerImage")
	 public ResponseEntity<?> uploadFile(@RequestParam("photo") MultipartFile file) {
	        Map<String, Object> response = new HashMap<>();
	        
	        // Check if file is empty
	        if (file.isEmpty()) {
	            response.put("status", "error");
	            response.put("message", "File is empty");
	            return ResponseEntity.badRequest().body(response);
	        }

	        try {
	            // Ensure upload directory exists
	            File directory = new File(uploadDirectory);
	            if (!directory.exists()) {
	                directory.mkdirs(); // Create directory if it doesn't exist
	            }

	            // Get original file name
	            String originalFilename = file.getOriginalFilename();
	            Path filePath = Paths.get(uploadDirectory, originalFilename);

	            // Handle duplicate filenames
	            int counter = 1;
	            while (Files.exists(filePath)) {
	                originalFilename = addCounterToFilename(originalFilename, counter++);
	                filePath = Paths.get(uploadDirectory, originalFilename);
	            }

	            // Save file to the upload directory
	            Files.copy(file.getInputStream(), filePath);
	            
	         // Save file information to the database
	            BannerImages bannerImages = new BannerImages();
	            bannerImages.setBannerImages(originalFilename); // Save the file name
	            bannerImagesService.addBannerImages(bannerImages);

	            // Return success response
	            response.put("status", "success");
	            response.put("message", "File uploaded successfully");
	            response.put("filePath", filePath.toString());
	            return ResponseEntity.ok(response);

	        } catch (IOException e) {
	            // Handle errors during file save
	            response.put("status", "error");
	            response.put("message", "File upload failed: " + e.getMessage());
	            return ResponseEntity.internalServerError().body(response);
	        }
	    }

	    // Helper method to handle duplicate filenames
	    private String addCounterToFilename(String filename, int counter) {
	        int dotIndex = filename.lastIndexOf(".");
	        if (dotIndex == -1) {
	            return filename + "_" + counter; // No file extension
	        }
	        String name = filename.substring(0, dotIndex);
	        String extension = filename.substring(dotIndex);
	        return name + "_" + counter + extension;
	    }

	@GetMapping("/getAllBannerImages")
	public ResponseEntity<?> getAllBannerImages() {
	    // Retrieve all BannerImages entities from the database
	    List<BannerImages> bannerImagesList = bannerImagesService.findAll();

	    // Map each BannerImages entity to a response object containing id and images as a single string
	    List<Map<String, Object>> data = new ArrayList<>();
	    for (BannerImages bannerImages : bannerImagesList) {
	        if (bannerImages.getBannerImages() != null && !bannerImages.getBannerImages().isEmpty()) {
	            Map<String, Object> bannerImageData = new HashMap<>();
	            bannerImageData.put("id", bannerImages.getId());
	            bannerImageData.put("bannerImages", bannerImages.getBannerImages()); // Comma-separated string of images
	            data.add(bannerImageData);
	        }
	    }

	    // Create a response object
	    Map<String, Object> response = new HashMap<>();
	    response.put("status", "success");
	    response.put("message", "Banner images retrieved successfully");
	    response.put("data", data);

	    // Return the response with OK status
	    return new ResponseEntity<>(response, HttpStatus.OK);
	}

	@PostMapping("/deleteBannerImage")
	public ResponseEntity<?> deleteBannerImage(@RequestParam Long id) {
	    // Check if the BannerImages entity with the given ID exists
	    if (!bannerImagesService.existsById(id)) {
	        Map<String, Object> errorResponse = new HashMap<>();
	        errorResponse.put("status", "error");
	        errorResponse.put("message", "Banner image not found with ID: " + id);
	        errorResponse.put("data", null);
	        return new ResponseEntity<>(errorResponse, HttpStatus.NOT_FOUND);
	    }

	    // Retrieve the BannerImages entity
	    BannerImages bannerImages = bannerImagesService.findById(id);

	    // Split the bannerImages string and delete each file
	    String[] bannerImagesArray = bannerImages.getBannerImages().split(",");
	    for (String bannerImageName : bannerImagesArray) {
	        try {
	            Path filePath = Paths.get(uploadDirectory + bannerImageName);
	            Files.deleteIfExists(filePath);
	        } catch (IOException e) {
	            Map<String, Object> errorResponse = new HashMap<>();
	            errorResponse.put("status", "error");
	            errorResponse.put("message", "Failed to delete photo: " + e.getMessage());
	            errorResponse.put("data", null);
	            return new ResponseEntity<>(errorResponse, HttpStatus.INTERNAL_SERVER_ERROR);
	        }
	    }

	    // Delete the BannerImages entity from the database
	    bannerImagesService.deleteById(id);

	    // Create a success response
	    Map<String, Object> successResponse = new HashMap<>();
	    successResponse.put("status", "success");
	    successResponse.put("message", "Banner image deleted successfully");
	    successResponse.put("data", null);

	    return new ResponseEntity<>(successResponse, HttpStatus.OK);
	}


}
