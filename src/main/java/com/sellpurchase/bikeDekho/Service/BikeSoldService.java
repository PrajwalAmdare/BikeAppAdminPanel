package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.BikeSold;
import com.sellpurchase.bikeDekho.Repo.BikeSoldRepo;

@Service
public class BikeSoldService {

	@Autowired
	BikeSoldRepo bikeSoldRepo;

	public BikeSold findBikeSoldById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<BikeSold> bickOptional = bikeSoldRepo.findById(id);
		return bickOptional.orElse(null);
	}

	public void saveBikeSoldDetails(BikeSold bikeSold) {
		// TODO Auto-generated method stub
		bikeSoldRepo.save(bikeSold);
	}

	public List<BikeSold> getAllBickSoldData() {
		// TODO Auto-generated method stub
		return bikeSoldRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSoldRepo.deleteByid(id);
	}
}
