package com.onlinecourse.controller;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.domain.User;
import com.onlinecourse.domain.Vote;
import com.onlinecourse.repo.CommentRepository;
import com.onlinecourse.repo.VoteRepository;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class UserHistoryController {

    private final VoteRepository voteRepository;
    private final CommentRepository commentRepository;

    public UserHistoryController(VoteRepository voteRepository, CommentRepository commentRepository) {
        this.voteRepository = voteRepository;
        this.commentRepository = commentRepository;
    }

    @GetMapping("/user/votes")
    public String votes(@AuthenticationPrincipal User user, Model model) {
        List<Vote> votes = voteRepository.findByUserOrderByVoteTimeDesc(user);
        model.addAttribute("votes", votes);
        return "user/votes";
    }

    @GetMapping("/user/comments")
    public String comments(@AuthenticationPrincipal User user, Model model) {
        List<Comment> comments = commentRepository.findByUserOrderByCreatedAtDesc(user);
        model.addAttribute("comments", comments);
        return "user/comments";
    }
}

