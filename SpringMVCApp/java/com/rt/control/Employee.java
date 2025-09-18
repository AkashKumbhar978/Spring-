package com.rt.control;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.rt.Dao.EmpDao;
import com.rt.entities.Employees;

@Controller
public class Employee {

    @Autowired
    private EmpDao ed;


    @RequestMapping("/insert")
    public String addEmployee(RedirectAttributes ra, @ModelAttribute Employees e, HttpSession hs) {
    	
		String loggedInuser = (String) hs.getAttribute("user");
		
        boolean isAdded = ed.User(e,loggedInuser );  
        
        if (isAdded) {
        	
            ra.addFlashAttribute("successMsg", "Inserted Successfully");
            
        } else {
        	
            ra.addFlashAttribute("errMsg", "Unable to Insert");
        }
        
        return "redirect:selAllpage";
    }

    
    @RequestMapping("/selAllpage")
    public String getAllEmployees(Model m, HttpSession hs) {
    	

		String loggedInuser = (String) hs.getAttribute("user");
    	
        List<Employees> list = ed.getAllEmployees(loggedInuser);
        
        m.addAttribute("emplist", list);
        
        return "viewAll"; 
    }

    
    @RequestMapping("/sel")
    public String getSingleEmployee(Model m, @RequestParam("id") int id) {
        Employees e = ed.getEmployeeById(id);  
        m.addAttribute("emp", e);
        return "view"; 
    }

    
    @RequestMapping("/edit")
    public String showEditForm(@RequestParam("id") int id, Model m) {
        Employees e = ed.getEmployeeById(id);
        m.addAttribute("emp", e);
        return "update"; 
    }

    
    @PostMapping("/up")
    public String updateEmployee(@ModelAttribute Employees e, RedirectAttributes ra) {
        boolean isUpdated = ed.updateEmployee(e);
        if (isUpdated) {
            ra.addFlashAttribute("successMsg", "Updated Successfully");
        } else {
            ra.addFlashAttribute("errMsg", "Unable to Update");
        }
        return "redirect:selAllpage";
    }

    
    @RequestMapping("/del")
    public String deleteEmployee(@RequestParam("id") int id, RedirectAttributes ra) {
        boolean isDeleted = ed.deleteEmployeeById(id);  
        if (isDeleted) {
            ra.addFlashAttribute("successMsg", "Deleted Successfully");
        } else {
            ra.addFlashAttribute("errMsg", "Unable to Delete");
        }
        return "redirect:selAllpage";
    }

   
    @GetMapping("/in")
    public String showRegisterForm() {
        return "insert"; 
    }
    
    @GetMapping("/addEmployeePage")
    public String showAddEmployeePage() {
        return "redirect:in"; 
    }

    
    
 
    
   
    
}
