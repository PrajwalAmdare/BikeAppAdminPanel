package com.sellpurchase.bikeDekho.Repo;

import com.sellpurchase.bikeDekho.Entities.ModelMaster;
import java.util.List;
import javax.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ModelMasterRepo extends JpaRepository<ModelMaster, Long> {
  List<ModelMaster> findByBrand(String paramString);
  
  List<ModelMaster> findByModel(String paramString);
  
  @Transactional
  int deleteByid(Long paramLong);
}
