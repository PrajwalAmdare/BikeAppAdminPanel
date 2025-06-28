package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Entities.BrandMaster;
import com.sellpurchase.bikeDekho.Entities.ModelMaster;
import com.sellpurchase.bikeDekho.Repo.BrandMasterRepository;
import com.sellpurchase.bikeDekho.Repo.ModelMasterRepo;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class MasterService {
  @Autowired
  BrandMasterRepository brandMasterRepository;
  
  @Autowired
  ModelMasterRepo modelMasterRepo;
  
  public void addBrand(BrandMaster brandMaster) {
    this.brandMasterRepository.save(brandMaster);
  }
  
  public List<BrandMaster> findAllBrand() {
    return this.brandMasterRepository.findAll();
  }
  
  public int deleteBrand(Long id) {
    return this.brandMasterRepository.deleteByid(id);
  }
  
  public List<BrandMaster> findAllModel(String brand) {
    return this.brandMasterRepository.findBybrand(brand);
  }
  
  public List<String> getBrandByFuelType(String fuelType) {
    List<BrandMaster> allBrand = this.brandMasterRepository.findByfuelType(fuelType);
    List<String> brandList = (List<String>)allBrand.stream().map(BrandMaster::getBrand).distinct().collect(Collectors.toList());
    return brandList;
  }
  
  public void saveModelMaster(ModelMaster modelMaster) {
    this.modelMasterRepo.save(modelMaster);
  }
  
  public List<ModelMaster> getAllModelMasterData() {
    return this.modelMasterRepo.findAll();
  }
  
  public List<String> getModelByBrand(String brand) {
    List<ModelMaster> allBrandModels = this.modelMasterRepo.findByBrand(brand);
    List<String> distinctModels = (List<String>)allBrandModels.stream().map(ModelMaster::getModel).distinct().collect(Collectors.toList());
    return distinctModels;
  }
  
  public List<ModelMaster> getVariantByModel(String model) {
    return this.modelMasterRepo.findByModel(model);
  }
  
  public int deleteModel(Long id) {
    return this.modelMasterRepo.deleteByid(id);
  }
}
