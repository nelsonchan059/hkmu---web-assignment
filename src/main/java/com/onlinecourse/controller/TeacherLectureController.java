package com.onlinecourse.controller;

import com.onlinecourse.domain.Comment;
import com.onlinecourse.domain.CourseMaterial;
import com.onlinecourse.domain.Lecture;
import com.onlinecourse.repo.CommentRepository;
import com.onlinecourse.repo.CourseMaterialRepository;
import com.onlinecourse.repo.LectureRepository;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Controller
@RequestMapping("/teacher/lectures")
public class TeacherLectureController {

    private final LectureRepository lectureRepository;
    private final CourseMaterialRepository courseMaterialRepository;
    private final CommentRepository commentRepository;

    @Value("${app.upload.dir}")
    private String uploadDir;

    public TeacherLectureController(
            LectureRepository lectureRepository,
            CourseMaterialRepository courseMaterialRepository,
            CommentRepository commentRepository
    ) {
        this.lectureRepository = lectureRepository;
        this.courseMaterialRepository = courseMaterialRepository;
        this.commentRepository = commentRepository;
    }

    @GetMapping
    public String lectures(Model model) {
        List<Lecture> lectures = lectureRepository.findAll();
        model.addAttribute("lectures", lectures);
        model.addAttribute("createForm", new CreateLectureForm());
        return "teacher/lectures";
    }

    @PostMapping("/create")
    public String create(
            @Valid @ModelAttribute("createForm") CreateLectureForm form,
            BindingResult bindingResult
    ) {
        if (bindingResult.hasErrors()) {
            return "redirect:/teacher/lectures";
        }
        lectureRepository.save(new Lecture(form.getTitle().trim(), form.getSummary().trim()));
        return "redirect:/teacher/lectures";
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) {
        lectureRepository.deleteById(id);
        return "redirect:/teacher/lectures";
    }

    @GetMapping("/{id}")
    public String manage(@PathVariable Long id, Model model) {
        Lecture lecture = lectureRepository.findById(id).orElseThrow();
        List<CourseMaterial> materials = courseMaterialRepository.findByLectureOrderByUploadTimeDesc(lecture);
        List<Comment> comments = commentRepository.findByLectureOrderByCreatedAtAsc(lecture);

        model.addAttribute("lecture", lecture);
        model.addAttribute("materials", materials);
        model.addAttribute("comments", comments);
        model.addAttribute("updateForm", new UpdateLectureForm(lecture.getTitle(), lecture.getSummary()));
        model.addAttribute("materialForm", new AddMaterialForm());
        return "teacher/lecture_manage";
    }

    @PostMapping("/{id}/update")
    public String update(
            @PathVariable Long id,
            @Valid @ModelAttribute("updateForm") UpdateLectureForm form,
            BindingResult bindingResult
    ) {
        if (bindingResult.hasErrors()) {
            return "redirect:/teacher/lectures/" + id;
        }

        Lecture lecture = lectureRepository.findById(id).orElseThrow();
        lecture.setTitle(form.getTitle().trim());
        lecture.setSummary(form.getSummary().trim());
        lectureRepository.save(lecture);
        return "redirect:/teacher/lectures/" + id;
    }

    @PostMapping("/{lectureId}/materials/create")
    public String addMaterial(
            @PathVariable Long lectureId,
            @Valid @ModelAttribute("materialForm") AddMaterialForm form,
            BindingResult bindingResult
    ) {
        if (bindingResult.hasErrors()) {
            return "redirect:/teacher/lectures/" + lectureId;
        }

        Lecture lecture = lectureRepository.findById(lectureId).orElseThrow();
        String fileName = form.getFileName().trim();
        String filePath = (form.getFilePath() == null || form.getFilePath().trim().isEmpty())
                ? fileName
                : form.getFilePath().trim();

        courseMaterialRepository.save(
                new CourseMaterial(
                        fileName,
                        filePath,
                        LocalDateTime.now(),
                        lecture,
                        form.getDescription() == null ? "" : form.getDescription().trim()
                )
        );
        return "redirect:/teacher/lectures/" + lectureId;
    }

