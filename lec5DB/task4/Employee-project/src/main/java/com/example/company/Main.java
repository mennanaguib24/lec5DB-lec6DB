package com.example.company;

public class Main {
    public static void main(String[] args) {
        
        Phone phone1 = new Phone(1, "01012345678");

        
        Employee emp1 = new Employee(1, "Ali", 28, phone1);

        
        phone1.setEmployee(emp1);

        
        System.out.println(emp1.getName() + " has phone number: " + emp1.getPhone().getPhoneNumber());
        System.out.println("Phone " + phone1.getPhoneNumber() + " belongs to employee: " + phone1.getEmployee().getName());
    }
}
