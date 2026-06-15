package com.school.student.dao;

import com.school.student.model.Student;
import java.util.List;

public interface StudentDAO {
    Student findById(int id);
    List<Student> findAll();
    void save(Student student);
    void update(Student student);
    void delete(int id);
}
