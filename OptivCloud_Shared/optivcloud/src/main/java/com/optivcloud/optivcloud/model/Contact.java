package com.optivcloud.optivcloud.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonFormat;

@Entity
@Table(name = "contact_details")
@AllArgsConstructor
public class Contact {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String email;

    @Column(name = "contact_no", nullable = false)
    private String contactNo;

    @Column(columnDefinition = "TEXT")
    private String message;

    @Column(name = "submitted_at")
    @JsonFormat(pattern="dd-MM-yyyy HH:mm")
    private LocalDateTime submittedAt;

    // Auto set time before saving
    @PrePersist
    public void onCreate() {
        this.submittedAt = LocalDateTime.now();
    }
    
 // Constructor for form input only
    public Contact(String name, String email, String contactNo, String message) {
        this.name = name;
        this.email = email;
        this.contactNo = contactNo;
        this.message = message;
    }
    public Contact() {} // no-args constructor needed

    // ---------- Getters & Setters ----------

    public Long getId() {
        return id;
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

    public String getContactNo() {
        return contactNo;
    }

    public void setContactNo(String contactNo) {
        this.contactNo = contactNo;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public LocalDateTime getSubmittedAt() {
        return submittedAt;
    }
}
