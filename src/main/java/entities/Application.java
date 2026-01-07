package entities;

import java.sql.Timestamp;

public class Application {
    
    public enum Status {
        Applied, Reviewed, Shortlisted, Interview, Rejected, Accepted
    }
    
    private long applicationId;
    private long jobId;
    private long jobSeekerId;
    private Timestamp applyDate;
    private Status status;
    private String jobTitle; // For display
    private String companyName; // For display
    private String notes;
    
    // Constructors
    public Application() {}
    
    public Application(long applicationId, long jobId, long jobSeekerId, 
                      Timestamp applyDate, Status status) {
        this.applicationId = applicationId;
        this.jobId = jobId;
        this.jobSeekerId = jobSeekerId;
        this.applyDate = applyDate;
        this.status = status;
    }
    
    // Getters and Setters
    public long getApplicationId() { return applicationId; }
    public void setApplicationId(long applicationId) { this.applicationId = applicationId; }
    
    public long getJobId() { return jobId; }
    public void setJobId(long jobId) { this.jobId = jobId; }
    
    public long getJobSeekerId() { return jobSeekerId; }
    public void setJobSeekerId(long jobSeekerId) { this.jobSeekerId = jobSeekerId; }
    
    public Timestamp getApplyDate() { return applyDate; }
    public void setApplyDate(Timestamp applyDate) { this.applyDate = applyDate; }
    
    public Status getStatus() { return status; }
    public void setStatus(Status status) { this.status = status; }
    
    public String getJobTitle() { return jobTitle; }
    public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }
    
    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }
    
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
    
    // Helper method to get status color
    public String getStatusColor() {
        switch (status) {
            case Applied: return "info";
            case Reviewed: return "primary";
            case Shortlisted: return "warning";
            case Interview: return "success";
            case Accepted: return "success";
            case Rejected: return "danger";
            default: return "secondary";
        }
    }
    
    // Helper method to get status icon
    public String getStatusIcon() {
        switch (status) {
            case Applied: return "fa-paper-plane";
            case Reviewed: return "fa-eye";
            case Shortlisted: return "fa-star";
            case Interview: return "fa-calendar-check";
            case Accepted: return "fa-check-circle";
            case Rejected: return "fa-times-circle";
            default: return "fa-question-circle";
        }
    }
}