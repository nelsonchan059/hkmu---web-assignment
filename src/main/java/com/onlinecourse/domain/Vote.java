package com.onlinecourse.domain;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(uniqueConstraints = @UniqueConstraint(name = "uk_vote_user_poll", columnNames = {"user_id", "poll_id"}))
public class Vote {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // 1..5
    @Column(nullable = false)
    private int selectedOption;

    @Column(nullable = false)
    private LocalDateTime voteTime;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private User user;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private Poll poll;

    protected Vote() {
    }

    public Vote(int selectedOption, LocalDateTime voteTime, User user, Poll poll) {
        this.selectedOption = selectedOption;
        this.voteTime = voteTime;
        this.user = user;
        this.poll = poll;
    }

    public Long getId() {
        return id;
    }

    public int getSelectedOption() {
        return selectedOption;
    }

    public void setSelectedOption(int selectedOption) {
        this.selectedOption = selectedOption;
    }

    public LocalDateTime getVoteTime() {
        return voteTime;
    }

    public void setVoteTime(LocalDateTime voteTime) {
        this.voteTime = voteTime;
    }

    public User getUser() {
        return user;
    }

    public Poll getPoll() {
        return poll;
    }
}

