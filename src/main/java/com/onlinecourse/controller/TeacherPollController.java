package com.onlinecourse.controller;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.domain.Poll;
import com.onlinecourse.repo.CommentRepository;
import com.onlinecourse.repo.PollRepository;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/teacher/polls")
public class TeacherPollController {

    private final PollRepository pollRepository;
    private final CommentRepository commentRepository;

    public TeacherPollController(PollRepository pollRepository, CommentRepository commentRepository) {
        this.pollRepository = pollRepository;
        this.commentRepository = commentRepository;
    }

    @GetMapping
    public String polls(Model model) {
        List<Poll> polls = pollRepository.findAll();
        model.addAttribute("polls", polls);
        model.addAttribute("createForm", new CreatePollForm());
        return "teacher/polls";
    }

    @PostMapping("/create")
    public String create(
            @Valid @ModelAttribute("createForm") CreatePollForm form,
            BindingResult bindingResult
    ) {
        if (bindingResult.hasErrors()) {
            return "redirect:/teacher/polls";
        }

        Poll poll = new Poll(
                form.getQuestion().trim(),
                form.getOption1().trim(),
                form.getOption2().trim(),
                form.getOption3().trim(),
                form.getOption4().trim(),
                form.getOption5().trim()
        );
        pollRepository.save(poll);
        return "redirect:/teacher/polls";
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) {
        pollRepository.deleteById(id);
        return "redirect:/teacher/polls";
    }

    @GetMapping("/{id}")
    public String manage(@PathVariable Long id, Model model) {
        Poll poll = pollRepository.findById(id).orElseThrow();
        List<Comment> comments = commentRepository.findByPollOrderByCreatedAtAsc(poll);
        model.addAttribute("poll", poll);
        model.addAttribute("comments", comments);
        model.addAttribute("updateForm",
                new UpdatePollForm(poll.getQuestion(), poll.getOption1(), poll.getOption2(), poll.getOption3(), poll.getOption4(), poll.getOption5()));
        return "teacher/poll_manage";
    }

    @PostMapping("/{id}/update")
    public String update(
            @PathVariable Long id,
            @Valid @ModelAttribute("updateForm") UpdatePollForm form,
            BindingResult bindingResult
    ) {
        if (bindingResult.hasErrors()) {
            return "redirect:/teacher/polls/" + id;
        }

        Poll poll = pollRepository.findById(id).orElseThrow();
        poll.setQuestion(form.getQuestion().trim());
        poll.setOption1(form.getOption1().trim());
        poll.setOption2(form.getOption2().trim());
        poll.setOption3(form.getOption3().trim());
        poll.setOption4(form.getOption4().trim());
        poll.setOption5(form.getOption5().trim());
        pollRepository.save(poll);
        return "redirect:/teacher/polls/" + id;
    }

    @PostMapping("/{pollId}/comments/{commentId}/delete")
    public String deleteComment(
            @PathVariable Long pollId,
            @PathVariable Long commentId
    ) {
        Optional<Comment> commentOpt = commentRepository.findById(commentId);
        if (commentOpt.isPresent() && commentOpt.get().getPoll() != null
                && pollId.equals(commentOpt.get().getPoll().getId())) {
            commentRepository.delete(commentOpt.get());
        }
        return "redirect:/teacher/polls/" + pollId;
    }

    public static class CreatePollForm {
        @NotBlank
        private String question;

        @NotBlank
        private String option1;
        @NotBlank
        private String option2;
        @NotBlank
        private String option3;
        @NotBlank
        private String option4;
        @NotBlank
        private String option5;

        public String getQuestion() {
            return question;
        }

        public void setQuestion(String question) {
            this.question = question;
        }

        public String getOption1() {
            return option1;
        }

        public void setOption1(String option1) {
            this.option1 = option1;
        }

        public String getOption2() {
            return option2;
        }

        public void setOption2(String option2) {
            this.option2 = option2;
        }

        public String getOption3() {
            return option3;
        }

        public void setOption3(String option3) {
            this.option3 = option3;
        }

        public String getOption4() {
            return option4;
        }

        public void setOption4(String option4) {
            this.option4 = option4;
        }

        public String getOption5() {
            return option5;
        }

        public void setOption5(String option5) {
            this.option5 = option5;
        }
    }

    public static class UpdatePollForm {
        @NotBlank
        private String question;

        @NotBlank
        private String option1;
        @NotBlank
        private String option2;
        @NotBlank
        private String option3;
        @NotBlank
        private String option4;
        @NotBlank
        private String option5;

        public UpdatePollForm() {
        }

        public UpdatePollForm(String question, String option1, String option2, String option3, String option4, String option5) {
            this.question = question;
            this.option1 = option1;
            this.option2 = option2;
            this.option3 = option3;
            this.option4 = option4;
            this.option5 = option5;
        }

        public String getQuestion() {
            return question;
        }

        public void setQuestion(String question) {
            this.question = question;
        }

        public String getOption1() {
            return option1;
        }

        public void setOption1(String option1) {
            this.option1 = option1;
        }

        public String getOption2() {
            return option2;
        }

        public void setOption2(String option2) {
            this.option2 = option2;
        }

        public String getOption3() {
            return option3;
        }

        public void setOption3(String option3) {
            this.option3 = option3;
        }

        public String getOption4() {
            return option4;
        }

        public void setOption4(String option4) {
            this.option4 = option4;
        }

        public String getOption5() {
            return option5;
        }

        public void setOption5(String option5) {
            this.option5 = option5;
        }
    }
}

