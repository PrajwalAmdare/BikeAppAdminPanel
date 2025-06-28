package com.sellpurchase.bikeDekho.Repo;
import com.sellpurchase.bikeDekho.Entities.States;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface StateMasterRepo extends JpaRepository<States, Integer> {}
