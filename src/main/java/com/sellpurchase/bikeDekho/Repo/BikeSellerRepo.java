package com.sellpurchase.bikeDekho.Repo;

import java.util.List;
import java.util.Optional;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BikeSeller;

@Repository
public interface BikeSellerRepo extends JpaRepository<BikeSeller, Long> {

	Optional<BikeSeller> findById(Long id);

	@Transactional
	int deleteByid(Long id);

	List<BikeSeller> findByid(Long id);
	
	@Query(value = "select count(id) from bike_seller" ,nativeQuery = true)
	int countById();

	BikeSeller findByemail(String email);
}
