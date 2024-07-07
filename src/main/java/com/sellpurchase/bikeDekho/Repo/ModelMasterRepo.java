package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.ModelMaster;

@Repository
public interface ModelMasterRepo extends JpaRepository<ModelMaster, Long>{

}
