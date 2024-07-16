package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.TollFreeNoList;

@Repository
public interface TollFreeNoRepo extends JpaRepository<TollFreeNoList, Long>{

}
