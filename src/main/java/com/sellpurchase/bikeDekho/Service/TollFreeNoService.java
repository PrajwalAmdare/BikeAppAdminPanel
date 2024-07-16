package com.sellpurchase.bikeDekho.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sellpurchase.bikeDekho.Entities.TollFreeNoList;
import com.sellpurchase.bikeDekho.Repo.TollFreeNoRepo;

@Service
public class TollFreeNoService {

	@Autowired
	TollFreeNoRepo tollFreeNoRepo;

	public List<TollFreeNoList> getAllTollFreeNo() {
		// TODO Auto-generated method stub
		return tollFreeNoRepo.findAll();
	}
}
