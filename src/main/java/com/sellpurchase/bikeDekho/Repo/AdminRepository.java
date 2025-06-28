package com.sellpurchase.bikeDekho.Repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.sellpurchase.bikeDekho.Entities.LoginAdmin;


@Repository
public interface AdminRepository extends JpaRepository<LoginAdmin, Integer> {
  LoginAdmin findByUserNameAndPassWord(String paramString1, String paramString2);
}

