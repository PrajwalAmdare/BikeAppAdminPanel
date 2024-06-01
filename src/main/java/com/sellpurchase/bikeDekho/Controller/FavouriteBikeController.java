package com.sellpurchase.bikeDekho.Controller;



import com.sellpurchase.bikeDekho.Entities.BikeBuyer;
import com.sellpurchase.bikeDekho.Entities.BikeSeller;
import com.sellpurchase.bikeDekho.Entities.FavoriteBike;
import com.sellpurchase.bikeDekho.Repo.BikeBuyerRepo;
import com.sellpurchase.bikeDekho.Repo.BikeSellerRepo;
import com.sellpurchase.bikeDekho.Repo.FavouriteBikeRepo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

import javax.validation.Valid;

@RestController

public class FavouriteBikeController {

    @Autowired
    private BikeBuyerRepo bikeBuyerRepository;

    @Autowired
    private BikeSellerRepo bikeSellerRepository;

    @Autowired
    private FavouriteBikeRepo favoriteBikeRepository;

    @PostMapping("/addFavouriteBike")
    public ResponseEntity<FavoriteBike> addFavoriteBike(@Valid @RequestBody FavoriteBike favoriteBike) {
        BikeBuyer bikeBuyer = bikeBuyerRepository.findById(favoriteBike.getBikeBuyer().getId())
                .orElseThrow(() -> new RuntimeException("Buyer not found"));
        BikeSeller bikeSeller = bikeSellerRepository.findById(favoriteBike.getBikeSeller().getId())
                .orElseThrow(() -> new RuntimeException("Seller not found"));
        String model = bikeSeller.getModels();

        favoriteBike.setBikeBuyer(bikeBuyer);
        favoriteBike.setBikeSeller(bikeSeller);
        favoriteBike.setBikeModel(model);

        FavoriteBike savedFavoriteBike = favoriteBikeRepository.save(favoriteBike);
        return ResponseEntity.ok(savedFavoriteBike);
    }
    
    @GetMapping("/getFavoriteBikesByBuyer")
    public ResponseEntity<List<FavoriteBike>> getFavoriteBikesByBuyer(@RequestParam long buyerId) {
        List<FavoriteBike> favoriteBikes = favoriteBikeRepository.findByid(buyerId);
        return ResponseEntity.ok(favoriteBikes);
    }
    
    
}
