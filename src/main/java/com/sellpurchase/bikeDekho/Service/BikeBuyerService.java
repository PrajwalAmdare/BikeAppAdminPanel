package com.sellpurchase.bikeDekho.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;
import com.sellpurchase.bikeDekho.Repo.BikeBuyerRepo;

@Service
public class BikeBuyerService {

	@Autowired
	BikeBuyerRepo bikeBuyerRepo ;

	public void buyerRegister(BikeBuyer bikeBuyer) {
		bikeBuyerRepo.save(bikeBuyer);
		
	}

	public List<BikeBuyer> findAllBuyers() {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findAll();
	}

	public int deleteBuyer(Long id) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.deleteByid(id);
	}
}
