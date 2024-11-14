package com.sellpurchase.bikeDekho.Service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Dto.TestDriveBookingRequestDto;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.TestDriveBooking;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.TestDriveBookingRepository;
import com.sellpurchase.bikeDekho.Repo.UserRepo;

@Service
public class TestDriveBookingService {

	@Autowired
	TestDriveBookingRepository testDriveBookingRepository;
	
	@Autowired
	UserRepo uesrrepo;
	
	@Autowired
	BikeRepo bikeRepo;

	 public TestDriveBooking createBooking(TestDriveBookingRequestDto requestDto) {
	        UserRegistration user = uesrrepo.findById(requestDto.getUserId())
	                .orElseThrow(() -> new RuntimeException("User not found"));

	        AddBike bike = bikeRepo.findById(requestDto.getBikeId())
	                .orElseThrow(() -> new RuntimeException("Bike not found"));

	        TestDriveBooking booking = new TestDriveBooking();
	        booking.setUserRegistration(user);
	        booking.setBike(bike);
	        booking.setMobileNo(requestDto.getMobileNo());
	        booking.setBookingDate(LocalDate.now());
	        booking.setBookingtime(LocalTime.now());

	        return testDriveBookingRepository.save(booking);
	    }

	

	   // Method to fetch all bookings with bike and owner user data
	    public Map<String, Object> getAllBookingsWithBikeAndOwnerData() {
	        // Fetch all test drive bookings
	        List<TestDriveBooking> bookings = testDriveBookingRepository.findAll();

	        // Convert each booking to the response format
	        List<Map<String, Object>> bookingList = bookings.stream().map(booking -> {
	            // User data
	            Long userId = booking.getUserRegistration().getId();
	            String mobileNo = booking.getMobileNo();

	            // Bike data - Fetch the bike details using bikeId from AddBike entity
	            Long bikeId = booking.getBike().getId();  // Get the bikeId from TestDriveBooking
	            AddBike bike = bikeRepo.findById(bikeId)
	                    .orElseThrow(() -> new RuntimeException("Bike not found for ID: " + bikeId));

	            // Fetch bike owner details using the bikeOwnerId (from AddBike)
	            Long bikeOwnerId = bike.getUser().getId();  // Assuming 'getUser()' gets the owner of the bike
	            UserRegistration bikeOwner = uesrrepo.findById(bikeOwnerId)
	                    .orElseThrow(() -> new RuntimeException("Bike owner not found for ID: " + bikeOwnerId));

	            String bikeOwnerMobileNo = bikeOwner.getMobileNo();

	            // Extract bike details
	            String brand = bike.getBrand();
	            String model = bike.getModels();
	            String verient = bike.getVeriant();
	            String price = bike.getPrice(); // Price should be treated as a numeric value

	            // Return the data in a Map format
	            return Map.of(
	                    "userId", userId,
	                    "mobileNo", mobileNo,
	                    "bike", Map.of(
	                            "bikeId", bikeId,
	                            "brand", brand,
	                            "model", model,
	                            "verient", verient,
	                            "price", price,
	                            "bikeOwnerMobileNo", bikeOwnerMobileNo  // Add owner mobile number
	                    )
	            );
	        }).collect(Collectors.toList());

	        // Return the response wrapped in a map with the key "bookingsList"
	        return Map.of("bookingsList", bookingList);
	    }
	
}
