package com.sellpurchase.bikeDekho.Repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.Districts;

@Repository
public interface DistrictsMasterRepo extends JpaRepository<Districts, Integer>{

	List<Districts> findBystateId(int stateId);

}
