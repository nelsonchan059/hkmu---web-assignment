package com.onlinecourse.controller;

import com.onlinecourse.domain.Vote;
import com.onlinecourse.repo.VoteRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/teacher")
public class TeacherVoteHistoryController {

    private final VoteRepository voteRepository;

    public TeacherVoteHistoryController(VoteRepository voteRepository) {
        this.voteRepository = voteRepository;
    }

    @GetMapping("/votes")
    public String allVotes(Model model) {
        List<Vote> votes = voteRepository.findAllByOrderByVoteTimeDesc();
        model.addAttribute("votes", votes);
        return "teacher/votes";
    }
}

