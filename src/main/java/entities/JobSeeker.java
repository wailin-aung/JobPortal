package entities;

import java.util.List;

public class JobSeeker {
	
	
	private Long profileId,userId;
	private String fullName;
	private String skills;
	private List<WorkExperience> experiences;
	private JobPreferences preferences;
	private String profilePhoto,email;
	public JobSeeker(Long profileId, Long userId, String fullName, String skills,
			String profilePhoto, String email) {
		super();
		this.profileId = profileId;
		this.userId = userId;
		this.fullName = fullName;
		this.skills = skills;
		this.profilePhoto = profilePhoto;
		this.email = email;
	}
	public JobSeeker(Long userId, String fullName, String skills, String profilePhoto,
			String email) {
		super();
		this.userId = userId;
		this.fullName = fullName;
		this.skills = skills;
		this.profilePhoto = profilePhoto;
		this.email = email;
	}
	
	public JobSeeker() {
		
	}
	
	
	public Long getProfileId() {
		return profileId;
	}
	public void setProfileId(Long profileId) {
		this.profileId = profileId;
	}
	public Long getUserId() {
		return userId;
	}
	public void setUserId(Long userId) {
		this.userId = userId;
	}
	public String getFullName() {
		return fullName;
	}
	public void setFullName(String fullName) {
		this.fullName = fullName;
	}
	public String getSkills() {
		return skills;
	}
	public void setSkills(String skills) {
		this.skills = skills;
	}
	public List<WorkExperience> getExperiences() {
		return experiences;
	}
	public void setExperiences(List<WorkExperience> experiences) {
		this.experiences = experiences;
	}
	public String getProfilePhoto() {
		return profilePhoto;
	}
	public void setProfilePhoto(String profilePhoto) {
		this.profilePhoto = profilePhoto;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public JobPreferences getPreferences() {
		return preferences;
	}
	public void setPreferences(JobPreferences preferences) {
		this.preferences = preferences;
	}
	
}

