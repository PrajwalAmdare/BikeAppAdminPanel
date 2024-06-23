package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.LoginModel;

@Repository
public interface LoginRepo extends JpaRepository<LoginModel, Integer>{

	LoginModel findByemail(String email);

	LoginModel findBymobileNo(String mobileNo);

}
