package com.sellpurchase.bikeDekho.Repo;

import com.sellpurchase.bikeDekho.Entities.TestDriveBooking;
import javax.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TestDriveBookingRepository extends JpaRepository<TestDriveBooking, Long> {
  @Transactional
  void deleteByBike_Id(Long paramLong);
}
