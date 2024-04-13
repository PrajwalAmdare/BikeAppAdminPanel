package com.sellpurchase.bikeDekho.Controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class JSPController {
	
	
	@GetMapping("/")
	public String getIndex() {
	    return "index";
	}

	@GetMapping("/welcome")
	public String welcomePage() {
	    return "loginPage";
	}

	@GetMapping("/enquiry")
	public String userenquiry() {
	    return "enquiry";
	}

	@GetMapping("/sellers")
	public String userregistered() {
	    return "sellers";
	}

	@GetMapping("/registered")
	public String userbuyers() {
	    return "registered";
	}

	@GetMapping("/sold")
	public String usersold() {
	    return "sold";
	}
	

	@GetMapping("/buyers")
	public String getBuyers() {
	    return "buyers";
	}
	
	@GetMapping("/brand")
	public String getbrand() {
	    return "master/brand";
	}
	
	@GetMapping("/varient")
	public String getvarient() {
	    return "master/varient";
	}

	@GetMapping("/addbike")
	public String getaddbike() {
	    return "addbike";
	}

}
