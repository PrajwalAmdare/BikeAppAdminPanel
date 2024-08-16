package com.sellpurchase.bikeDekho.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.Statedistricts;
import com.sellpurchase.bikeDekho.Repo.StateDistrcitsRepo;

@Service
public class StateDistrictsService {

	@Autowired
	StateDistrcitsRepo stateDistrcitsRepo;

	 public Integer getStateIdByStateName(String stateName) {
	        List<Statedistricts> stateDistricts = stateDistrcitsRepo.findByStateName(stateName);
	        if (!stateDistricts.isEmpty()) {
	            // Assuming you want the stateId of the first match or handle accordingly
	            return stateDistricts.get(0).getStateId();
	        }
	        return null;
	    }
}
