package entities;

public class Company {
	private Long companyId,userId;
	private String companyName,address,contact,industry;
	public Company(Long companyId, Long userId, String companyName, String address, String contact,
			String industry) {
		this.companyId = companyId;
		this.userId = userId;
		this.companyName = companyName;
		this.address = address;
		this.contact = contact;
		this.industry = industry;
	}
	
	public Company(Long userId, String companyName, String address, String contact, String industry) {
		this.userId = userId;
		this.companyName = companyName;
		this.address = address;
		this.contact = contact;
		this.industry = industry;
	}
	
	public Company() {
		
	}
	
	public Company(int int1, int int2, String string, String string2, String string3, String string4) {
		// TODO Auto-generated constructor stub
	}

	public Long getCompanyId() {
		return companyId;
	}

	public void setCompanyId(Long companyId) {
		this.companyId = companyId;
	}

	public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}

	public String getCompanyName() {
		return companyName;
	}

	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getContact() {
		return contact;
	}

	public void setContact(String contact) {
		this.contact = contact;
	}

	public String getIndustry() {
		return industry;
	}

	public void setIndustry(String industry) {
		this.industry = industry;
	}
	
	
}
