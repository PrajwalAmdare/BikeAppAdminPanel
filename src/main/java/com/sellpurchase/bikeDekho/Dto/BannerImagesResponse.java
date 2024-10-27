package com.sellpurchase.bikeDekho.Dto;

import com.fasterxml.jackson.annotation.JsonProperty;

import java.util.List;

public class BannerImagesResponse {

    private String status;
    private String message;
    
    @JsonProperty("bannerImagesList")
    private List<String> bannerImages;

    // Default constructor
    public BannerImagesResponse() {
    }

    // Constructor for success responses
    public BannerImagesResponse(String status, String message, List<String> bannerImages) {
        this.status = status;
        this.message = message;
        this.bannerImages = bannerImages;
    }

    // Constructor for error responses (no bannerImages)
    public BannerImagesResponse(String status, String message) {
        this.status = status;
        this.message = message;
    }

    // Getters and Setters
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public List<String> getBannerImages() {
        return bannerImages;
    }

    public void setBannerImages(List<String> bannerImages) {
        this.bannerImages = bannerImages;
    }
}
