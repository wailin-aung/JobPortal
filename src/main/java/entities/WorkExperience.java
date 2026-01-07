package entities;

import java.io.Serializable;
import java.util.Date;

public class WorkExperience implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private Long id;
    private Long jobSeekerId;
    private String jobTitle;
    private String companyName;
    private String companyLocation;
    private String employmentType;
    private Date startDate;
    private Date endDate;
    private String description;
    private Date createdAt;
    
    public WorkExperience(Long id, Long jobSeekerId, String jobTitle, String companyName, String companyLocation,
			String employmentType, Date startDate, Date endDate, String description, Date createdAt) {
		this.id = id;
		this.jobSeekerId = jobSeekerId;
		this.jobTitle = jobTitle;
		this.companyName = companyName;
		this.companyLocation = companyLocation;
		this.employmentType = employmentType;
		this.startDate = startDate;
		this.endDate = endDate;
		this.description = description;
		this.createdAt = createdAt;
	}
    
    
    
    public WorkExperience(Long jobSeekerId, String jobTitle, String companyName, String companyLocation,
			String employmentType, Date startDate, Date endDate, String description, Date createdAt) {
		super();
		this.jobSeekerId = jobSeekerId;
		this.jobTitle = jobTitle;
		this.companyName = companyName;
		this.companyLocation = companyLocation;
		this.employmentType = employmentType;
		this.startDate = startDate;
		this.endDate = endDate;
		this.description = description;
		this.createdAt = createdAt;
	}

    public WorkExperience() {
    	
    }


	// Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public Long getJobSeekerId() { return jobSeekerId; }
    public void setJobSeekerId(Long jobSeekerId) { this.jobSeekerId = jobSeekerId; }
    
    public String getJobTitle() { return jobTitle; }
    public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }
    
    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }
    
    public String getCompanyLocation() { return companyLocation; }
    public void setCompanyLocation(String companyLocation) { this.companyLocation = companyLocation; }
    
    public String getEmploymentType() { return employmentType; }
    public void setEmploymentType(String employmentType) { this.employmentType = employmentType; }
    
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    
    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }
    
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
	
    
    // Helper methods
    
}