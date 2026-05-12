package com.onlinecourse.repo;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.domain.Lecture;
import com.onlinecourse.domain.Poll;
import com.onlinecourse.domain.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CommentRepository extends JpaRepository<Comment, Long> {
    List<Comment> findByUserOrderByCreatedAtDesc(User user);
    List<Comment> findByLectureOrderByCreatedAtAsc(Lecture lecture);
    List<Comment> findByPollOrderByCreatedAtAsc(Poll poll);
    List<Comment> findAllByOrderByCreatedAtDesc();
}

