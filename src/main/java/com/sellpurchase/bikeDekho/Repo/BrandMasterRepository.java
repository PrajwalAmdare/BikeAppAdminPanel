package com.sellpurchase.bikeDekho.Repo;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.BrandMaster;

@Repository
public interface BrandMasterRepository extends JpaRepository<BrandMaster,Long>{

	@Transactional
	int deleteByid(Long id);
}
