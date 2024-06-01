package com.sellpurchase.bikeDekho.Repo;



import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BikeBuyer;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;

@Repository
public interface FavouriteBikeRepo extends JpaRepository<FavoriteBike, Long>{



	void deleteByid(BikeBuyer existingFavoriteBike);

	List<FavoriteBike> findByid(Long buyerId);

}
