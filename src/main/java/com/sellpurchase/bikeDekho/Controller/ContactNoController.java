package com.sellpurchase.bikeDekho.Controller;

import com.sellpurchase.bikeDekho.Controller.MasterController;
import com.sellpurchase.bikeDekho.Entities.TollFreeNoList;
import com.sellpurchase.bikeDekho.Service.TollFreeNoService;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class ContactNoController {
  @Autowired
  TollFreeNoService tollFreeNoService;
  
  @PostMapping({"/addPhoneNo"})
  public ResponseEntity<?> addPhoneNo(@RequestBody TollFreeNoList tollFreeNoList) {
    try {
      this.tollFreeNoService.addcontactNo(tollFreeNoList);
      return ResponseEntity.ok("{\"status\": \"success\", \"message\": \"Contact No saved successfully!\"}");
    } catch (Exception e) {
      return ResponseEntity.badRequest()
        .body("{\"status\": \"error\", \"message\": \"Failed to save contact number.\"}");
    } 
  }
  
  @GetMapping({"getAllContactNo"})
  public List<TollFreeNoList> getAllTollFreeNoList() {
    return this.tollFreeNoService.getAllTollFreeNoList();
  }
  
  @GetMapping({"/getAllTollFreeNo"})
  public ResponseEntity<Map<String, List<String>>> getAllPlants() {
    Logger logger = LoggerFactory.getLogger(MasterController.class);
    Map<String, List<String>> response = new HashMap<>();
    try {
      logger.info("Fetching all plants from the service.");
      List<TollFreeNoList> list = this.tollFreeNoService.getAllTollFreeNo();
      List<String> tollFreeNoList = new ArrayList<>();
      if (list != null) {
        for (TollFreeNoList tollFreeNo : list)
          tollFreeNoList.add(tollFreeNo.getTollFreeNo()); 
      } else {
        logger.warn("Received null list");
      } 
      response.put("TollFreeNo", tollFreeNoList);
      logger.info("Successfully fetched all Nos.");
      return ResponseEntity.ok(response);
    } catch (Exception e) {
      logger.error("An error occurred while retrieving toll free no data.", e);
      response.put("error", Collections.singletonList("An error occurred while retrieving toll free no data."));
      return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
    } 
  }
  
  @PostMapping({"/deleteContatNo"})
  public ResponseEntity<String> deleteBrand(@RequestBody TollFreeNoList tollFreeNoList) {
    int i = this.tollFreeNoService.deleteContactNo(tollFreeNoList.getId());
    if (i > 0)
      return ResponseEntity.ok("Contact No Deleted Successfully!!"); 
    return ResponseEntity.badRequest().body("Conatct No Not Found");
  }
}