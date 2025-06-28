package com.sellpurchase.bikeDekho.Controller;
import com.sellpurchase.bikeDekho.Entities.LoginAdmin;
import com.sellpurchase.bikeDekho.Service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class AdminLoginController {
  @Autowired
  AdminService adminService;
  
  @GetMapping({"/Admin"})
  public String SignIn(Model model) {
    return "loginPage";
  }
  
  @PostMapping({"/adminLogin"})
  public String adminLogin(@ModelAttribute("login") LoginAdmin loginAdmin, Model model) {
    String username = loginAdmin.getUserName(), password = loginAdmin.getPassWord();
    loginAdmin = this.adminService.authenticate(username, password);
    if (loginAdmin != null)
      return "index"; 
    String errorMsg = "Wrong Credential..!!";
    model.addAttribute("errorMsg", errorMsg);
    return "loginPage";
  }
}
