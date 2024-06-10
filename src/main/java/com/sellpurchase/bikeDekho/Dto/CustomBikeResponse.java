package com.sellpurchase.bikeDekho.Dto;

import java.util.List;
import java.util.Map;

import com.sellpurchase.bikeDekho.Entities.BikeWithFavoriteStatus;

public class CustomBikeResponse {
    private Map<String, List<BikeWithFavoriteStatus>> sellers;

    public CustomBikeResponse(Map<String, List<BikeWithFavoriteStatus>> sellers) {
        this.sellers = sellers;
    }

    public Map<String, List<BikeWithFavoriteStatus>> getSellers() {
        return sellers;
    }

    public void setSellers(Map<String, List<BikeWithFavoriteStatus>> sellers) {
        this.sellers = sellers;
    }
}
