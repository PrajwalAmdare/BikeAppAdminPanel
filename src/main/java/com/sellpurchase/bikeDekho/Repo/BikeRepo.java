package com.sellpurchase.bikeDekho.Repo;

import java.util.List;
import java.util.Optional;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.AddBike;

@Repository
public interface BikeRepo extends JpaRepository<AddBike, Long> {

	Optional<AddBike> findById(Long id);

	@Transactional
	int deleteByid(Long id);

	List<AddBike> findByid(Long id);

	@Query(value = "select count(id) from bike_seller", nativeQuery = true)
	int countById();

	List<AddBike> findByUserId(Long userId);

	List<AddBike> findByUserIdAndStatusOfBike(Long userId, String statusOfBike);

	@Query("SELECT b FROM AddBike b WHERE b.statusOfBike = :status")
	List<AddBike> findByStatusOfBike(@Param("status") String status);
	/* Addbike findByemail(String email); */

	//List<AddBike> findByStatusOfBikeAndIsInVidharbha(String statusOfBike, String isInVidharbha);

	List<AddBike> findByUserIdAndStatusOfBikeAndVidharbhaFlag(Long userId, String statusOfBike, String vidharbhaFlag);

	@Query("SELECT b FROM AddBike b WHERE b.statusOfBike = :status AND b.vidharbhaFlag = :flag " +
		       "AND (:cityName IS NULL OR :cityName = '' OR b.cityName = :cityName)")
		List<AddBike> findByStatusOfBikeAndVidharbhaFlag(@Param("status") String status, @Param("flag") String flag);

	@Query("SELECT b, u.mobileNo FROM AddBike b JOIN b.user u WHERE b.user.id = u.id")
	List<Object[]> findAllBikesWithImagesAndMobileNo();


}
