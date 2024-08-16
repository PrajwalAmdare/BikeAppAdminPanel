package com.sellpurchase.bikeDekho.Repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.Statedistricts;

@Repository
public interface StateDistrcitsRepo extends JpaRepository<Statedistricts, Integer> {

	List<Statedistricts> findByStateName(String stateName);
	
	
}
