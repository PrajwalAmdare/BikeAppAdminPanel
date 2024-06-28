package com.sellpurchase.bikeDekho.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

import java.util.stream.Stream;

import com.sellpurchase.bikeDekho.Dto.AddBikeDTO;
import com.sellpurchase.bikeDekho.Dto.ApiResponse;
import com.sellpurchase.bikeDekho.Entities.AddBike;
import com.sellpurchase.bikeDekho.Repo.BikeRepo;

@Service
public class BikeService {
	@Autowired
	BikeRepo bikeSellerRepo;
	
	@Autowired
	FevBikeService fevBikeService;

	public AddBike findBikeById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<AddBike> bickOptional = bikeSellerRepo.findById(id);
		return bickOptional.orElse(null);
	}

	public AddBike saveOrUpdateBike(AddBike bikeSeller) {
		return bikeSellerRepo.save(bikeSeller);
	}

	public List<AddBike> getAllBickSellerData() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.deleteByid(id);
	}

	public List<AddBike> findBickSellerDataByIdAPI(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByid(id);
	}

	public int getCount() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.countById();
	}

	/*
	 * public Addbike findSellerByEmail(String email) { // TODO Auto-generated
	 * method stub return bikeSellerRepo.findByemail(email); }
	 */

	public void savePasswordOfSeller(AddBike bikeSellerUser) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSellerUser);
	}

	public List<AddBike> getAllSellerBikes() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public boolean existsBikeById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.existsById(id);
	}

	

}