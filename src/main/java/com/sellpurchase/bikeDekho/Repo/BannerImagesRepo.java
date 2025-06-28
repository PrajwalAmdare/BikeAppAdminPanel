package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BannerImages;


@Repository
public interface BannerImagesRepo extends JpaRepository<BannerImages, Long> {
  BannerImages findByid(Long paramLong);
}

