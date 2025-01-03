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

	public void addcontactNo(TollFreeNoList tollFreeNoList) {
		// TODO Auto-generated method stub
		tollFreeNoRepo.save(tollFreeNoList);
	}

	public int deleteContactNo(Long id) {
		// TODO Auto-generated method stub
		return tollFreeNoRepo.deleteByid(id);
	}

	public List<TollFreeNoList> getAllTollFreeNoList() {
		// TODO Auto-generated method stub
		return tollFreeNoRepo.findAll();
	}
}
