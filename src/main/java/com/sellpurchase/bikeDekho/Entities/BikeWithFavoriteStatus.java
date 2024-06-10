package com.sellpurchase.bikeDekho.Entities;

public class BikeWithFavoriteStatus {
    private BikeSeller seller;
    private boolean favoriteStatus;

    public BikeWithFavoriteStatus(BikeSeller seller, boolean favoriteStatus) {
        this.seller = seller;
        this.favoriteStatus = favoriteStatus;
    }

	public BikeSeller getSeller() {
		return seller;
	}

	public void setSeller(BikeSeller seller) {
		this.seller = seller;
	}

	public boolean isFavoriteStatus() {
		return favoriteStatus;
	}

	public void setFavoriteStatus(boolean favoriteStatus) {
		this.favoriteStatus = favoriteStatus;
	}

	

    
    
}
