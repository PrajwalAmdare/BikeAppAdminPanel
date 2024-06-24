package com.sellpurchase.bikeDekho.Entities;

public class BikeWithFavoriteStatus {
    private AddBike seller;
    private boolean favoriteStatus;

    public BikeWithFavoriteStatus(AddBike seller, boolean favoriteStatus) {
        this.seller = seller;
        this.favoriteStatus = favoriteStatus;
    }

	public AddBike getSeller() {
		return seller;
	}

	public void setSeller(AddBike seller) {
		this.seller = seller;
	}

	public boolean isFavoriteStatus() {
		return favoriteStatus;
	}

	public void setFavoriteStatus(boolean favoriteStatus) {
		this.favoriteStatus = favoriteStatus;
	}

	

    
    
}
