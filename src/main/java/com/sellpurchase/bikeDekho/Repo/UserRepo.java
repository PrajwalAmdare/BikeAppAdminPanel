package com.sellpurchase.bikeDekho.Repo;


import com.sellpurchase.bikeDekho.Entities.UserRegistration;
import java.util.List;
import java.util.Optional;
import javax.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepo extends JpaRepository<UserRegistration, Long> {
  @Transactional
  int deleteByid(Long paramLong);
  
  UserRegistration findByid(Long paramLong);
  
  @Query(value = "select count(id) from bike_buyer", nativeQuery = true)
  int countById();
  
  List<UserRegistration> findByIdNot(Long paramLong);
  
  Optional<UserRegistration> findByMobileNo(String paramString);
  
  List<UserRegistration> findAllByOrderByCreatedAtDesc();

}