package com.sellpurchase.bikeDekho.Service;

import com.sellpurchase.bikeDekho.Entities.TollFreeNoList;
import com.sellpurchase.bikeDekho.Repo.TollFreeNoRepo;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class TollFreeNoService {
  @Autowired
  TollFreeNoRepo tollFreeNoRepo;
  
  public List<TollFreeNoList> getAllTollFreeNo() {
    return this.tollFreeNoRepo.findAll();
  }
  
  public void addcontactNo(TollFreeNoList tollFreeNoList) {
    this.tollFreeNoRepo.save(tollFreeNoList);
  }
  
  public int deleteContactNo(Long id) {
    return this.tollFreeNoRepo.deleteByid(id);
  }
  
  public List<TollFreeNoList> getAllTollFreeNoList() {
    return this.tollFreeNoRepo.findAll();
  }
}
