package com.sellpurchase.bikeDekho.Repo;

import javax.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.VeriantMaster;

@Repository
public interface VeriantMasterRepo extends JpaRepository<VeriantMaster, Long> {

	@Transactional
	int deleteByid(Long id);
}
