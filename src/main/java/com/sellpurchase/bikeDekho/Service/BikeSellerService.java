package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.BikeSeller;
import com.sellpurchase.bikeDekho.Repo.BikeSellerRepo;

@Service
public class BikeSellerService {
	@Autowired
	BikeSellerRepo bikeSellerRepo;

	public BikeSeller findBikeById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<BikeSeller> bickOptional = bikeSellerRepo.findById(id);
		return bickOptional.orElse(null);
	}

	public void saveBikeSeller(BikeSeller bikeSeller) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSeller);
	}

	public List<BikeSeller> getAllBickSellerData() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.deleteByid(id);
	}

	public List<BikeSeller> findBickSellerDataByIdAPI(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByid(id);
	}
	
	public int getCount() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.countById();
	}

	public BikeSeller findSellerByEmail(String email) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByemail(email);
	}

	public void savePasswordOfSeller(BikeSeller bikeSellerUser) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSellerUser);
	}

}
