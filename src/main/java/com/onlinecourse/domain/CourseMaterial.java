package com.onlinecourse.domain;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
public class CourseMaterial {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 255)
    private String fileName;

    // For this starter project we keep the upload file path as a simple string.
    @Column(nullable = false, length = 1024)
    private String filePath;

    @Column(nullable = false)
    private LocalDateTime uploadTime;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private Lecture lecture;

    // A brief description/summary for the course material.
    // We keep it nullable to avoid migration issues if existing DB rows exist.
    @Column(length = 2000)
    private String description;

    public Long getId() {
        return id;
    }

    public String getFileName() {
        return fileName;
    }

    public String getFilePath() {
        return filePath;
    }

    public LocalDateTime getUploadTime() {
        return uploadTime;
    }

    public Lecture getLecture() {
        return lecture;
    }

    public String getDescription() {
        return description;
    }

    protected CourseMaterial() {
    }

    public CourseMaterial(String fileName, String filePath, LocalDateTime uploadTime, Lecture lecture, String description) {
        this.fileName = fileName;
        this.filePath = filePath;
        this.uploadTime = uploadTime;
        this.lecture = lecture;
        this.description = description;
    }
}

