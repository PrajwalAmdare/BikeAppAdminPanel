package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Entities.BannerImages;
import com.sellpurchase.bikeDekho.Repo.BannerImagesRepo;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class BannerImagesService {
  @Autowired
  BannerImagesRepo bannerImagesRepo;
  
  public BannerImages addBannerImages(BannerImages bannerImages) {
    return (BannerImages)this.bannerImagesRepo.save(bannerImages);
  }
  
  public boolean existsById(Long id) {
    return this.bannerImagesRepo.existsById(id);
  }
  
  public BannerImages findById(Long id) {
    return this.bannerImagesRepo.findByid(id);
  }
  
  public List<BannerImages> findAll() {
    return this.bannerImagesRepo.findAll();
  }
  
  public void deleteById(Long id) {
    this.bannerImagesRepo.deleteById(id);
  }
}

