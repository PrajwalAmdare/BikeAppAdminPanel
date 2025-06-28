package com.sellpurchase.bikeDekho.Dto;

import org.springframework.http.HttpStatus;

public class ApiResponse<T> {
  private HttpStatus status;
  
  private String message;
  
  private T data;
  
  public ApiResponse(HttpStatus status, String message, T data) {
    this.status = status;
    this.message = message;
    this.data = data;
  }
  
  public HttpStatus getStatus() {
    return this.status;
  }
  
  public void setStatus(HttpStatus status) {
    this.status = status;
  }
  
  public String getMessage() {
    return this.message;
  }
  
  public void setMessage(String message) {
    this.message = message;
  }
  
  public T getData() {
    return this.data;
  }
  
  public void setData(T data) {
    this.data = data;
  }
}
