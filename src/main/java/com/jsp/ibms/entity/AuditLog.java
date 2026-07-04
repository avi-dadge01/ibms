package com.jsp.ibms.entity;

import java.time.LocalDateTime;

import javax.persistence.*;

@Entity
@Table(name = "audit_logs")
public class AuditLog {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;

	private int userId;

	private String action;

	private String status;

	private String ipAddress;

	private String deviceInfo;

	private LocalDateTime timestamp;
     
	public AuditLog() {
		// TODO Auto-generated constructor stub
	}
	
	
	public AuditLog(int userId, String action, String status, String ipAddress, String deviceInfo,
			LocalDateTime timestamp) {
		super();
		this.userId = userId;
		this.action = action;
		this.status = status;
		this.ipAddress = ipAddress;
		this.deviceInfo = deviceInfo;
		this.timestamp = timestamp;
	}


	// Automatically set timestamp
	@PrePersist
	public void setTimestamp() {
		this.timestamp = LocalDateTime.now();
	}
  
	// Getters & Setters
	public int getId() {
		return id;
	}
   
	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getAction() {
		return action;
	}

	public void setAction(String action) {
		this.action = action;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getIpAddress() {
		return ipAddress;
	}

	public void setIpAddress(String ipAddress) {
		this.ipAddress = ipAddress;
	}

	public String getDeviceInfo() {
		return deviceInfo;
	}

	public void setDeviceInfo(String deviceInfo) {
		this.deviceInfo = deviceInfo;
	}

	public LocalDateTime getTimestamp() {
		return timestamp;
	}
}