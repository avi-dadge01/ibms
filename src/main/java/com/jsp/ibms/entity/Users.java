package com.jsp.ibms.entity ;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Users  {
	
	@GeneratedValue( strategy = GenerationType.AUTO )
	@Id
	private int id ;
	
	private String name ;
	
	@Column( unique = true )
	private String email ;
	
	private String password ;
	
	private double balance ;
	
	
	public Users() {
		// TODO Auto-generated constructor stub
	}


	public Users(int id, String name, String email, String password, double balance) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.password = password;
		this.balance = balance;
	}


	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public double getBalance() {
		return balance;
	}


	public void setBalance(double balance) {
		this.balance = balance;
	}


	@Override
	public String toString() {
		return "Users [id=" + id + ", name=" + name + ", email=" + email + ", password=" + password + ", balance="
				+ balance + "]";
	}
	
}
