package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class States {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private int id;
  
  private String stateName;
  
  private int stateId;
  
  public int getId() {
    return this.id;
  }
  
  public void setId(int id) {
    this.id = id;
  }
  
  public String getStateName() {
    return this.stateName;
  }
  
  public void setStateName(String stateName) {
    this.stateName = stateName;
  }
  
  public int getStateId() {
    return this.stateId;
  }
  
  public void setStateId(int stateId) {
    this.stateId = stateId;
  }
}
