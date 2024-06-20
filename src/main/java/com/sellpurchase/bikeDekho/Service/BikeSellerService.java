package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.stream.Stream;

import com.sellpurchase.bikeDekho.Entities.Addbike;
import com.sellpurchase.bikeDekho.Repo.BikeSellerRepo;

@Service
public class BikeSellerService {
	@Autowired
	BikeSellerRepo bikeSellerRepo;

	public Addbike findBikeById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<Addbike> bickOptional = bikeSellerRepo.findById(id);
		return bickOptional.orElse(null);
	}

	public Addbike saveBikeSeller(Addbike bikeSeller) {
		return bikeSellerRepo.save(bikeSeller);
	}

	public List<Addbike> getAllBickSellerData() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.deleteByid(id);
	}

	public List<Addbike> findBickSellerDataByIdAPI(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByid(id);
	}

	public int getCount() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.countById();
	}

	public Addbike findSellerByEmail(String email) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByemail(email);
	}

	public void savePasswordOfSeller(Addbike bikeSellerUser) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSellerUser);
	}
	
	public List<Addbike> getAllSellerBikes() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public List<Addbike> filterBikes(String brand, String year, String price, String fuel, String models,
			String veriant, String colour, String noOfOwner, String drivenKms) {
		List<Addbike> bikes = bikeSellerRepo.findAll();

		Stream<Addbike> bikeStream = bikes.stream();

		if (brand != null && !brand.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getBrand().equalsIgnoreCase(brand.trim()));
		}

		if (year != null && !year.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getYear().equalsIgnoreCase(year.trim()));
		}

		if (price != null && !price.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getPrice().equalsIgnoreCase(price.trim()));
		}

		if (fuel != null && !fuel.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getFuel().equalsIgnoreCase(fuel.trim()));
		}

		if (models != null && !models.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getModels().equalsIgnoreCase(models.trim()));
		}

		if (veriant != null && !veriant.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getVeriant().equalsIgnoreCase(veriant.trim()));
		}

		if (colour != null && !colour.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getColour().equalsIgnoreCase(colour.trim()));
		}

		if (noOfOwner != null && !noOfOwner.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getNoOfOwner().equalsIgnoreCase(noOfOwner.trim()));
		}

		if (drivenKms != null && !drivenKms.trim().isEmpty()) {
			bikeStream = bikeStream.filter(bike -> bike.getDrivenKms().equalsIgnoreCase(drivenKms.trim()));
		}

		return bikeStream.collect(Collectors.toList());
	}

	public List<Addbike> searchBikes(String search) {
		List<Addbike> bikes = bikeSellerRepo.findAll();

		if (search == null || search.trim().isEmpty()) {
			return bikes;
		}

		String searchQuery = search.trim().toLowerCase();

		return bikes.stream().filter(bike -> containsIgnoreCase(bike.getBrand(), searchQuery)
				|| containsIgnoreCase(bike.getYear(), searchQuery) || containsIgnoreCase(bike.getPrice(), searchQuery)
				|| containsIgnoreCase(bike.getFuel(), searchQuery) || containsIgnoreCase(bike.getModels(), searchQuery)
				|| containsIgnoreCase(bike.getVeriant(), searchQuery)
				|| containsIgnoreCase(bike.getColour(), searchQuery)
				|| containsIgnoreCase(bike.getNoOfOwner(), searchQuery)
				|| containsIgnoreCase(bike.getDrivenKms(), searchQuery)).collect(Collectors.toList());
	}

	private boolean containsIgnoreCase(String field, String searchQuery) {
		return field != null && field.toLowerCase().contains(searchQuery);
	}


	
}