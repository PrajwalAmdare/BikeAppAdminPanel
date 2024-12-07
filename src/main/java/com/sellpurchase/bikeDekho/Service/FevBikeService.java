package com.sellpurchase.bikeDekho.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Dto.FevBikeDTO;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;
import com.sellpurchase.bikeDekho.Repo.FevBikeRepo;
import com.sellpurchase.bikeDekho.Repo.UserRepo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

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

	@Autowired
	FevBikeService fevBikeService;

	private static final Logger logger = LoggerFactory.getLogger(FevBikeService.class);

	public void addFavoriteBike(Long userId, Long bikeId) throws Exception {
		UserRegistration user = userRepo.findById(userId).orElse(null);
		AddBike bike = bikeRepo.findById(bikeId).orElse(null);

		if (user != null && bike != null) {
			List<FavoriteBike> existingFavoriteBikes = fevBikeRepo.findByUserRegistrationIdAndAddbikeId(userId, bikeId);
			if (existingFavoriteBikes.isEmpty()) {
				FavoriteBike favoriteBike = new FavoriteBike();
				favoriteBike.setUserRegistration(user);
				favoriteBike.setAddbike(bike);
				favoriteBike.setStatus(true);

				fevBikeRepo.save(favoriteBike);
			} else {
				throw new Exception("Bike ID " + bikeId + "  is already liked by User ID " + userId);
			}
		} else {
			throw new Exception("User or bike not found");
		}
	}

	public List<FevBikeDTO> getFavoriteBikesByBuyerId(Long userId, String cityName) {
		List<AddBike> availableBikes = bikeRepo.findByStatusOfBikeAndVidharbhaFlag("Available", "YES"); // Retrieve
																										// bikes with
																										// status
																										// 'Available'
																										// and
																										// vidharbha_flag
																										// 'No'
		List<FevBikeDTO> favoriteBikes = new ArrayList<>();

		for (AddBike bike : availableBikes) {
			// Check if the bike is added by the same user
			if (!isBikeAddedByUser(bike, userId)) {
				if (cityName == null || cityName.equals(bike.getCityName())) {
					boolean isLikedByUser = isBikeLikedByUser(bike, userId);
					FevBikeDTO bikeDTO = new FevBikeDTO(bike, isLikedByUser); // Create DTO with like status
					favoriteBikes.add(bikeDTO);
				}

			}
		}

		return favoriteBikes;
	}

	public boolean isBikeAddedByUser(AddBike bike, Long userId) {
		if (bike == null) {
			logger.error("Bike is null");
			return false;
		}

		UserRegistration user = bike.getUser();
		if (user == null) {
			logger.error("User is null for bike: {}", bike.getId());
			return false;
		}

		return userId.equals(user.getId());
	}

	private boolean isBikeLikedByUser(AddBike bike, Long userId) {
		List<FavoriteBike> favoriteBikes = fevBikeRepo.findByUserRegistrationIdAndAddbikeId(userId, bike.getId());
		return favoriteBikes != null && !favoriteBikes.isEmpty();
	}

	public void removeFavoriteBike(Long userId, Long bikeId) throws Exception {
		List<FavoriteBike> favoriteBikes = fevBikeRepo.findByUserRegistrationIdAndAddbikeId(userId, bikeId);
		if (favoriteBikes != null && !favoriteBikes.isEmpty()) {
			fevBikeRepo.deleteAll(favoriteBikes);
		} else {
			throw new Exception("Favorite bike association not found for userID " + userId + " and bikeID " + bikeId);
		}
	}

	public List<AddBikeDTO> getBikesByUser(Long userId, String statusOfBike) {
		List<AddBike> userBikes = bikeRepo.findByUserIdAndStatusOfBike(userId, statusOfBike);

		return userBikes.stream().map(bike -> new AddBikeDTO(bike, isBikeLikedByUser(bike, userId)))
				.collect(Collectors.toList());
	}

	public List<AddBikeDTO> filterBikes( String brand, String fuel, String models, String variant,
	        String colour, String noOfOwner, Integer minYear, Integer maxYear, Double minPrice, Double maxPrice,
	        Integer minDrivenKms, Integer maxDrivenKms, Long userId, String cityName) { 

	    List<AddBike> bikes = bikeRepo.findAll();
	    Stream<AddBike> bikeStream = bikes.stream();

	    if (brand != null && !brand.trim().isEmpty()) {
	        bikeStream = bikeStream.filter(bike -> bike.getBrand().equalsIgnoreCase(brand.trim()));
	    }

	    if (fuel != null && !fuel.trim().isEmpty()) {
	        bikeStream = bikeStream.filter(bike -> bike.getFuel().equalsIgnoreCase(fuel.trim()));
	    }

	    if (models != null && !models.trim().isEmpty()) {
	        bikeStream = bikeStream.filter(bike -> bike.getModels().equalsIgnoreCase(models.trim()));
	    }

	    if (variant != null && !variant.trim().isEmpty()) {
	        bikeStream = bikeStream.filter(bike -> bike.getVeriant().equalsIgnoreCase(variant.trim()));
	    }

	    if (noOfOwner != null && !noOfOwner.trim().isEmpty()) {
	        bikeStream = bikeStream.filter(bike -> bike.getNoOfOwner().equalsIgnoreCase(noOfOwner.trim()));
	    }

	    if (minYear != null || maxYear != null) {
	        bikeStream = bikeStream.filter(bike -> {
	            int year = Integer.parseInt(bike.getYear());
	            return (minYear == null || year >= minYear) && (maxYear == null || year <= maxYear);
	        });
	    }

	    if (minPrice != null || maxPrice != null) {
	        bikeStream = bikeStream.filter(bike -> {
	            double price = Double.parseDouble(bike.getPrice());
	            return (minPrice == null || price >= minPrice) && (maxPrice == null || price <= maxPrice);
	        });
	    }

	    if (minDrivenKms != null || maxDrivenKms != null) {
	        bikeStream = bikeStream.filter(bike -> {
	            int drivenKms = Integer.parseInt(bike.getDrivenKms());
	            return (minDrivenKms == null || drivenKms >= minDrivenKms)
	                    && (maxDrivenKms == null || drivenKms <= maxDrivenKms);
	        });
	    }

	   
	    if (cityName != null && !cityName.trim().isEmpty()) {
	        bikeStream = bikeStream.filter(bike -> bike.getCityName().equalsIgnoreCase(cityName.trim()));  // Assuming there's a getCity() method
	    }

	    // Additional filter for StatusOfBike and VidharbhaFlag
	    bikeStream = bikeStream.filter(bike -> "Available".equalsIgnoreCase(bike.getStatusOfBike())
	            && "YES".equalsIgnoreCase(bike.getVidharbhaFlag()));

	    List<AddBikeDTO> filteredBikes = bikeStream.map(bike -> {
	        boolean likedByUser = isBikeLikedByUser(bike, userId);
	        return new AddBikeDTO(bike, likedByUser);
	    }).collect(Collectors.toList());

	    return filteredBikes;
	}


	public List<AddBikeDTO> searchBikes(String search, Long userId, String cityName) {
		List<AddBike> bikes = bikeRepo.findAll();

		// Normalize search and cityName inputs
		String searchQuery = (search != null) ? search.trim().toLowerCase() : null;
		String cityQuery = (cityName != null) ? cityName.trim().toLowerCase() : null;

		List<AddBikeDTO> searchedBikes = bikes.stream().filter(bike -> "YES".equalsIgnoreCase(bike.getVidharbhaFlag()))
				.filter(bike -> "Available".equalsIgnoreCase(bike.getStatusOfBike())).filter(bike -> {
					boolean matchesSearchQuery = (searchQuery == null || searchQuery.isEmpty())
							|| containsIgnoreCase(bike.getBrand(), searchQuery)
							|| containsIgnoreCase(bike.getYear(), searchQuery)
							|| containsIgnoreCase(bike.getPrice(), searchQuery)
							|| containsIgnoreCase(bike.getFuel(), searchQuery)
							|| containsIgnoreCase(bike.getModels(), searchQuery)
							|| containsIgnoreCase(bike.getVeriant(), searchQuery)
							|| containsIgnoreCase(bike.getNoOfOwner(), searchQuery)
							|| containsIgnoreCase(bike.getDrivenKms(), searchQuery);

					boolean matchesCityQuery = (cityQuery == null || cityQuery.isEmpty())
							|| containsIgnoreCase(bike.getCityName(), cityQuery);

					return matchesSearchQuery && matchesCityQuery;
				}).map(bike -> {
					boolean likedByUser = isBikeLikedByUser(bike, userId);
					return new AddBikeDTO(bike, likedByUser);
				}).collect(Collectors.toList());

		return searchedBikes;
	}

	private boolean containsIgnoreCase(String source, String target) {
		return source != null && source.toLowerCase().contains(target);
	}

	// Method to get bike by ID and return AddBikeDTO
	public AddBikeDTO getBikesById(Long id) {
		Optional<AddBike> bike = bikeRepo.findById(id);
		return bike.map(b -> new AddBikeDTO(b, false)) // likedByUser set to false for single bike
				.orElse(null); // Handle if bike not found
	}

	public ApiResponse<AddBike> getBikeById(Long id) {
		Optional<AddBike> bike = bikeRepo.findById(id);
		if (bike.isPresent()) {
			return new ApiResponse<>(HttpStatus.OK, "Bike found", bike.get());
		} else {
			return new ApiResponse<>(HttpStatus.NOT_FOUND, "Bike not found", null);
		}
	}

	public List<AddBikeDTO> getOnlyLikedBikesByUserId(Long userId) {
		List<AddBike> allBikes = bikeRepo.findAll();
		List<AddBikeDTO> likedBikeDTOs = new ArrayList<>();

		for (AddBike bike : allBikes) {
			if (isBikeLikedByUser(bike, userId)) {
				AddBikeDTO bikeDTO = new AddBikeDTO(bike, true); // Mark as liked
				likedBikeDTOs.add(bikeDTO);
			}
		}

		return likedBikeDTOs;
	}

	public void deleteByAddBikeId(Long bikeId) {
		fevBikeRepo.deleteByaddbikeId(bikeId);
	}

	/*
	 * public List<AddBike> getAllAvailableBikesInVidharbha(String statusOfBike,
	 * String isInVidharbha) { // TODO Auto-generated method stub return
	 * bikeRepo.findByStatusOfBikeAndIsInVidharbha( statusOfBike, isInVidharbha); }
	 */

}
