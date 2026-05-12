package com.onlinecourse.controller;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.domain.Lecture;
import com.onlinecourse.domain.User;
import com.onlinecourse.repo.CommentRepository;
import com.onlinecourse.repo.CourseMaterialRepository;
import com.onlinecourse.repo.LectureRepository;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDateTime;

@Controller
public class LectureController {

    private final LectureRepository lectureRepository;
    private final CommentRepository commentRepository;
    private final CourseMaterialRepository courseMaterialRepository;

    public LectureController(
            LectureRepository lectureRepository,
            CommentRepository commentRepository,
            CourseMaterialRepository courseMaterialRepository
    ) {
        this.lectureRepository = lectureRepository;
        this.commentRepository = commentRepository;
        this.courseMaterialRepository = courseMaterialRepository;
    }

    @GetMapping("/lectures/{id}")
    public String lectureDetail(@PathVariable Long id, Model model) {
        Lecture lecture = lectureRepository.findById(id).orElseThrow();
        model.addAttribute("lecture", lecture);
        model.addAttribute("comments", commentRepository.findByLectureOrderByCreatedAtAsc(lecture));
        model.addAttribute("materials", courseMaterialRepository.findByLectureOrderByUploadTimeDesc(lecture));
        return "lectures/lecture";
    }

    @PostMapping("/lectures/{id}/comments")
    public String postLectureComment(
            @PathVariable Long id,
            @RequestParam("content") String content,
            @AuthenticationPrincipal User user
    ) {
        Lecture lecture = lectureRepository.findById(id).orElseThrow();
        String trimmed = content == null ? "" : content.trim();
        if (!trimmed.isEmpty()) {
            commentRepository.save(new Comment(trimmed, LocalDateTime.now(), user, lecture, null));
        }
        return "redirect:/lectures/" + id;
    }
}

