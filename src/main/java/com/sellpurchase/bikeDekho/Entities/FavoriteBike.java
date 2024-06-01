package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.JoinColumn;
import javax.validation.constraints.NotNull;

@Entity
public class FavoriteBike {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "buyerId", nullable = false)
    private BikeBuyer bikeBuyer;

    @ManyToOne
    @JoinColumn(name = "sellerId", nullable = false)
    private BikeSeller bikeSeller;

   
    private String bikeModel;

    // Getters and Setters

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public BikeBuyer getBikeBuyer() {
        return bikeBuyer;
    }

    public void setBikeBuyer(BikeBuyer bikeBuyer) {
        this.bikeBuyer = bikeBuyer;
    }

    public BikeSeller getBikeSeller() {
        return bikeSeller;
    }

    public void setBikeSeller(BikeSeller bikeSeller) {
        this.bikeSeller = bikeSeller;
    }

    public String getBikeModel() {
        return bikeModel;
    }

    public void setBikeModel(String bikeModel) {
        this.bikeModel = bikeModel;
    }
}
