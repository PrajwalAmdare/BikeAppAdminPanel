package com.sellpurchase.bikeDekho.Dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;

public class BannerImagesResponse {
  private String status;
  
  private String message;
  
  @JsonProperty("bannerImagesList")
  private List<String> bannerImages;
  
  public BannerImagesResponse() {}
  
  public BannerImagesResponse(String status, String message, List<String> bannerImages) {
    this.status = status;
    this.message = message;
    this.bannerImages = bannerImages;
  }
  
  public BannerImagesResponse(String status, String message) {
    this.status = status;
    this.message = message;
  }
  
  public String getStatus() {
    return this.status;
  }
  
  public void setStatus(String status) {
    this.status = status;
  }
  
  public String getMessage() {
    return this.message;
  }
  
  public void setMessage(String message) {
    this.message = message;
  }
  
  public List<String> getBannerImages() {
    return this.bannerImages;
  }
  
  public void setBannerImages(List<String> bannerImages) {
    this.bannerImages = bannerImages;
  }
}
