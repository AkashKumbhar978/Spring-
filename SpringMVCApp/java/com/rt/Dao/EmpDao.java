package com.rt.Dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.rt.entities.Employees;

@Repository
public class EmpDao {

    @Autowired
    JdbcTemplate jdbcTemplate;

   
    public boolean User(Employees e,String loggedInuser) {
    	

    	
        String sql = "INSERT INTO student VALUES (?, ?, ?,?)";
        Object[] args = { e.getId(), e.getName(), e.getSal() ,loggedInuser};
        int result = jdbcTemplate.update(sql, args);
        System.out.println("Inserted rows: " + result);
        return result >= 1;
    }

    
    public boolean updateEmployee(Employees e) {
        String sql = "UPDATE student SET sal = ?, name = ?, image = ? WHERE id = ?";
        Object[] args = { e.getSal(), e.getName(), e.getImage(), e.getId() };
        int result = jdbcTemplate.update(sql, args);
        System.out.println("Updated rows: " + result);
        return result >= 1;
    }

    
    public boolean deleteEmployeeById(int id) {
        String sql = "DELETE FROM student WHERE id = ?";
        int result = jdbcTemplate.update(sql, id);
        System.out.println("Deleted rows: " + result);
        return result >= 1;
    }

    
    public Employees getEmployeeById(int id) {
       
    	Employees rs= null;
    	
    	try {
    		
            
            Object obj[] = {id};
            rs= jdbcTemplate.queryForObject("select * from student where id = ?",obj, new RowMapper<Employees>() {
                
            	
            	@Override
                public Employees mapRow(ResultSet rs, int rowNum) throws SQLException {
                    Employees e = new Employees();
                    e.setId(rs.getInt(1));
                    e.setName(rs.getString(2));
                    e.setSal(rs.getInt(3));
                    e.setImage(rs.getBytes(4)); 
                    return e;
                }
            });
        } catch (Exception ex) {
            ex.printStackTrace();
            return null;
        }
		return rs;
    }

    
    
    // SELECT ALL
    public List<Employees> getAllEmployees(String loggedInuser) {
        
    	List<Employees>list=null;
    	
    	try {
        	
            list= jdbcTemplate.query("select * from student ", new RowMapper<Employees>() {
                @Override
                public Employees mapRow(ResultSet rs, int rowNum) throws SQLException {
                    Employees e = new Employees();
                    e.setId(rs.getInt(1));
                    e.setName(rs.getString(2));
                    e.setSal(rs.getInt(3));
                    e.setImage(rs.getBytes(4));
                    return e;
                }
            });
        } catch (Exception ex) {
            ex.printStackTrace();
            return null;
        }
		return list;
    }

	

	public int login(String name, String password) {

		Integer rs=0;
		
		try {
			
			Object obj[] = {name,password};
			
			rs = jdbcTemplate.queryForObject("select count(*)from login where name=? and password=?" , obj , new RowMapper<Integer>() {  

				@Override
				public Integer mapRow(ResultSet rs, int rowNum) throws SQLException {
					
					int count = rs.getInt(1);
					
					return count;
				}
				
			});
			
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		
		return rs;
	}
	
	

	  public List<Employees> getAllEmployeesLogin(String loggedInuser) {
	        
	    	List<Employees>list=null;
	    	
	    	try {
	        	
	            list= jdbcTemplate.query("select * from  ", new RowMapper<Employees>() {
	                @Override
	                public Employees mapRow(ResultSet rs, int rowNum) throws SQLException {
	                    Employees e = new Employees();
	                    e.setId(rs.getInt(1));
	                    e.setName(rs.getString(2));
	                    e.setSal(rs.getInt(3));
	                    e.setImage(rs.getBytes(4));
	                    return e;
	                }
	            });
	        } catch (Exception ex) {
	            ex.printStackTrace();
	            return null;
	        }
			return list;
	    }
	  

}
