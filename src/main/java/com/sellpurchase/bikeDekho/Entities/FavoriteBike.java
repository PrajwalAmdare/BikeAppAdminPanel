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
    private UserRegistration userRegistration;

    @ManyToOne
    private AddBike addbike;

    private boolean status;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public UserRegistration getUserRegistration() {
        return userRegistration;
    }

    public void setUserRegistration(UserRegistration userRegistration) {
        this.userRegistration = userRegistration;
    }

    public AddBike getAddbike() {
        return addbike;
    }

    public void setAddbike(AddBike addbike) {
        this.addbike = addbike;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

	public boolean isEmpty() {
		// TODO Auto-generated method stub
		return id == null && userRegistration == null && addbike == null;
	}
}
