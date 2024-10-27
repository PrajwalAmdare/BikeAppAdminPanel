package com.sellpurchase.bikeDekho.Repo;

import java.util.List;
import java.util.Optional;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;

@Repository
public interface UserRepo extends JpaRepository<UserRegistration, Long> {


	
	@Transactional
	int deleteByid(Long id);
	
	UserRegistration findByid(Long id);

	@Query(value = "select count(id) from bike_buyer" ,nativeQuery = true)
	int countById();

	/* UserRegistration findByemail(String email); */
	
	

	List<UserRegistration> findByIdNot(Long userId);

	Optional<UserRegistration> findByMobileNo(String phoneNumber);

	

}
