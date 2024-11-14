package com.sellpurchase.bikeDekho.Controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Dto.TestDriveBookingRequestDto;
import com.sellpurchase.bikeDekho.Entities.TestDriveBooking;
import com.sellpurchase.bikeDekho.Service.TestDriveBookingService;

@RestController
public class TestDriveBookingController {

	@Autowired
	TestDriveBookingService testDriveBookingService;
	
	 @PostMapping("/bookTestDrive")
	    public ResponseEntity<?> bookTestDrive(@RequestBody TestDriveBookingRequestDto requestDto) {
	        TestDriveBooking booking = testDriveBookingService.createBooking(requestDto);

	        Map<String, Object> response = new HashMap<>();
	        response.put("status", "success");
	        response.put("message", "Test drive booked successfully");
	        response.put("data", booking);

	        return ResponseEntity.ok(response);
	    }
	 
	 @GetMapping("/getAllBookingData")
	    public ResponseEntity<Map<String, Object>> getAllBookings() {
	        // Fetch all bookings with bike and owner data
	        Map<String, Object> response = testDriveBookingService.getAllBookingsWithBikeAndOwnerData();

	        // Return the response wrapped in ResponseEntity with status 200 OK
	        return ResponseEntity.ok(response);
	    }
}
