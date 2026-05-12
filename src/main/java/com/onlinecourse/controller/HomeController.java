package com.onlinecourse.controller;

import com.onlinecourse.repo.LectureRepository;
import com.onlinecourse.repo.PollRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final LectureRepository lectureRepository;
    private final PollRepository pollRepository;

    public HomeController(LectureRepository lectureRepository, PollRepository pollRepository) {
        this.lectureRepository = lectureRepository;
        this.pollRepository = pollRepository;
    }

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("courseName", "COMP 3820SEF Web Applications: Design and Development");
        // Course description is displayed using i18n message `index.description`.
        model.addAttribute("lectures", lectureRepository.findAll());
        model.addAttribute("polls", pollRepository.findAll());
        return "index";
    }
}

