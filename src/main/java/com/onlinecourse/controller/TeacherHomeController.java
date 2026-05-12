package com.onlinecourse.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class TeacherHomeController {

    @GetMapping("/teacher")
    public String teacherHome() {
        return "teacher/index";
    }
}

