package com.example.school;

public class Main {
    public static void main(String[] args) {
        // 
        Language english = new Language(1, "English");
        Language french = new Language(2, "French");

        Teacher t1 = new Teacher(1, "Ahmed", 8000, english);
        Teacher t2 = new Teacher(2, "Mona", 7500, english);
        Teacher t3 = new Teacher(3, "Sara", 7000, french);

        english.addTeacher(t1);
        english.addTeacher(t2);
        french.addTeacher(t3);

        System.out.println("Teachers who teach English:");
        english.getTeachers().forEach(teacher -> System.out.println("- " + teacher.getName()));

        System.out.println("\n" + t3.getName() + " teaches " + t3.getLanguage().getName());
    }
}
