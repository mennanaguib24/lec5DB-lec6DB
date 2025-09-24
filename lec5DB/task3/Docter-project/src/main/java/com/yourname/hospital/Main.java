package com.yourname.hospital;

public class Main {
    public static void main(String[] args) {
        Doctor d1 = new Doctor(1, "Dr. Ahmed", 10000);
        Doctor d2 = new Doctor(2, "Dr. Mona", 12000);

        Patient p1 = new Patient(1, "Ali", 25);
        Patient p2 = new Patient(2, "Sara", 30);

        
        d1.addPatient(p1);
        d1.addPatient(p2);

        d2.addPatient(p1);

        
        System.out.println(d1.getName() + " has patients: ");
        d1.getPatients().forEach(p -> System.out.println("- " + p.getName()));

        System.out.println(p1.getName() + " is treated by doctors: ");
        p1.getDoctors().forEach(doc -> System.out.println("- " + doc.getName()));
    }
}
