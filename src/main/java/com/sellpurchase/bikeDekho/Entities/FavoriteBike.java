package com.sellpurchase.bikeDekho.Entities;

import java.io.Serializable;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@Entity
public class FavoriteBike implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @NotNull
    @JsonBackReference
    private UserRegistration userRegistration;

    @ManyToOne
    @NotNull
    @JsonIgnoreProperties("favoriteBikes")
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
