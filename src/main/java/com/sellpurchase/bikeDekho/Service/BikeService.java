package com.sellpurchase.bikeDekho.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Entities.Addbike;
import com.sellpurchase.bikeDekho.Entities.BikeWithFavoriteStatus;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Repo.BikeBuyerRepo;
import com.sellpurchase.bikeDekho.Repo.BikeSellerRepo;
import com.sellpurchase.bikeDekho.Repo.FavouriteBikeRepo;

@Service
public class BikeService {

	@Autowired
	FavouriteBikeRepo favouriteBikeRepo;

	@Autowired
	BikeBuyerRepo buyerRepository;

	@Autowired
	BikeSellerRepo sellerRepository;

	@Autowired
	BikeSellerService bikeSellerService;

	public String addBikeToFavorites(Long buyerId, Long sellerId) {
		Optional<UserRegistration> buyerOptional = buyerRepository.findById(buyerId);
		Optional<Addbike> sellerOptional = sellerRepository.findById(sellerId);

		if (!buyerOptional.isPresent() || !sellerOptional.isPresent()) {
			return "Invalid user or bike ID.";
		}

		UserRegistration buyer = buyerOptional.get();
		Addbike seller = sellerOptional.get();

		// Check if the bike is already a favorite
		Optional<FavoriteBike> existingFavorite = favouriteBikeRepo.findByBuyerAndSeller(buyer, seller);
		if (existingFavorite.isPresent()) {
			return "Seller is already in favorites.";
		}

		// If not, add the seller to favorites
		FavoriteBike favoriteStatus = new FavoriteBike();
		favoriteStatus.setBuyer(buyer);
		favoriteStatus.setSeller(seller);
		favoriteStatus.setStatus(true);
		favouriteBikeRepo.save(favoriteStatus);

		return "Seller added to favorites successfully.";
	}
	

	public List<BikeWithFavoriteStatus> getAllSellersWithFavoriteStatus(Long buyerId) {
		List<BikeWithFavoriteStatus> sellersWithStatus = new ArrayList<>();

		// Fetch all sellers
		List<Addbike> sellers = sellerRepository.findAll();

		// Iterate through each seller and check if it's in favorites for the given
		// buyer
		for (Addbike seller : sellers) {
			boolean isFavorite = isSellerInFavoritesForBuyer(seller, buyerId);
			sellersWithStatus.add(new BikeWithFavoriteStatus(seller, isFavorite));
		}

		return sellersWithStatus;
	}

	private boolean isSellerInFavoritesForBuyer(Addbike seller, Long buyerId) {
		// Check if the seller is in favorites for the given buyer
		return favouriteBikeRepo.existsBySellerIdAndBuyerId(seller.getId(), buyerId);
	}

	public String removeBikeFromFavorites(Long buyerId, Long sellerId) {
		Optional<UserRegistration> buyerOptional = buyerRepository.findById(buyerId);
		Optional<Addbike> sellerOptional = sellerRepository.findById(sellerId);

		if (!buyerOptional.isPresent() || !sellerOptional.isPresent()) {
			return "Invalid buyer or seller ID.";
		}

		UserRegistration buyer = buyerOptional.get();
		Addbike seller = sellerOptional.get();

		// Get the favorite status for the buyer and the specified seller
		Optional<FavoriteBike> favoriteStatusOptional = favouriteBikeRepo.findByBuyerAndSeller(buyer, seller);

		if (!favoriteStatusOptional.isPresent()) {
			return "No favorite bike found for the specified buyer.";
		}

		// Remove the favorite status entry
		favouriteBikeRepo.delete(favoriteStatusOptional.get());

		return "Bike removed from favorites for the specified buyer successfully.";
	}

	public List<BikeWithFavoriteStatus> searchBikesWithFavoriteStatus(String search, Long buyerId) {
		List<BikeWithFavoriteStatus> bikesWithStatus = new ArrayList<>();

		// Search for bikes
		List<Addbike> sellers = bikeSellerService.searchBikes(search);

		// Iterate through each seller and check if it's in favorites for the given
		// buyer
		for (Addbike seller : sellers) {
			boolean isFavorite = isSellerInFavoritesForBuyer(seller, buyerId);
			bikesWithStatus.add(new BikeWithFavoriteStatus(seller, isFavorite));
		}

		return bikesWithStatus;
	}

	public List<BikeWithFavoriteStatus> filterBikesWithFavoriteStatus(Long buyerId, String brand, String year,
			String price, String fuel, String models, String veriant, String colour, String noOfOwner,
			String drivenKms) {
		List<BikeWithFavoriteStatus> bikesWithStatus = new ArrayList<>();

// Filter bikes
		List<Addbike> sellers = bikeSellerService.filterBikes(brand, year, price, fuel, models, veriant, colour,
				noOfOwner, drivenKms);

// Iterate through each seller and check if it's in favorites for the given buyer
		for (Addbike seller : sellers) {
			boolean isFavorite = isSellerInFavoritesForBuyer(seller, buyerId);
			bikesWithStatus.add(new BikeWithFavoriteStatus(seller, isFavorite));
		}

		return bikesWithStatus;
	}

}