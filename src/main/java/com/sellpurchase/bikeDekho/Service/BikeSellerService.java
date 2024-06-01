package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.BikeSeller;
import com.sellpurchase.bikeDekho.Repo.BikeSellerRepo;

@Service
public class BikeSellerService {
	@Autowired
	BikeSellerRepo bikeSellerRepo;

	public BikeSeller findBikeById(Long id) {
		if (id == null || id <= 0) {
			throw new IllegalArgumentException("Invalid product ID");
		}

		Optional<BikeSeller> bickOptional = bikeSellerRepo.findById(id);
		return bickOptional.orElse(null);
	}

	public void saveBikeSeller(BikeSeller bikeSeller) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSeller);
	}

	public List<BikeSeller> getAllBickSellerData() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findAll();
	}

	public int deleteById(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.deleteByid(id);
	}

	public List<BikeSeller> findBickSellerDataByIdAPI(Long id) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByid(id);
	}
	
	public int getCount() {
		// TODO Auto-generated method stub
		return bikeSellerRepo.countById();
	}

	public BikeSeller findSellerByEmail(String email) {
		// TODO Auto-generated method stub
		return bikeSellerRepo.findByemail(email);
	}

	public void savePasswordOfSeller(BikeSeller bikeSellerUser) {
		// TODO Auto-generated method stub
		bikeSellerRepo.save(bikeSellerUser);
	}

	public List<BikeSeller> filterBikes(String brand, String year, String price, String fuel, String models, String veriant, String colour, String noOfOwner, String drivenKms) {
		// TODO Auto-generated method stub
		 List<BikeSeller> users = bikeSellerRepo.findAll();

	        if (brand != null) {
	            users = users.stream().filter(user -> user.getBrand().toLowerCase().contains(brand.toLowerCase())).toList();
	        }

	        if (year != null) {
	            users = users.stream().filter(user -> user.getYear().toLowerCase().contains(year.toLowerCase())).toList();
	        }

	        if (price != null) {
	            users = users.stream().filter(user -> user.getPrice().toLowerCase().contains(price.toLowerCase())).toList();
	        }

	        if (fuel != null) {
	            users = users.stream().filter(user -> user.getFuel().toLowerCase().contains(fuel.toLowerCase())).toList();
	        }
	        
	        if (models != null) {
	            users = users.stream().filter(user -> user.getModels().toLowerCase().contains(models.toLowerCase())).toList();
	        }
	        
	        if (veriant != null) {
	            users = users.stream().filter(user -> user.getVeriant().toLowerCase().contains(veriant.toLowerCase())).toList();
	        }
	        
	        if (colour != null) {
	            users = users.stream().filter(user -> user.getColour().toLowerCase().contains(colour.toLowerCase())).toList();
	        }
	        
	        if (noOfOwner != null) {
	            users = users.stream().filter(user -> user.getNoOfOwner().toLowerCase().contains(noOfOwner.toLowerCase())).toList();
	        }
	        
	        if (drivenKms != null) {
	            users = users.stream().filter(user -> user.getDrivenKms().toLowerCase().contains(drivenKms.toLowerCase())).toList();
	        }

	        return users;
	    }
	

}
