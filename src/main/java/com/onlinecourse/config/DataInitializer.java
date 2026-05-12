package com.onlinecourse.config;

import com.onlinecourse.domain.*;
import com.onlinecourse.repo.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.LocalDateTime;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

@Configuration
public class DataInitializer {

    @Bean
    CommandLineRunner seedData(
            UserRepository userRepository,
            LectureRepository lectureRepository,
            CourseMaterialRepository courseMaterialRepository,
            PollRepository pollRepository,
            VoteRepository voteRepository,
            CommentRepository commentRepository,
            PasswordEncoder passwordEncoder,
            @Value("${app.upload.dir}") String uploadDir
    ) {
        return args -> {
            if (!userRepository.existsByUsername("teacher")) {
                User teacher = new User(
                        "teacher",
                        passwordEncoder.encode("teacher123"),
                        "Teacher One",
                        "teacher@example.com",
                        "111-222-3333",
                        Role.TEACHER
                );
                userRepository.save(teacher);
            }

            if (!userRepository.existsByUsername("student")) {
                User student = new User(
                        "student",
                        passwordEncoder.encode("student123"),
                        "Student One",
                        "student@example.com",
                        "999-888-7777",
                        Role.STUDENT
                );
                userRepository.save(student);
            }

            User teacher = userRepository.findByUsername("teacher").orElseThrow();
            User student = userRepository.findByUsername("student").orElseThrow();

            // Store bilingual text in a single field for demo data.
            // JSP will display the correct language based on current locale.
            Lecture week1 = ensureLecture(
                    lectureRepository,
                    List.of("Lecture 1: Intro|||講義1：簡介", "Week 1: Intro|||第1週：簡介"),
                    "Week 1: Intro|||第1週：簡介",
                    "Brief overview and course introduction.|||課程概覽與導論。"
            );
            Lecture week2 = ensureLecture(
                    lectureRepository,
                    List.of("Lecture 2: HTTP & REST|||講義2：HTTP 與 REST", "Week 2: HTTP & REST|||第2週：HTTP 與 REST"),
                    "Week 2: HTTP & REST|||第2週：HTTP 與 REST",
                    "Request/response, status codes, and RESTful design.|||請求/回應、狀態碼與 REST 設計。"
            );
            Lecture week3 = ensureLecture(
                    lectureRepository,
                    List.of("Lecture 3: MVC & JSP|||講義3：MVC 與 JSP", "Week 3: MVC & JSP|||第3週：MVC 與 JSP"),
                    "Week 3: MVC & JSP|||第3週：MVC 與 JSP",
                    "Spring MVC controllers, JSP rendering, and JSTL basics.|||Spring MVC 控制器、JSP 渲染與 JSTL 基礎。"
            );
            Lecture week4 = ensureLecture(
                    lectureRepository,
                    List.of("Lecture 4: Security Basics|||講義4：安全性基礎", "Week 4: Security Basics|||第4週：安全性基礎"),
                    "Week 4: Security Basics|||第4週：安全性基礎",
                    "Authentication, authorization, and CSRF.|||身分驗證、授權與 CSRF。"
            );

            Poll poll = pollRepository.findAll().stream().findFirst().orElseGet(() -> {
                Poll p = new Poll(
                        "Which topic should be introduced in the next class?|||下一節課要介紹哪個主題？",
                        "Option A|||選項 A",
                        "Option B|||選項 B",
                        "Option C|||選項 C",
                        "Option D|||選項 D",
                        "Option E|||選項 E"
                );
                return pollRepository.save(p);
            });

            // Ensure each lecture has at least one downloadable material (demo).
            // Files are stored on disk; DB stores metadata (fileName/filePath).
            ensureMaterial(courseMaterialRepository, week1, uploadDir,
                    "lecture1-notes.txt",
                    "Sample notes for Week 1.\n\nThis is a demo file generated on startup.\n",
                    "Week 1 notes|||第1週筆記",
                    LocalDateTime.now().minusDays(2)
            );
            ensureMaterial(courseMaterialRepository, week2, uploadDir,
                    "lecture2-notes.txt",
                    "Sample notes for Week 2.\n\nHTTP & REST quick notes.\n",
                    "HTTP & REST notes|||HTTP 與 REST 筆記",
                    LocalDateTime.now().minusDays(1)
            );
            ensureMaterial(courseMaterialRepository, week3, uploadDir,
                    "lecture3-notes.txt",
                    "Sample notes for Week 3.\n\nMVC & JSP quick notes.\n",
                    "MVC & JSP notes|||MVC 與 JSP 筆記",
                    LocalDateTime.now().minusHours(18)
            );
            ensureMaterial(courseMaterialRepository, week4, uploadDir,
                    "lecture4-notes.txt",
                    "Sample notes for Week 4.\n\nSecurity basics quick notes.\n",
                    "Security notes|||安全性筆記",
                    LocalDateTime.now().minusHours(12)
            );

            // Seed votes/comments only if empty to avoid duplicates.
            if (voteRepository.count() == 0) {
                voteRepository.save(new Vote(
                        3,
                        LocalDateTime.now().minusDays(1),
                        student,
                        poll
                ));
                voteRepository.save(new Vote(
                        5,
                        LocalDateTime.now().minusDays(2),
                        teacher,
                        poll
                ));
            }

            if (commentRepository.count() == 0) {
                commentRepository.save(new Comment(
                        "Great lecture! Thanks.|||講得太棒了！謝謝。",
                        LocalDateTime.now().minusDays(1),
                        student,
                        week1,
                        null
                ));

                commentRepository.save(new Comment(
                        "I have a question about the next steps.|||我想問下一步。",
                        LocalDateTime.now().minusHours(20),
                        teacher,
                        null,
                        poll
                ));
            }
        };
    }

    private static void ensureMaterial(
            CourseMaterialRepository courseMaterialRepository,
            Lecture lecture,
            String uploadDir,
            String fileName,
            String fileContent,
            String description,
            LocalDateTime uploadTime
    ) {
        if (!courseMaterialRepository.findByLectureOrderByUploadTimeDesc(lecture).isEmpty()) {
            return;
        }

        Path materialPath = Path.of(uploadDir).resolve(fileName).normalize();
        try {
            if (materialPath.getParent() != null) {
                Files.createDirectories(materialPath.getParent());
            }
            if (!Files.exists(materialPath)) {
                Files.writeString(materialPath, fileContent, StandardCharsets.UTF_8);
            }
        } catch (Exception ignored) {
            // If file system write fails, links will still show, but downloading may return 404.
        }

        courseMaterialRepository.save(new CourseMaterial(
                fileName,
                fileName,
                uploadTime,
                lecture,
                description
        ));
    }

    private static Lecture ensureLecture(
            LectureRepository lectureRepository,
            List<String> knownTitles,
            String desiredTitle,
            String desiredSummary
    ) {
        for (Lecture l : lectureRepository.findAll()) {
            if (l.getTitle() != null && knownTitles.contains(l.getTitle())) {
                if (!desiredTitle.equals(l.getTitle()) || !desiredSummary.equals(l.getSummary())) {
                    l.setTitle(desiredTitle);
                    l.setSummary(desiredSummary);
                    lectureRepository.save(l);
                }
                return l;
            }
        }

        return lectureRepository.save(new Lecture(desiredTitle, desiredSummary));
    }
}

