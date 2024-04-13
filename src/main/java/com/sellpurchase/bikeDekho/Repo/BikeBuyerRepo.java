package com.sellpurchase.bikeDekho.Repo;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;

@Repository
public interface BikeBuyerRepo extends JpaRepository<BikeBuyer, Long> {

	
	int findByid(int id);
	
	@Transactional
	int deleteByid(Long id);

}
