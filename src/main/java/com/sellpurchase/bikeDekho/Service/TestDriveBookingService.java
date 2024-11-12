package com.sellpurchase.bikeDekho.Service;

import java.time.LocalDate;
import java.time.LocalTime;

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
}
