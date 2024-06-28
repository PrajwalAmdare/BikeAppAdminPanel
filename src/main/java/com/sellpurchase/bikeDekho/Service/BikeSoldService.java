package com.sellpurchase.bikeDekho.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.hibernate.hql.spi.id.cte.CteValuesListBulkIdStrategy;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.BikeSoldDataResponse;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.BikeSold;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.BikeSoldRepo;
import com.sellpurchase.bikeDekho.Repo.UserRepo;

@Service
public class BikeSoldService {

	@Autowired
	BikeSoldRepo bikeSoldRepo;
	
	@Autowired
	UserRepo userRepo;
	
	@Autowired
	BikeRepo bikeRepo;
	
	@Autowired
	BikeService bikeSellerService;

	public BikeSold findBikeSoldById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<BikeSold> bickOptional = bikeSoldRepo.findById(id);
		return bickOptional.orElse(null);
	}

	
	public List<BikeSold> getAllBickSoldData() {
		// TODO Auto-generated method stub
		return bikeSoldRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSoldRepo.deleteByid(id);
	}


	public void addToBikeSold(Long userId, Long bikeId) throws Exception {
	    UserRegistration user = userRepo.findById(userId).orElseThrow(() -> new Exception("User not found"));
	    AddBike bike = bikeRepo.findById(bikeId).orElseThrow(() -> new Exception("Bike not found"));

	    if ("Available".equals(bike.getStatusOfBike())) {
	        bike.setStatusOfBike("Unavailable");
	        AddBike savedBike = bikeSellerService.saveOrUpdateBike(bike);
	        
	        BikeSold bikeSold = new BikeSold();
	        bikeSold.setUserRegistration(user);
	        bikeSold.setAddBike(savedBike); // use savedBike to ensure it's the updated entity

	        bikeSoldRepo.save(bikeSold);
	    } else {
	        throw new Exception("Bike is not available for sale");
	    }
	}


	public List<AddBike> getAllBikeDetailsPurchasedByUser(Long userId) {
	    List<BikeSold> bikeData = bikeSoldRepo.findByUserRegistrationId(userId);
	    List<AddBike> bikeDetails = new ArrayList<>();

	    if (bikeData != null && !bikeData.isEmpty()) {
	        for (BikeSold bikeSold : bikeData) {
	            Long bikeId = bikeSold.getAddBike().getId();
	            List<AddBike> addBikes = bikeRepo.findByid(bikeId);
	            if (addBikes != null && !addBikes.isEmpty()) {
	                bikeDetails.addAll(addBikes);
	            }
	        }
	    }

	    return bikeDetails;
	}


	public BikeSoldDataResponse getAllBikeSoldData(Long userId, String statusOfBike) {
        List<AddBike> bikes = bikeRepo.findByUserIdAndStatusOfBike(userId, statusOfBike);
        List<AddBikeDTO> bikeDataList = bikes.stream()
                                             .map(bike -> new AddBikeDTO(bike, false)) // Adjust the likedByUser flag as needed
                                             .collect(Collectors.toList());
        return new BikeSoldDataResponse(userId, bikeDataList);
    }


	
	



	/*
	 * public void getBikeSoldByUserIdAndBikeID(Long userId, Long bikeId) {
	 * UserRegistration user = userRepo.findById(userId).orElse(null); AddBike bike
	 * = bikeRepo.findById(bikeId).orElse(null);
	 * 
	 * if (user != null && bike != null) { List<BikeSold> existingBikeSold =
	 * bikeSoldRepo.findByUserRegistrationIdAndAddbikeId(userId, bikeId); if
	 * (existingBikeSold.isEmpty()) { BikeSold bikeSold = new BikeSold();
	 * bikeSold.setUserRegistration(user); bikeSold.setAddBike(bike);
	 * 
	 * 
	 * bikeSoldRepo.save(favoriteBike); } else { throw new Exception( "Bike ID "+
	 * bikeId +"  is already liked by User ID " + userId); } } else { throw new
	 * Exception("User or bike not found"); }
	 * 
	 * 
	 * }
	 */
}