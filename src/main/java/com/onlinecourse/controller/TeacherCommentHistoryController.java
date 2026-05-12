package com.onlinecourse.controller;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.repo.CommentRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/teacher")
public class TeacherCommentHistoryController {

    private final CommentRepository commentRepository;

    public TeacherCommentHistoryController(CommentRepository commentRepository) {
        this.commentRepository = commentRepository;
    }

    @GetMapping("/comments")
    public String allComments(Model model) {
        List<Comment> comments = commentRepository.findAllByOrderByCreatedAtDesc();
        model.addAttribute("comments", comments);
        return "teacher/comments";
    }
}

