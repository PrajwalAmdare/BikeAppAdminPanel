package com.sellpurchase.bikeDekho.Repo;



import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import com.sellpurchase.bikeDekho.Entities.Addbike;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;

@Repository
public interface FavouriteBikeRepo extends JpaRepository<FavoriteBike, Long>{



	void deleteByid(UserRegistration existingFavoriteBike);

	List<FavoriteBike> findByid(Long buyerId);

	Optional<FavoriteBike> findByBuyerAndSeller(UserRegistration buyer, Addbike seller);

	boolean existsBySellerIdAndBuyerId(Long id, Long buyerId);

	List<FavoriteBike> findAllByBuyer(UserRegistration buyer);

}
