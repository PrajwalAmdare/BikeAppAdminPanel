package com.sellpurchase.bikeDekho.Repo;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BrandMaster;

@Repository
public interface BrandMasterRepository extends JpaRepository<BrandMaster, Long> {
  @Transactional
  int deleteByid(Long paramLong);
  
  List<BrandMaster> findBybrand(String paramString);
  
  List<BrandMaster> findByfuelType(String paramString);
}
