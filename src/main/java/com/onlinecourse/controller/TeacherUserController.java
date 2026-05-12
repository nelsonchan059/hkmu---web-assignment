package com.onlinecourse.controller;

import com.onlinecourse.domain.Role;
import com.onlinecourse.domain.User;
import com.onlinecourse.repo.UserRepository;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/teacher/users")
public class TeacherUserController {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public TeacherUserController(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping
    public String users(Model model) {
        List<User> users = userRepository.findAll();
        model.addAttribute("users", users);
        model.addAttribute("createForm", new CreateUserForm());
        return "teacher/users";
    }

    @PostMapping("/create")
    public String create(
            @Valid @ModelAttribute("createForm") CreateUserForm form,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes
    ) {
        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Invalid input.");
            return "redirect:/teacher/users";
        }

        if (userRepository.existsByUsername(form.getUsername())) {
            redirectAttributes.addFlashAttribute("error", "Username already exists.");
            return "redirect:/teacher/users";
        }

        Role role = Role.valueOf(form.getRole());
        User user = new User(
                form.getUsername(),
                passwordEncoder.encode(form.getPassword()),
                form.getFullName(),
                form.getEmail(),
                form.getPhone(),
                role
        );
        userRepository.save(user);
        return "redirect:/teacher/users";
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) {
        userRepository.deleteById(id);
        return "redirect:/teacher/users";
    }

    @PostMapping("/{id}/update")
    public String update(
            @PathVariable Long id,
            @Valid @ModelAttribute("updateForm") UpdateUserForm form,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes
    ) {
        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Invalid input.");
            return "redirect:/teacher/users";
        }

        User dbUser = userRepository.findById(id).orElseThrow();
        dbUser.setFullName(form.getFullName().trim());
        dbUser.setEmail(form.getEmail().trim());
        dbUser.setPhone(form.getPhone().trim());
        dbUser.setRole(Role.valueOf(form.getRole()));

        if (form.getPassword() != null && !form.getPassword().trim().isEmpty()) {
            dbUser.setPassword(passwordEncoder.encode(form.getPassword().trim()));
        }

        userRepository.save(dbUser);
        return "redirect:/teacher/users";
    }

    public static class CreateUserForm {
        @NotBlank
        private String username;

        @NotBlank
        private String password;

        @NotBlank
        private String fullName;

        @Email
        @NotBlank
        private String email;

        @NotBlank
        private String phone;

        @NotBlank
        private String role = Role.STUDENT.name();

        public String getUsername() {
            return username;
        }

        public void setUsername(String username) {
            this.username = username;
        }

        public String getPassword() {
            return password;
        }

        public void setPassword(String password) {
            this.password = password;
        }

        public String getFullName() {
            return fullName;
        }

        public void setFullName(String fullName) {
            this.fullName = fullName;
        }

        public String getEmail() {
            return email;
        }

        public void setEmail(String email) {
            this.email = email;
        }

        public String getPhone() {
            return phone;
        }

        public void setPhone(String phone) {
            this.phone = phone;
        }

        public String getRole() {
            return role;
        }

        public void setRole(String role) {
            this.role = role;
        }
    }

    public static class UpdateUserForm {
        @NotBlank
        private String fullName;

        @Email
        @NotBlank
        private String email;

        @NotBlank
        private String phone;

        @NotBlank
        private String role;

        // Optional: if blank, keep existing password.
        private String password;

        public String getFullName() {
            return fullName;
        }

        public void setFullName(String fullName) {
            this.fullName = fullName;
        }

        public String getEmail() {
            return email;
        }

        public void setEmail(String email) {
            this.email = email;
        }

        public String getPhone() {
            return phone;
        }

        public void setPhone(String phone) {
            this.phone = phone;
        }

        public String getRole() {
            return role;
        }

        public void setRole(String role) {
            this.role = role;
        }

        public String getPassword() {
            return password;
        }

        public void setPassword(String password) {
            this.password = password;
        }
    }
}

