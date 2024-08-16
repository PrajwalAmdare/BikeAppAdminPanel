package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.Statedistricts;
import com.sellpurchase.bikeDekho.Entities.States;

@Repository
public interface StateMasterRepo extends JpaRepository<States, Integer> {

	 

	
}
