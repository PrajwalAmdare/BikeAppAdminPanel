package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class LoginAdmin {
  @Id
  @GeneratedValue(strategy = GenerationType.AUTO)
  private int id;
  
  private String userName;
  
  private String passWord;
  
  public int getId() {
    return this.id;
  }
  
  public void setId(int id) {
    this.id = id;
  }
  
  public String getUserName() {
    return this.userName;
  }
  
  public void setUserName(String userName) {
    this.userName = userName;
  }
  
  public String getPassWord() {
    return this.passWord;
  }
  
  public void setPassWord(String passWord) {
    this.passWord = passWord;
  }
}
