package entities;

import java.sql.Timestamp;

public class User {
	
	public enum Role {
			JOBSEEKER,EMPLOYER,ADMIN
	}
	
	private long id;
	private String username;
	private String fullName;
	private String psw;
	private String email;
	private Role role;
	private Timestamp created_at;
	
	public User(long id, String username,String fullName, String psw, String email, Role role) {
		this.id = id;
		this.username = username;
		this.fullName = fullName;
		this.psw = psw;
		this.email = email;
		this.role = role;
	}
	
	public User(long id, String username,String fullName, String psw, String email, Role role,Timestamp created_at) {
		this.id = id;
		this.username = username;
		this.fullName = fullName;
		this.psw = psw;
		this.email = email;
		this.role = role;
		this.created_at = created_at;
	}
	
	public User( String username,String fullName, String psw, String email, Role role) {
		this.username = username;
		this.fullName = fullName;
		this.psw = psw;
		this.email = email;
		this.role = role;
	}
	
	public User() {
	}

	public long getId() {
		return id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPsw() {
		return psw;
	}

	public void setPsw(String psw) {
		this.psw = psw;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public Role getRole() {
		return role;
	}

	public void setRole(Role role) {
		this.role = role;
	}

	public Timestamp getCreated_at() {
		return created_at;
	}

	public void setCreated_at(Timestamp created_at) {
		this.created_at = created_at;
	}

	public String getFullName() {
		return fullName;
	}

	public void setFullName(String fullName) {
		this.fullName = fullName;
	}
	
	
	

	
	
}
