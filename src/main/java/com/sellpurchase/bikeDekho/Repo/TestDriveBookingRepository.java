package com.sellpurchase.bikeDekho.Repo;

import com.sellpurchase.bikeDekho.Entities.TestDriveBooking;
import com.sellpurchase.bikeDekho.Entities.UserRegistration;

import java.util.List;

import javax.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TestDriveBookingRepository extends JpaRepository<TestDriveBooking, Long> {
  @Transactional
  void deleteByBike_Id(Long paramLong);
  // Delete all bookings by UserRegistration
  void deleteAllByUserRegistration(UserRegistration user);

  // Optionally, if you want to fetch them
  List<TestDriveBooking> findAllByUserRegistration(UserRegistration user);

}
