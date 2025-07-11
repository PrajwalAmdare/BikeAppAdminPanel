package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.UserRepo;
import java.util.List;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserService {
  @Autowired
  UserRepo bikeBuyerRepo;
  
  public List<UserRegistration> findAllBuyers() {
    return this.bikeBuyerRepo.findAll();
  }
  
  public int deleteBuyer(Long id) {
    return this.bikeBuyerRepo.deleteByid(id);
  }
  
  public UserRegistration findById(Long id) {
    return this.bikeBuyerRepo.findByid(id);
  }
  
  public void updateRegisteredBuyer(UserRegistration bikeBuyer) {
    this.bikeBuyerRepo.save(bikeBuyer);
  }
  
  public int getCount() {
    return this.bikeBuyerRepo.countById();
  }
  
  public void updateBuyerPassword(UserRegistration user) {
    this.bikeBuyerRepo.save(user);
  }
  
  public void savePasswordOfBuyer(UserRegistration user) {
    this.bikeBuyerRepo.save(user);
  }
  
  public UserRegistration findUserById(Long userId) {
    return this.bikeBuyerRepo.findByid(userId);
  }
  
  public void saveandUpdateUserRegistartion(UserRegistration user) {
    this.bikeBuyerRepo.save(user);
  }
  
  public List<UserRegistration> findAllLoginData() {
    return this.bikeBuyerRepo.findAll();
  }
  
  public UserRegistration getAllUserDataByUserId(Long userId) {
    return this.bikeBuyerRepo.findByid(userId);
  }
  
  public List<UserRegistration> getAllUsersExceptByid(Long userId) {
    return this.bikeBuyerRepo.findByIdNot(userId);
  }
  
  public List<UserRegistration> findAllUserData() {
	    return this.bikeBuyerRepo.findAllByOrderByCreatedAtDesc();
	}

  
  public Optional<UserRegistration> findByMobileNo(String phoneNumber) {
    return this.bikeBuyerRepo.findByMobileNo(phoneNumber);
  }
  
  public void save(UserRegistration newUser) {
    this.bikeBuyerRepo.save(newUser);
  }

  public List<UserRegistration> getAllUsers() {
	    // Replace with actual code to fetch all users from your database
	    return bikeBuyerRepo.findAll();
	}

}
