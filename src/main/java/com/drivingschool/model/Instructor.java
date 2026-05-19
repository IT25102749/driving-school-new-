package com.drivingschool.model;

import com.drivingschool.model.contract.Person;

/**
 * Maps to the {@code instructors} table. Joined with {@code users} in the service layer.
 * <p>
 * Extends {@link Person} (which holds userId, fullName, email, phone, status, createdAt).
 * All existing getter/setter signatures are preserved.
 * </p>
 */
public class Instructor extends Person {

    // ---- instructor-specific fields ----
    private int    instructorId;
    private String licenseNo;
    private String specialization;
    private int    experienceYears;
    private String assignedPassword;

    public Instructor() {}

    // ---- Person contract ----
    /** {@inheritDoc} Always {@code "instructor"}. */
    @Override
    public String getRole() { return "instructor"; }

    /** Override Identifiable: an instructor is identified by its instructor_id. */
    @Override
    public int getId() { return instructorId; }

    // ---- instructor-specific getters / setters ----
    public int getInstructorId()                         { return instructorId; }
    public void setInstructorId(int instructorId)        { this.instructorId = instructorId; }

    public String getLicenseNo()                         { return licenseNo; }
    public void setLicenseNo(String licenseNo)           { this.licenseNo = licenseNo; }

    public String getSpecialization()                    { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }

    public int getExperienceYears()                      { return experienceYears; }
    public void setExperienceYears(int experienceYears)  { this.experienceYears = experienceYears; }

    public String getAssignedPassword()                  { return assignedPassword; }
    public void setAssignedPassword(String assignedPassword) { this.assignedPassword = assignedPassword; }

    // NOTE: getStatus / setStatus, getFullName / setFullName, getEmail / setEmail,
    // getPhone / setPhone, getUserId / setUserId, getCreatedAt / setCreatedAt
    // are all INHERITED from Person.
}