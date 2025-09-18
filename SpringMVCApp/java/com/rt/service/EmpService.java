package com.rt.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.rt.Dao.EmpDao;
import com.rt.entities.Employees;

@Service
public class EmpService {
	
	@Autowired
	EmpDao ed;
	
	public boolean User(Employees e ,String loggedInuser ) {
		
     int sal = e.getSal();
     
     int total = sal+500;
     
     e.setSal(total);
     
		return ed.User(e,loggedInuser);
		
	}
	

	public int login(String name,String password) {
		return ed.login(name,password);
	
		
	}
	

}
