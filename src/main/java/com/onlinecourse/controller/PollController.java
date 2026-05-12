package com.onlinecourse.controller;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.domain.Poll;
import com.onlinecourse.domain.User;
import com.onlinecourse.domain.Vote;
import com.onlinecourse.repo.CommentRepository;
import com.onlinecourse.repo.PollRepository;
import com.onlinecourse.repo.VoteRepository;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Controller
public class PollController {

    private final PollRepository pollRepository;
    private final VoteRepository voteRepository;
    private final CommentRepository commentRepository;

    public PollController(PollRepository pollRepository, VoteRepository voteRepository, CommentRepository commentRepository) {
        this.pollRepository = pollRepository;
        this.voteRepository = voteRepository;
        this.commentRepository = commentRepository;
    }

    @GetMapping("/polls/{id}")
    public String pollDetail(@PathVariable Long id, Model model, @AuthenticationPrincipal User user) {
        Poll poll = pollRepository.findById(id).orElseThrow();
        Optional<Vote> userVote = voteRepository.findByUserAndPoll(user, poll);

        List<Vote> pollVotes = voteRepository.findByPollOrderByVoteTimeDesc(poll);
        int[] counts = new int[6]; // 1..5
        for (Vote v : pollVotes) {
            if (v.getSelectedOption() >= 1 && v.getSelectedOption() <= 5) {
                counts[v.getSelectedOption()]++;
            }
        }

        model.addAttribute("poll", poll);
        model.addAttribute("selectedOption", userVote.map(Vote::getSelectedOption).orElse(0));
        model.addAttribute("voteCounts", counts);
        model.addAttribute("comments", commentRepository.findByPollOrderByCreatedAtAsc(poll));
        return "polls/poll";
    }

    @PostMapping("/polls/{id}/vote")
    public String vote(
            @PathVariable Long id,
            @RequestParam("selectedOption") int selectedOption,
            @AuthenticationPrincipal User user
    ) {
        if (selectedOption < 1 || selectedOption > 5) {
            return "redirect:/polls/" + id;
        }

        Poll poll = pollRepository.findById(id).orElseThrow();
        Vote vote = voteRepository.findByUserAndPoll(user, poll)
                .map(existing -> {
                    existing.setSelectedOption(selectedOption);
                    existing.setVoteTime(LocalDateTime.now());
                    return existing;
                })
                .orElseGet(() -> new Vote(selectedOption, LocalDateTime.now(), user, poll));

        voteRepository.save(vote);
        return "redirect:/polls/" + id;
    }

    @PostMapping("/polls/{id}/comments")
    public String postPollComment(
            @PathVariable Long id,
            @RequestParam("content") String content,
            @AuthenticationPrincipal User user
    ) {
        Poll poll = pollRepository.findById(id).orElseThrow();
        String trimmed = content == null ? "" : content.trim();
        if (!trimmed.isEmpty()) {
            commentRepository.save(new Comment(trimmed, LocalDateTime.now(), user, null, poll));
        }
        return "redirect:/polls/" + id;
    }
}

