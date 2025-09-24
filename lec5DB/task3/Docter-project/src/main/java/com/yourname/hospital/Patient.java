package com.yourname.hospital;

import java.util.HashSet;
import java.util.Set;

public class Patient {
    private int id;
    private String name;
    private int age;

    
    private Set<Doctor> doctors = new HashSet<>();

    public Patient(int id, String name, int age) {
        this.id = id;
        this.name = name;
        this.age = age;
    }

    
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

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public Set<Doctor> getDoctors() {
        return doctors;
    }

    public void addDoctor(Doctor doctor) {
        doctors.add(doctor);
        doctor.getPatients().add(this); 
    }
}
