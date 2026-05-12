package com.onlinecourse.controller;

import com.onlinecourse.domain.CourseMaterial;
import com.onlinecourse.repo.CourseMaterialRepository;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.beans.factory.annotation.Value;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

@Controller
public class CourseMaterialController {

    private final CourseMaterialRepository courseMaterialRepository;
    private final String uploadDir;

    public CourseMaterialController(
            CourseMaterialRepository courseMaterialRepository,
            @Value("${app.upload.dir}") String uploadDir
    ) {
        this.courseMaterialRepository = courseMaterialRepository;
        this.uploadDir = uploadDir;
    }

    @GetMapping("/materials/{id}/download")
    public ResponseEntity<Resource> download(@PathVariable Long id) {
        CourseMaterial mat = courseMaterialRepository.findById(id).orElse(null);
        if (mat == null) {
            return ResponseEntity.notFound().build();
        }

        try {
            String storedPath = mat.getFilePath();
            if (storedPath == null) {
                return ResponseEntity.notFound().build();
            }

            // Normalize path: storedPath might include the uploadDir prefix (older seeds).
            String normalizedStoredPath = storedPath.replace("\\", "/");
            String normalizedUploadDir = uploadDir.replace("\\", "/").replaceAll("/+$", "");
            if (normalizedStoredPath.startsWith(normalizedUploadDir + "/")) {
                normalizedStoredPath = normalizedStoredPath.substring((normalizedUploadDir + "/").length());
            }

            Path file = Path.of(uploadDir).resolve(normalizedStoredPath).normalize();
            if (!Files.exists(file) || Files.isDirectory(file)) {
                return ResponseEntity.notFound().build();
            }

            Resource resource = new UrlResource(file.toUri());
            String fileName = mat.getFileName() == null ? "download" : mat.getFileName();

            String encodedFileName = URLEncoder.encode(fileName, StandardCharsets.UTF_8);
            return ResponseEntity.ok()
                    .contentType(MediaType.APPLICATION_OCTET_STREAM)
                    .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + encodedFileName + "\"")
                    .body(resource);
        } catch (Exception e) {
            return ResponseEntity.notFound().build();
        }
    }
}

