package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.FavoriteBike;

@Repository
public interface FevBikeRepo extends JpaRepository<FavoriteBike, Long>{

	 @Query(value = "SELECT * FROM favorite_bike WHERE user_registration_id = :userId AND addbike_id = :bikeId", nativeQuery = true)
	    FavoriteBike findByUserRegistrationIdAndAddBikeId(Long userId, Long bikeId);

}
