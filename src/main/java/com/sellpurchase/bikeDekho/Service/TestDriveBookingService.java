package com.sellpurchase.bikeDekho.Service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Dto.TestDriveBookingRequestDto;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.TestDriveBooking;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.TestDriveBookingRepository;
import com.sellpurchase.bikeDekho.Repo.UserRepo;
import java.util.logging.Logger;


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

	

	 public Map<String, Object> getAllBookingsWithBikeAndOwnerData() {
		    Logger logger = Logger.getLogger(TestDriveBookingService.class.getName());
		    List<Map<String, Object>> bookingList = new ArrayList<>();

		    try {
		        // Fetch all test drive bookings
		        List<TestDriveBooking> bookings = testDriveBookingRepository.findAll();

		        // Process each booking
		        bookings.forEach(booking -> {
		            Map<String, Object> bookingData = new HashMap<>();
		            Map<String, Object> bikeData = new HashMap<>();
		            
		            // User data
		            Long userId = booking.getUserRegistration() != null ? booking.getUserRegistration().getId() : null;
		            String mobileNo = booking.getMobileNo();
		            bookingData.put("userId", userId);
		            bookingData.put("mobileNo", mobileNo);

		            // Bike data - Fetch the bike details if present
		            Long bikeId = booking.getBike() != null ? booking.getBike().getId() : null;
		            if (bikeId != null) {
		                Optional<AddBike> bikeOpt = bikeRepo.findById(bikeId);
		                if (bikeOpt.isPresent()) {
		                    AddBike bike = bikeOpt.get();
		                    bikeData.put("bikeId", bikeId);
		                    bikeData.put("brand", bike.getBrand());
		                    bikeData.put("model", bike.getModels());
		                    bikeData.put("verient", bike.getVeriant());
		                    bikeData.put("price", bike.getPrice());

		                    // Fetch bike owner details if present
		                    Long bikeOwnerId = bike.getUser() != null ? bike.getUser().getId() : null;
		                    if (bikeOwnerId != null) {
		                        Optional<UserRegistration> bikeOwnerOpt = uesrrepo.findById(bikeOwnerId);
		                        if (bikeOwnerOpt.isPresent()) {
		                            String bikeOwnerMobileNo = bikeOwnerOpt.get().getMobileNo();
		                            bikeData.put("bikeOwnerMobileNo", bikeOwnerMobileNo);
		                        } else {
		                            logger.warning("Bike owner not found for ID: " + bikeOwnerId);
		                        }
		                    }
		                } else {
		                    logger.warning("Bike not found for ID: " + bikeId);
		                }
		            }

		            bookingData.put("bike", bikeData);
		            bookingList.add(bookingData);
		        });

		    } catch (Exception e) {
		        logger.severe("Error fetching booking data: " + e.getMessage());
		    }

		    // Return the response wrapped in a map with the key "bookingsList"
		    return Map.of("bookingsList", bookingList);
		}
	
}
