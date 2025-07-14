 package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Entities.BannerImages;
import com.sellpurchase.bikeDekho.Service.BannerImagesService;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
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
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
public class BannerImagesController {
  @Autowired
  BannerImagesService bannerImagesService;
  
  @Value("${upload.directory}")
  private String uploadDirectory;
  
  @PostMapping({"/saveBannerImage"})
  public ResponseEntity<?> uploadFile(@RequestParam("photo") MultipartFile file) {
    Map<String, Object> response = new HashMap<>();
    if (file.isEmpty()) {
      response.put("status", "error");
      response.put("message", "File is empty");
      return ResponseEntity.badRequest().body(response);
    } 
    try {
      File directory = new File(this.uploadDirectory);
      if (!directory.exists())
        directory.mkdirs(); 
      String originalFilename = file.getOriginalFilename();
      Path filePath = Paths.get(this.uploadDirectory, new String[] { originalFilename });
      int counter = 1;
      while (Files.exists(filePath, new java.nio.file.LinkOption[0])) {
        originalFilename = addCounterToFilename(originalFilename, counter++);
        filePath = Paths.get(this.uploadDirectory, new String[] { originalFilename });
      } 
      Files.copy(file.getInputStream(), filePath, new java.nio.file.CopyOption[0]);
      BannerImages bannerImages = new BannerImages();
      bannerImages.setBannerImages(originalFilename);
      this.bannerImagesService.addBannerImages(bannerImages);
      response.put("status", "success");
      response.put("message", "File uploaded successfully");
      response.put("filePath", filePath.toString());
      return ResponseEntity.ok(response);
    } catch (IOException e) {
      response.put("status", "error");
      response.put("message", "File upload failed: " + e.getMessage());
      return ResponseEntity.internalServerError().body(response);
    } 
  }
  
  private String addCounterToFilename(String filename, int counter) {
    int dotIndex = filename.lastIndexOf(".");
    if (dotIndex == -1)
      return filename + "_" + counter; 
    String name = filename.substring(0, dotIndex);
    String extension = filename.substring(dotIndex);
    return name + "_" + counter + extension;
  }
  
  @GetMapping({"/getAllBannerImages"})
  public ResponseEntity<?> getAllBannerImages() {
    List<BannerImages> bannerImagesList = this.bannerImagesService.findAll();
    List<Map<String, Object>> data = new ArrayList<>();
    for (BannerImages bannerImages : bannerImagesList) {
      if (bannerImages.getBannerImages() != null && !bannerImages.getBannerImages().isEmpty()) {
        Map<String, Object> bannerImageData = new HashMap<>();
        bannerImageData.put("id", bannerImages.getId());
        bannerImageData.put("bannerImages", bannerImages.getBannerImages());
        data.add(bannerImageData);
      } 
    } 
    Map<String, Object> response = new HashMap<>();
    response.put("status", "success");
    response.put("message", "Banner images retrieved successfully");
    response.put("data", data);
    return new ResponseEntity(response, HttpStatus.OK);
  }
  
  @PostMapping({"/deleteBannerImage"})
  public ResponseEntity<?> deleteBannerImage(@RequestParam Long id) {
    if (!this.bannerImagesService.existsById(id)) {
      Map<String, Object> errorResponse = new HashMap<>();
      errorResponse.put("status", "error");
      errorResponse.put("message", "Banner image not found with ID: " + id);
      errorResponse.put("data", null);
      return new ResponseEntity(errorResponse, HttpStatus.NOT_FOUND);
    } 
    BannerImages bannerImages = this.bannerImagesService.findById(id);
    String[] bannerImagesArray = bannerImages.getBannerImages().split(",");
    for (String bannerImageName : bannerImagesArray) {
      try {
        Path filePath = Paths.get(this.uploadDirectory + bannerImageName, new String[0]);
        Files.deleteIfExists(filePath);
      } catch (IOException e) {
        Map<String, Object> errorResponse = new HashMap<>();
        errorResponse.put("status", "error");
        errorResponse.put("message", "Failed to delete photo: " + e.getMessage());
        errorResponse.put("data", null);
        return new ResponseEntity(errorResponse, HttpStatus.INTERNAL_SERVER_ERROR);
      } 
    } 
    this.bannerImagesService.deleteById(id);
    Map<String, Object> successResponse = new HashMap<>();
    successResponse.put("status", "success");
    successResponse.put("message", "Banner image deleted successfully");
    successResponse.put("data", null);
    return new ResponseEntity(successResponse, HttpStatus.OK);
  }
}