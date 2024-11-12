package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.TestDriveBooking;

@Repository
public interface TestDriveBookingRepository extends JpaRepository<TestDriveBooking, Long>{
	

}
