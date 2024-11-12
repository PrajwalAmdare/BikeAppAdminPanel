package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.sellpurchase.bikeDekho.Entities.LoginAdmin;
import com.sellpurchase.bikeDekho.Service.AdminService;

@Controller
public class AdminLoginController {

	@Autowired
	AdminService adminService;
	
	
	@GetMapping("/")
	public String SignIn(Model model) {
		return "loginPage";
	}
	
	//Login Mapping for Username and password for Admin
	
	  @PostMapping("/adminLogin") public String adminLogin(@ModelAttribute("login")
	  LoginAdmin loginAdmin,Model model) { String username =
	  loginAdmin.getUserName(); String password = loginAdmin.getPassWord();
	  
	  loginAdmin = adminService.authenticate(username,password); if(loginAdmin
	  !=null) { return "index"; } else { String errorMsg = "Wrong Credential..!!";
	  model.addAttribute("errorMsg", errorMsg); return "loginPage"; } }
	 
	 // forgot password
	
	
	 //Login Mapping for Username and password for Admin
   
	
}
