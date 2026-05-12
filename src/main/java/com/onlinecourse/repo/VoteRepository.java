package com.onlinecourse.repo;

import com.onlinecourse.domain.Poll;
import com.onlinecourse.domain.User;
import com.onlinecourse.domain.Vote;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface VoteRepository extends JpaRepository<Vote, Long> {
    Optional<Vote> findByUserAndPoll(User user, Poll poll);
    List<Vote> findByUserOrderByVoteTimeDesc(User user);
    List<Vote> findByPollOrderByVoteTimeDesc(Poll poll);
    List<Vote> findAllByOrderByVoteTimeDesc();
}

