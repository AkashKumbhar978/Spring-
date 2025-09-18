package com.rt.control;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class HomeController {

	@RequestMapping("/")
	public String home() {
		return "Login";
	}
	
	@RequestMapping("/adduser")
	public String demo() {
		
		return "InsertData";
		
	}
	
	@RequestMapping("/up")
	public String update_01() {
		
		return "update";
	}
	
	
	@RequestMapping("/delpage")
	public String delete_01() {
		
		return "Delete";
	}
	
   @RequestMapping("/selpage")
	public String select_01() {
		return "select";
	}
     @RequestMapping("/propage")
  public String pro() {
	  return "profile";
  }
   @RequestMapping("/addEmployeePage")
   public String showAddEmployeePage() {
       return "register"; // register.jsp
   }
   // Optional: Show Register Form
   @RequestMapping("/register_emp")
   public String showRegisterForm() {
       return "register"; // register.jsp
   }
   
	
}
