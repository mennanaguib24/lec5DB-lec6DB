package com.example.school;

import java.util.HashSet;
import java.util.Set;

public class Language {
    private int id;
    private String name;

    
    private Set<Teacher> teachers = new HashSet<>();

    public Language(int id, String name) {
        this.id = id;
        this.name = name;
    }

    // Getters & Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Set<Teacher> getTeachers() {
        return teachers;
    }

    public void addTeacher(Teacher teacher) {
        teachers.add(teacher);
        teacher.setLanguage(this);
    }
}
