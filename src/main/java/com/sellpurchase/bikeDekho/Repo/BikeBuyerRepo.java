package com.sellpurchase.bikeDekho.Repo;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;

@Repository
public interface BikeBuyerRepo extends JpaRepository<BikeBuyer, Long> {


	
	@Transactional
	int deleteByid(Long id);
	
	BikeBuyer findByid(Long id);

	@Query(value = "select count(id) from bike_buyer" ,nativeQuery = true)
	int countById();

	BikeBuyer findByemail(String email);

}
