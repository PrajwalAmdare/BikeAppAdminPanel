package com.sellpurchase.bikeDekho.Repo;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BikeSold;

@Repository
public interface BikeSoldRepo extends JpaRepository<BikeSold, Long> {

	@Transactional
	int deleteByid(Long id);


	List<BikeSold> findByUserRegistrationId(Long userId);

}