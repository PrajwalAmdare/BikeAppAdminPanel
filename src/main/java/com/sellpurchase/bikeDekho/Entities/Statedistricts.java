package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Statedistricts {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private int id;
  
  private String districtName;
  
  private String stateName;
  
  private int stateId;
  
  public int getId() {
    return this.id;
  }
  
  public void setId(int id) {
    this.id = id;
  }
  
  public String getDistrictName() {
    return this.districtName;
  }
  
  public void setDistrictName(String districtName) {
    this.districtName = districtName;
  }
  
  public int getStateId() {
    return this.stateId;
  }
  
  public void setStateId(int stateId) {
    this.stateId = stateId;
  }
  
  public String getStateName() {
    return this.stateName;
  }
  
  public void setStateName(String stateName) {
    this.stateName = stateName;
  }
}
