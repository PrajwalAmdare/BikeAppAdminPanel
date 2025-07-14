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
  Optional<AddBike> findById(Long paramLong);
  
  @Transactional
  int deleteByid(Long paramLong);
  
  List<AddBike> findByid(Long paramLong);
  
  @Query(value = "select count(id) from bike_seller", nativeQuery = true)
  int countById();
  
  List<AddBike> findByUserId(Long paramLong);
  
  List<AddBike> findByUserIdAndStatusOfBike(Long paramLong, String paramString);
  
  @Query("SELECT b FROM AddBike b WHERE b.statusOfBike = :status")
  List<AddBike> findByStatusOfBike(@Param("status") String paramString);
  
  List<AddBike> findByUserIdAndStatusOfBikeAndVidharbhaFlag(Long paramLong, String paramString1, String paramString2);
  
  List<AddBike> findByStatusOfBikeAndVidharbhaFlag(String paramString1, String paramString2);
  
  @Query("SELECT b, u.mobileNo FROM AddBike b JOIN b.user u WHERE b.user.id = u.id")
  List<Object[]> findAllBikesWithImagesAndMobileNo();
}
