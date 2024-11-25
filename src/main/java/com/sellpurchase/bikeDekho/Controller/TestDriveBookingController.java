package com.sellpurchase.bikeDekho.Controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.sellpurchase.bikeDekho.Dto.AllBookingDataDto;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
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
	 public ResponseEntity<ApiResponse<List<AllBookingDataDto>>> getAllBookings() {
	     List<AllBookingDataDto> bookingList = testDriveBookingService.getAllBookingsWithBikeAndOwnerData();

	     if (!bookingList.isEmpty()) {
	         ApiResponse<List<AllBookingDataDto>> response = new ApiResponse<>(
	             HttpStatus.OK,
	             "Bookings fetched successfully",
	             bookingList
	         );
	         return ResponseEntity.ok(response);
	     } else {
	         ApiResponse<List<AllBookingDataDto>> response = new ApiResponse<>(
	             HttpStatus.NO_CONTENT,
	             "No bookings found",
	             bookingList
	         );
	         return ResponseEntity.status(HttpStatus.NO_CONTENT).body(response);
	     }
	 }


}
