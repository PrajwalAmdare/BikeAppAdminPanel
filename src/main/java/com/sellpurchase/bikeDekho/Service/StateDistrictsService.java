package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Entities.Statedistricts;
import com.sellpurchase.bikeDekho.Repo.StateDistrcitsRepo;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class StateDistrictsService {
  @Autowired
  StateDistrcitsRepo stateDistrcitsRepo;
  
  public Integer getStateIdByStateName(String stateName) {
    List<Statedistricts> stateDistricts = this.stateDistrcitsRepo.findByStateName(stateName);
    if (!stateDistricts.isEmpty())
      return Integer.valueOf(((Statedistricts)stateDistricts.get(0)).getStateId()); 
    return null;
  }
}
