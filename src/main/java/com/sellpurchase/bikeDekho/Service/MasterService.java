package com.sellpurchase.bikeDekho.Service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.sellpurchase.bikeDekho.Entities.BrandMaster;
import com.sellpurchase.bikeDekho.Repo.BrandMasterRepository;

@Service
public class MasterService {
	@Autowired
    BrandMasterRepository brandMasterRepository;
	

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
		// TODO Auto-generated method stub
		return brandMasterRepository.findBybrand(brand);
	}

	/*
	 * public List<BrandMaster> findAllVeriant(String model) { // TODO
	 * Auto-generated method stub return brandMasterRepository.findBymodel(model); }
	 */


}
