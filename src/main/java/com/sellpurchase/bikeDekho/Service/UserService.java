package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Repo.UserRepo;

@Service
public class UserService {

	@Autowired
	UserRepo bikeBuyerRepo ;

	

	/*
	 * public UserRegistration userRegister(UserRegistration userRegistration) { //
	 * TODO Auto-generated method stub return bikeBuyerRepo.save(userRegistration);
	 * }
	 */
	public List<UserRegistration> findAllBuyers() {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findAll();
	}

	public int deleteBuyer(Long id) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.deleteByid(id);
	}

	public UserRegistration findById(Long id) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByid(id);
	}

	public void updateRegisteredBuyer(UserRegistration bikeBuyer) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(bikeBuyer);
	}

	public int getCount() {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.countById();
	}

	/*
	 * public UserRegistration findBuyerByEmail(String email) { // TODO
	 * Auto-generated method stub return bikeBuyerRepo.findByemail(email); }
	 */


	public void updateBuyerPassword(UserRegistration user) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(user);
	}

	public void savePasswordOfBuyer(UserRegistration user) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(user);
	}
	public UserRegistration findUserById(Long userId) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByid(userId);
	}
	/*
	 * public UserRegistration findByEmail(String email) { // TODO Auto-generated
	 * method stub return bikeBuyerRepo.findByemail(email); }
	 */
	/*
	 * public UserRegistration findByMobileNo(String mobileNo) { // TODO
	 * Auto-generated method stub return bikeBuyerRepo.findBymobileNo(mobileNo); }
	 */
	
	public void saveandUpdateUserRegistartion(UserRegistration user) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(user);
	}
	public List<UserRegistration> findAllLoginData() {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findAll();
	}
	public UserRegistration getAllUserDataByUserId(Long userId) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByid(userId);
	}
	public List<UserRegistration> getAllUsersExceptByid(Long userId) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByIdNot(userId);
	}
	public List<UserRegistration> findAllUserData() {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findAll();
	}

	public Optional<UserRegistration> findByMobileNo(String phoneNumber) {
		// TODO Auto-generated method stub
		return bikeBuyerRepo.findByMobileNo(phoneNumber);
	}

	public void save(UserRegistration newUser) {
		// TODO Auto-generated method stub
		bikeBuyerRepo.save(newUser);
	}
}