    @PostMapping("/{lectureId}/materials/upload")
    public String uploadMaterial(
            @PathVariable Long lectureId,
            @RequestParam("file") MultipartFile file,
            @RequestParam(value = "description", required = false) String description
    ) {
        if (file == null || file.isEmpty()) {
            return "redirect:/teacher/lectures/" + lectureId;
        }

        Lecture lecture = lectureRepository.findById(lectureId).orElseThrow();

        String originalName = file.getOriginalFilename();
        String safeOriginalName = (originalName == null || originalName.trim().isEmpty())
                ? "material"
                : originalName.replace("\\", "/").substring(originalName.replace("\\", "/").lastIndexOf('/') + 1).trim();

        // Store file under uploads/ with a unique name to avoid collisions.
        String storedName = UUID.randomUUID() + "-" + safeOriginalName;

        try {
            Path baseDir = Path.of(uploadDir).normalize();
            Files.createDirectories(baseDir);
            Path target = baseDir.resolve(storedName).normalize();
            file.transferTo(target);
        } catch (Exception e) {
            return "redirect:/teacher/lectures/" + lectureId;
        }

        courseMaterialRepository.save(
                new CourseMaterial(
                        safeOriginalName,
                        storedName,
                        LocalDateTime.now(),
                        lecture,
                        description == null ? "" : description.trim()
                )
        );

        return "redirect:/teacher/lectures/" + lectureId;
    }

    @PostMapping("/{lectureId}/materials/{materialId}/delete")
    public String deleteMaterial(
            @PathVariable Long lectureId,
            @PathVariable Long materialId
    ) {
        Optional<CourseMaterial> materialOpt = courseMaterialRepository.findById(materialId);
        if (materialOpt.isPresent() && materialOpt.get().getLecture() != null
                && lectureId.equals(materialOpt.get().getLecture().getId())) {
            courseMaterialRepository.delete(materialOpt.get());
        }
        return "redirect:/teacher/lectures/" + lectureId;
    }

    @PostMapping("/{lectureId}/comments/{commentId}/delete")
    public String deleteComment(
            @PathVariable Long lectureId,
            @PathVariable Long commentId
    ) {
        Optional<Comment> commentOpt = commentRepository.findById(commentId);
        if (commentOpt.isPresent() && commentOpt.get().getLecture() != null
                && lectureId.equals(commentOpt.get().getLecture().getId())) {
            commentRepository.delete(commentOpt.get());
        }
        return "redirect:/teacher/lectures/" + lectureId;
    }

    public static class CreateLectureForm {
        @NotBlank
        private String title;

        @NotBlank
        private String summary;

        public String getTitle() {
            return title;
        }

        public void setTitle(String title) {
            this.title = title;
        }

        public String getSummary() {
            return summary;
        }

        public void setSummary(String summary) {
            this.summary = summary;
        }
    }

    public static class UpdateLectureForm {
        @NotBlank
        private String title;

        @NotBlank
        private String summary;

        public UpdateLectureForm() {
        }

        public UpdateLectureForm(String title, String summary) {
            this.title = title;
            this.summary = summary;
        }

        public String getTitle() {
            return title;
        }

        public void setTitle(String title) {
            this.title = title;
        }

        public String getSummary() {
            return summary;
        }

        public void setSummary(String summary) {
            this.summary = summary;
        }
    }

    public static class AddMaterialForm {
        @NotBlank
        private String fileName;

        // optional
        private String filePath;

        private String description;

        public String getFileName() {
            return fileName;
        }

        public void setFileName(String fileName) {
            this.fileName = fileName;
        }

        public String getFilePath() {
            return filePath;
        }

        public void setFilePath(String filePath) {
            this.filePath = filePath;
        }

        public String getDescription() {
            return description;
        }

        public void setDescription(String description) {
            this.description = description;
        }
    }
}

