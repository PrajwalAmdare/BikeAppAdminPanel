package com.sellpurchase.bikeDekho.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.BannerImages;
import com.sellpurchase.bikeDekho.Repo.BannerImagesRepo;



@Service
public class BannerImagesService {

	@Autowired
	 BannerImagesRepo bannerImagesRepo;

	public BannerImages addBannerImages(BannerImages bannerImages) {
		// TODO Auto-generated method stub
		return bannerImagesRepo.save(bannerImages);
	}

	public boolean existsById(Long id) {
		// TODO Auto-generated method stub
		return bannerImagesRepo.existsById(id);
	}

	public BannerImages findById(Long id) {
		// TODO Auto-generated method stub
		return bannerImagesRepo.findByid(id);
	}

	public List<BannerImages> findAll() {
		// TODO Auto-generated method stub
		return bannerImagesRepo.findAll();
	}

	public void deleteById(Long id) {
		// TODO Auto-generated method stub
		bannerImagesRepo.deleteById(id);
	}
}
