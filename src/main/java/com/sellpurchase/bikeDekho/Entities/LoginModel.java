package com.sellpurchase.bikeDekho.Entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;

@Entity
public class LoginModel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String email;
    private String password;
    private String otp;

    @ManyToOne
    @JoinColumn(name = "buyer_id", referencedColumnName = "id")
    private BikeBuyer buyer;

    @ManyToOne
    @JoinColumn(name = "seller_id", referencedColumnName = "id")
    private BikeSeller seller;

    // Getters and setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getOtp() {
        return otp;
    }

    public void setOtp(String otp) {
        this.otp = otp;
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
}
