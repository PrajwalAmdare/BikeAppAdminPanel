package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;


@Entity
public class FavoriteBike {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    private BikeBuyer buyer;

    @ManyToOne
    private BikeSeller seller;

    private boolean status;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public BikeBuyer getBuyer() {
		return buyer;
	}

	public void setBuyer(BikeBuyer buyer) {
		this.buyer = buyer;
	}

	public BikeSeller getSeller() {
		return seller;
	}

	public void setSeller(BikeSeller seller) {
		this.seller = seller;
	}

	public boolean isStatus() {
		return status;
	}

	public void setStatus(boolean status) {
		this.status = status;
	}


    
}
