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

	public BikeBuyer findById(Long id) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByid(id);
	}

	public void updateRegisteredBuyer(BikeBuyer bikeBuyer) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(bikeBuyer);
	}

	public int getCount() {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.countById();
	}

	public BikeBuyer findBuyerByEmail(String email) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByemail(email);
	}

	public void saveOtpForBuyer(BikeBuyer user, String otp) {
		user.setOtp(otp);
        bikeBuyerRepo.save(user);
	}

	public void updateBuyerPassword(BikeBuyer user) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(user);
	}

	public void savePasswordOfBuyer(BikeBuyer user) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(user);
	}
}
