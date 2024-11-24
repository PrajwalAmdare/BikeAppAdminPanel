package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import java.util.function.Function;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Dto.BrandResponse;
import com.sellpurchase.bikeDekho.Entities.BrandMaster;
import com.sellpurchase.bikeDekho.Entities.ModelMaster;
import com.sellpurchase.bikeDekho.Repo.BrandMasterRepository;
import com.sellpurchase.bikeDekho.Repo.ModelMasterRepo;

@Service
public class MasterService {
	@Autowired
    BrandMasterRepository brandMasterRepository;
	
	@Autowired
	ModelMasterRepo modelMasterRepo;
	

	public void addBrand(BrandMaster brandMaster) {
		// TODO Auto-generated method stub
		brandMasterRepository.save(brandMaster);
	}

	public List<BrandMaster> findAllBrand() {
        // Fetch all Brand entities from the database
		return  brandMasterRepository.findAll();
		 
    }

	public int deleteBrand(Long id) {
		// TODO Auto-generated method stub
		return brandMasterRepository.deleteByid(id);
	}


	/*
	 * public List<VeriantMaster> findAllVeriant() { // TODO Auto-generated method
	 * stub return veriantMasterRepo.findAll(); }
	 */

	public List<BrandMaster> findAllModel(String brand) {
		return brandMasterRepository.findBybrand(brand);
	}

	public List<String> getBrandByFuelType(String fuelType) {
		
		 List<BrandMaster> allBrand =brandMasterRepository.findByfuelType(fuelType);
		    List<String> brandList = allBrand.stream()
		            .map(BrandMaster::getBrand)
		            .distinct()
		            .collect(Collectors.toList());
		    return brandList;
	}

	public void saveModelMaster(ModelMaster modelMaster) {
		 modelMasterRepo.save(modelMaster);
	}

	public List<ModelMaster> getAllModelMasterData() {
		// TODO Auto-generated method stub
		return modelMasterRepo.findAll();
	}

	public List<String> getModelByBrand(String brand) {
	    List<ModelMaster> allBrandModels = modelMasterRepo.findByBrand(brand);
	    List<String> distinctModels = allBrandModels.stream()
	            .map(ModelMaster::getModel)
	            .distinct()
	            .collect(Collectors.toList());
	    return distinctModels;
	}

	public List<ModelMaster> getVariantByModel(String model) {
		// TODO Auto-generated method stub
		return modelMasterRepo.findByModel(model);
	}



	



	
	
	
	/*
	 * public List<BrandMaster> findAllVeriant(String model) { // TODO
	 * Auto-generated method stub return brandMasterRepository.findBymodel(model); }
	 */


}
