package com.sellpurchase.bikeDekho.Controller;

import java.io.IOException;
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
	public ResponseEntity<?> saveBannerImage(@RequestPart("photo") MultipartFile photo) {
	    String bannerImageName;

	    try {
	        String originalFilename = photo.getOriginalFilename();
	        if (originalFilename == null) {
	            throw new IOException("File name is missing");
	        }

	        Path filePath = Paths.get(uploadDirectory + originalFilename);

	        // Handle conflicts by appending a counter if the file exists
	        int counter = 1;
	        while (Files.exists(filePath)) {
	            String newFilename = addCounterToFilename(originalFilename, counter++);
	            filePath = Paths.get(uploadDirectory + newFilename);
	            originalFilename = newFilename;
	        }

	        // Copy the file to the specified path
	        Files.copy(photo.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);

	        // Store the resolved filename (for database)
	        bannerImageName = originalFilename;
	    } catch (IOException e) {
	        // Handle file save error
	        Map<String, Object> errorResponse = new HashMap<>();
	        errorResponse.put("status", "error");
	        errorResponse.put("message", "Failed to save photo: " + e.getMessage());
	        errorResponse.put("data", null);
	        return new ResponseEntity<>(errorResponse, HttpStatus.INTERNAL_SERVER_ERROR);
	    }

	    // Create a new BannerImages entry
	    BannerImages bannerImages = new BannerImages();
	    bannerImages.setBannerImages(bannerImageName);

	    // Save the BannerImages entity
	    BannerImages savedBannerImages = bannerImagesService.addBannerImages(bannerImages);

	    // Build the response with id and bannerImages in a single data object
	    Map<String, Object> data = new HashMap<>();
	    data.put("id", savedBannerImages.getId());
	    data.put("bannerImages", savedBannerImages.getBannerImages());

	    // Create the response
	    Map<String, Object> successResponse = new HashMap<>();
	    successResponse.put("status", "success");
	    successResponse.put("message", "Banner image saved successfully");
	    successResponse.put("data", data);

	    return new ResponseEntity<>(successResponse, HttpStatus.CREATED);
	}

	// Helper method to add a counter to the filename to handle conflicts
	private String addCounterToFilename(String filename, int counter) {
	    String fileExtension = "";
	    int dotIndex = filename.lastIndexOf(".");
	    if (dotIndex > 0) {
	        fileExtension = filename.substring(dotIndex);
	        filename = filename.substring(0, dotIndex);
	    }
	    return filename + "_" + counter + fileExtension;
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
