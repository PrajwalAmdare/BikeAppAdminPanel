package com.sellpurchase.bikeDekho.Entities;

public class BikeWithFavoriteStatus {
    private Addbike seller;
    private boolean favoriteStatus;

    public BikeWithFavoriteStatus(Addbike seller, boolean favoriteStatus) {
        this.seller = seller;
        this.favoriteStatus = favoriteStatus;
    }

	public Addbike getSeller() {
		return seller;
	}

	public void setSeller(Addbike seller) {
		this.seller = seller;
	}

	public boolean isFavoriteStatus() {
		return favoriteStatus;
	}

	public void setFavoriteStatus(boolean favoriteStatus) {
		this.favoriteStatus = favoriteStatus;
	}

	

    
    
}
