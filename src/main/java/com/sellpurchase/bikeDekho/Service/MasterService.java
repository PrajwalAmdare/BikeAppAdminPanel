package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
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
		// TODO Auto-generated method stub
		return brandMasterRepository.findAll();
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

	public List<BrandMaster> getBrandByFuelType(String fuelType) {
		return brandMasterRepository.findByfuelType(fuelType);
	}

	public void saveModelMaster(ModelMaster modelMaster) {
		 modelMasterRepo.save(modelMaster);
	}

	public List<ModelMaster> getAllModelMasterData() {
		// TODO Auto-generated method stub
		return modelMasterRepo.findAll();
	}

	/*
	 * public List<BrandMaster> findAllVeriant(String model) { // TODO
	 * Auto-generated method stub return brandMasterRepository.findBymodel(model); }
	 */


}
