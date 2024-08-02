package com.sellpurchase.bikeDekho.Repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.sellpurchase.bikeDekho.Entities.FavoriteBike;

@Repository
public interface FevBikeRepo extends JpaRepository<FavoriteBike, Long>{

	List<FavoriteBike> findByUserRegistrationIdAndAddbikeId(Long userId, Long bikeId);
	
	 @Modifying
	    @Transactional

	    void deleteByaddbikeId(Long bikeId);
}
