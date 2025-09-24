package com.yourname.hospital;

import java.util.HashSet;
import java.util.Set;

public class Doctor {
    private int id;
    private String name;
    private double salary;

    
    private Set<Patient> patients = new HashSet<>();

    public Doctor(int id, String name, double salary) {
        this.id = id;
        this.name = name;
        this.salary = salary;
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

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }

    public Set<Patient> getPatients() {
        return patients;
    }

    public void addPatient(Patient patient) {
        patients.add(patient);
        patient.getDoctors().add(this); 
    }
}
