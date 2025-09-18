package com.rt.control;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.rt.service.EmpService;

@Controller
public class LoginController {
	
	@Autowired
	EmpService es;



	@RequestMapping("/doLogin")
	public String login_01(HttpSession hs, Model m, 
	                       @RequestParam("Name") String name, 
	                       @RequestParam("pwd") String password) {
		
		int count = es.login(name, password);
		
		if(count >= 1) {
			hs.setAttribute("user", name);
			String loggedInuser = (String) hs.getAttribute("user");
			m.addAttribute("loggedInuser", loggedInuser);
			return "home"; 
			
		} else {
			m.addAttribute("errMsg","Wrong Cred...or..Register First");
			return "Login";  // back to login.jsp
		}
	}
	
	// Logout
	@RequestMapping("/logout")
	public String logout(HttpSession hs, Model m) {
		hs.invalidate();
		m.addAttribute("msg", "You have been logged out successfully.");
		return "Login";   // back to login.jsp
	}
	
}
