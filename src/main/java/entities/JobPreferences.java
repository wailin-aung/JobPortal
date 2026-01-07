package entities;

import java.math.BigDecimal;
import java.util.List;

public class JobPreferences {
	


	private Long id,jobSeekerId;
	private String jobTitle,industry;
	private List<String> employmentType;
	private BigDecimal minSalary,maxSalary;
	
	
	public JobPreferences(Long id, Long jobSeekerId, String jobTitle, String industry, List<String> employmentType,
			BigDecimal minSalary, BigDecimal maxSalary) {
		this.id = id;
		this.jobSeekerId = jobSeekerId;
		this.jobTitle = jobTitle;
		this.industry = industry;
		this.employmentType = employmentType;
		this.minSalary = minSalary;
		this.maxSalary = maxSalary;
	}


	public JobPreferences(Long jobSeekerId, String jobTitle, String industry, List<String> employmentType,
			BigDecimal minSalary, BigDecimal maxSalary) {
		this.jobSeekerId = jobSeekerId;
		this.jobTitle = jobTitle;
		this.industry = industry;
		this.employmentType = employmentType;
		this.minSalary = minSalary;
		this.maxSalary = maxSalary;
	}
	
	public JobPreferences() {
		
	}
	
	public Long getId() {
		return id;
	}


	public void setId(Long id) {
		this.id = id;
	}


	public Long getJobSeekerId() {
		return jobSeekerId;
	}


	public void setJobSeekerId(Long jobSeekerId) {
		this.jobSeekerId = jobSeekerId;
	}


	public String getJobTitle() {
		return jobTitle;
	}


	public void setJobTitle(String jobTitle) {
		this.jobTitle = jobTitle;
	}


	public String getIndustry() {
		return industry;
	}


	public void setIndustry(String industry) {
		this.industry = industry;
	}


	public List<String> getEmploymentType() {
		return employmentType;
	}


	public void setEmploymentType(List<String> employmentType) {
		this.employmentType = employmentType;
	}


	public BigDecimal getMinSalary() {
		return minSalary;
	}


	public void setMinSalary(BigDecimal minSalary) {
		this.minSalary = minSalary;
	}


	public BigDecimal getMaxSalary() {
		return maxSalary;
	}


	public void setMaxSalary(BigDecimal maxSalary) {
		this.maxSalary = maxSalary;
	}
}
