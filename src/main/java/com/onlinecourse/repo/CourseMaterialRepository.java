package com.onlinecourse.repo;

import com.onlinecourse.domain.CourseMaterial;
import com.onlinecourse.domain.Lecture;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CourseMaterialRepository extends JpaRepository<CourseMaterial, Long> {
    List<CourseMaterial> findByLectureOrderByUploadTimeDesc(Lecture lecture);
}

