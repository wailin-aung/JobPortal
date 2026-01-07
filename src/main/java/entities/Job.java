package entities;

import java.util.Date;

public class Job {
    private Long jobId;
    private Long companyId;
    private String title;
    private String description;
    private String location;
    private double salary;
    private Date postedDate;
    private String status; // "opened", "closed"
    private String jobType; // "fulltime", "parttime", "contract", "remote"
    private String companyName;
    
    // Constructors
    public Job() {}
    
    public Job(Long jobId, Long companyId, String title, String description, 
               String location, double salary, Date postedDate, 
               String status, String jobType) {
        this.jobId = jobId;
        this.companyId = companyId;
        this.title = title;
        this.description = description;
        this.location = location;
        this.salary = salary;
        this.postedDate = postedDate;
        this.status = status;
        this.jobType = jobType;
    }
    
    public Job(Long jobId, Long companyId, String title, String description, 
            String location, double salary, Date postedDate, 
            String status, String jobType,String companyName) {
     this.jobId = jobId;
     this.companyId = companyId;
     this.title = title;
     this.description = description;
     this.location = location;
     this.salary = salary;
     this.postedDate = postedDate;
     this.status = status;
     this.jobType = jobType;
     this.companyName = companyName;
 }
    
    // Getters and setters for all fields
    public Long getJobId() { return jobId; }
    public void setJobId(Long jobId) { this.jobId = jobId; }
    
    public Long getCompanyId() { return companyId; }
    public void setCompanyId(Long companyId) { this.companyId = companyId; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    
    public double getSalary() { return salary; }
    public void setSalary(double salary) { this.salary = salary; }
    
    public Date getPostedDate() { return postedDate; }
    public void setPostedDate(Date postedDate) { this.postedDate = postedDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getJobType() { return jobType; }
    public void setJobType(String jobType) { this.jobType = jobType; }
    
    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }
}