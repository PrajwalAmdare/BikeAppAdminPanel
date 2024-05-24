package com.sellpurchase.bikeDekho.Repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.stateDistrictMaster;



@Repository
public interface StateDistrictMasterRepo extends JpaRepository<stateDistrictMaster, Integer>{

	

	List<stateDistrictMaster> findBystate(String state);

	
	

}
