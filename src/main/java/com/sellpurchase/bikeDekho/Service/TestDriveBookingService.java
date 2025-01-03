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

import com.sellpurchase.bikeDekho.Dto.AllBookingDataDto;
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

	 public List<AllBookingDataDto> getAllBookingsWithBikeAndOwnerData() {
		    List<AllBookingDataDto> bookingList = new ArrayList<>();

		    try {
		        // Fetch all test drive bookings
		        List<TestDriveBooking> bookings = testDriveBookingRepository.findAll();

		        for (TestDriveBooking booking : bookings) {
		        	AllBookingDataDto dto = new AllBookingDataDto();

		            // Populate user details
		            if (booking.getUserRegistration() != null) {
		                dto.setUserId(booking.getUserRegistration().getId());
		            }
		            dto.setMobileNo(booking.getMobileNo());

		            // Populate bike details
		            if (booking.getBike() != null) {
		                AddBike bike = booking.getBike();
		                dto.setBikeId(bike.getId());
		                dto.setBikeBrand(bike.getBrand());
		                dto.setBikeModel(bike.getModels());
		                dto.setBikeVerient(bike.getVeriant());
		                dto.setBikePrice(bike.getPrice());

		                // Populate bike owner details
		                if (bike.getUser() != null) {
		                    dto.setBikeOwnerMobileNo(bike.getUser().getMobileNo());
		                }
		            }

		            bookingList.add(dto);
		        }
		    } catch (Exception e) {
		        // Log the error
		        Logger.getLogger(TestDriveBookingService.class.getName()).severe("Error fetching booking data: " + e.getMessage());
		    }

		    return bookingList;
		}

	 public void deleteByBikeId(Long bikeId) {
		    testDriveBookingRepository.deleteByBike_Id(bikeId);  // Corrected method call
		}

	

	
}
