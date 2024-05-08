package com.sellpurchase.bikeDekho.Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.LoginAdmin;
import com.sellpurchase.bikeDekho.Repo.AdminRepository;



@Service
public class AdminService {
	
	@Autowired
	AdminRepository adminRepository;

	public LoginAdmin authenticate(String username, String password) {
		return adminRepository.findByUserNameAndPassWord(username,password);
	}

}
