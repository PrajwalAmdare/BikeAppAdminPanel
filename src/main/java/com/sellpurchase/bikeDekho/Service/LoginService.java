package com.sellpurchase.bikeDekho.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.LoginModel;
import com.sellpurchase.bikeDekho.Repo.LoginRepo;

@Service
public class LoginService {

	@Autowired
	LoginRepo loginRepo;

	public void addBuyerLogin(LoginModel login) {
		// TODO Auto-generated method stub
		loginRepo.save(login);
	}

	public LoginModel findByEmail(String email) {
		// TODO Auto-generated method stub
		return loginRepo.findByemail(email);
	}

	public void saveLoginModelUser(LoginModel loginModelUser) {
		// TODO Auto-generated method stub
		loginRepo.save(loginModelUser);
	}

	public void saveOrUpdateLogin(LoginModel loginModel) {
		// TODO Auto-generated method stub
		loginRepo.save(loginModel);
	}

	public void saveOtpForLogin(LoginModel user, String otp) {
		// TODO Auto-generated method stub
		user.setOtp(otp);
		loginRepo.save(user);
	}

	public LoginModel findByMobileNo(String mobileNo) {
		// TODO Auto-generated method stub
		return loginRepo.findBymobileNo(mobileNo);
	}

	public List<LoginModel> findAllLoginData() {
		// TODO Auto-generated method stub
		return loginRepo.findAll();
	}

	
}
