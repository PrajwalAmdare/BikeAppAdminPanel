package com.sellpurchase.bikeDekho.Service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.FevBikeRepo;
import com.sellpurchase.bikeDekho.Repo.UserRepo;

@Service
public class FevBikeService {

	@Autowired
	FevBikeRepo fevBikeRepo;

	@Autowired
	UserService userService;

	@Autowired
	BikeService bikeService;
	
	@Autowired
	UserRepo userRepo;
	
	@Autowired
	BikeRepo bikeRepo;


	public void addFavoriteBike(Long userId, Long bikeId) {
		UserRegistration user = userRepo.findById(userId).orElse(null);
		AddBike bike = bikeRepo.findById(bikeId).orElse(null);

		if (user != null && bike != null) {
			FavoriteBike favoriteBike = new FavoriteBike();
			favoriteBike.setUserRegistration(user);
			favoriteBike.setAddbike(bike);
			favoriteBike.setStatus(true);

			fevBikeRepo.save(favoriteBike);
		}
	}

	public List<AddBikeDTO> getFavoriteBikesByBuyerId(Long userId) {
		List<AddBike> allBikes = bikeRepo.findAll(); // Retrieve all bikes

		List<AddBikeDTO> bikesWithStatus = new ArrayList<>();

		for (AddBike bike : allBikes) {
			boolean isLikedByUser = isBikeLikedByUser(bike, userId);
			AddBikeDTO bikeDTO = new AddBikeDTO(bike, isLikedByUser); // Create DTO with like status
			bikesWithStatus.add(bikeDTO);
		}

		return bikesWithStatus;
	}

	private boolean isBikeLikedByUser(AddBike bike, Long userId) {
		FavoriteBike favoriteBikes = fevBikeRepo.findByUserRegistrationIdAndAddBikeId(userId, bike.getId());
		return !favoriteBikes.isEmpty();
	}

	public void removeFavoriteBike(Long userId, Long bikeId) {
		FavoriteBike favoriteBike = fevBikeRepo.findByUserRegistrationIdAndAddBikeId(userId, bikeId);
		if (favoriteBike != null) {
			fevBikeRepo.delete(favoriteBike);
		} else {
			throw new RuntimeException(
					"Favorite bike association not found for user " + userId + " and bike " + bikeId);
		}
	}

}
