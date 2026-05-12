package com.onlinecourse.domain;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
public class Comment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 2000)
    private String content;

    @Column(nullable = false)
    private LocalDateTime createdAt;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private User user;

    // Exactly one of lecture or poll should be non-null (checked logically).
    @ManyToOne(fetch = FetchType.LAZY)
    private Lecture lecture;

    @ManyToOne(fetch = FetchType.LAZY)
    private Poll poll;

    protected Comment() {
    }

    public Comment(String content, LocalDateTime createdAt, User user, Lecture lecture, Poll poll) {
        this.content = content;
        this.createdAt = createdAt;
        this.user = user;
        this.lecture = lecture;
        this.poll = poll;
    }

    public Long getId() {
        return id;
    }

    public String getContent() {
        return content;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public User getUser() {
        return user;
    }

    public Lecture getLecture() {
        return lecture;
    }

    public Poll getPoll() {
        return poll;
    }
}

