package com.onlinecourse.controller;

import com.onlinecourse.domain.User;
import com.onlinecourse.repo.UserRepository;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.context.MessageSource;
import org.springframework.context.i18n.LocaleContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.util.Locale;

@Controller
public class UserProfileController {

    private final UserRepository userRepository;
    private final MessageSource messageSource;

    public UserProfileController(UserRepository userRepository, MessageSource messageSource) {
        this.userRepository = userRepository;
        this.messageSource = messageSource;
    }

    @GetMapping("/user/profile")
    public String profile(@AuthenticationPrincipal User user, Model model) {
        User dbUser = userRepository.findByUsername(user.getUsername()).orElseThrow();

        ProfileForm form = new ProfileForm();
        form.setFullName(dbUser.getFullName());
        form.setEmail(dbUser.getEmail());
        form.setPhone(dbUser.getPhone());

        model.addAttribute("profileForm", form);
        return "user/profile";
    }

    @PostMapping("/user/profile")
    public String updateProfile(
            @AuthenticationPrincipal User user,
            @Valid @ModelAttribute("profileForm") ProfileForm form,
            BindingResult bindingResult,
            RedirectAttributes redirectAttributes
    ) {
        if (bindingResult.hasErrors()) {
            return "user/profile";
        }

        User dbUser = userRepository.findByUsername(user.getUsername()).orElseThrow();
        dbUser.setFullName(form.getFullName().trim());
        dbUser.setEmail(form.getEmail().trim());
        dbUser.setPhone(form.getPhone().trim());

        userRepository.save(dbUser);
        Locale locale = LocaleContextHolder.getLocale();
        redirectAttributes.addFlashAttribute("message",
                messageSource.getMessage("profile.updated", null, locale));
        return "redirect:/user/profile";
    }

    public static class ProfileForm {
        @NotBlank
        private String fullName;

        @Email
        @NotBlank
        private String email;

        @NotBlank
        private String phone;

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
    }
}

