package com.sellpurchase.bikeDekho.Service;


import com.sellpurchase.bikeDekho.Entities.LoginAdmin;
import com.sellpurchase.bikeDekho.Repo.AdminRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class AdminService {
  @Autowired
  AdminRepository adminRepository;
  
  public LoginAdmin authenticate(String username, String password) {
    return this.adminRepository.findByUserNameAndPassWord(username, password);
  }
}
