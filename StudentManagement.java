import java.util.*;
import java.util.stream.*;

/**
 * Student Management System - console application.
 * Demonstrates OOP, collections, streams, and input validation in Java.
 */
public class StudentManagement {

    static class Student {
        private final int id;
        private String name;
        private String course;
        private double cgpa;

        Student(int id, String name, String course, double cgpa) {
            if (cgpa < 0 || cgpa > 10) throw new IllegalArgumentException("CGPA must be between 0 and 10");
            this.id = id;
            this.name = name;
            this.course = course;
            this.cgpa = cgpa;
        }

        int getId() { return id; }
        String getName() { return name; }
        String getCourse() { return course; }
        double getCgpa() { return cgpa; }
        void setCgpa(double cgpa) {
            if (cgpa < 0 || cgpa > 10) throw new IllegalArgumentException("CGPA must be between 0 and 10");
            this.cgpa = cgpa;
        }

        @Override
        public String toString() {
            return String.format("%-4d %-15s %-8s %.2f", id, name, course, cgpa);
        }
    }

    private final Map<Integer, Student> students = new LinkedHashMap<>();
    private int nextId = 1;

    void add(String name, String course, double cgpa) {
        Student s = new Student(nextId++, name, course, cgpa);
        students.put(s.getId(), s);
    }

    boolean update(int id, double cgpa) {
        Student s = students.get(id);
        if (s == null) return false;
        s.setCgpa(cgpa);
        return true;
    }

    boolean delete(int id) { return students.remove(id) != null; }

    List<Student> topN(int n) {
        return students.values().stream()
                .sorted(Comparator.comparingDouble(Student::getCgpa).reversed())
                .limit(n).collect(Collectors.toList());
    }

    Map<String, Double> avgByCourse() {
        return students.values().stream().collect(
                Collectors.groupingBy(Student::getCourse, TreeMap::new,
                        Collectors.averagingDouble(Student::getCgpa)));
    }

    void print(Collection<Student> list) {
        System.out.println("ID   Name            Course   CGPA");
        System.out.println("-------------------------------------");
        list.forEach(System.out::println);
    }

    public static void main(String[] args) {
        StudentManagement sm = new StudentManagement();
        Scanner in = new Scanner(System.in);

        // sample data
        sm.add("Aarav", "CSE", 8.7);
        sm.add("Diya", "CSE", 9.1);
        sm.add("Kabir", "IT", 7.9);
        sm.add("Meera", "IT", 8.4);

        while (true) {
            System.out.println("\n1. Add  2. List  3. Update CGPA  4. Delete  5. Top 3  6. Avg by course  0. Exit");
            System.out.print("Choice: ");
            if (!in.hasNextLine()) break;
            String choice = in.nextLine().trim();
            try {
                switch (choice) {
                    case "1":
                        System.out.print("Name: "); String n = in.nextLine();
                        System.out.print("Course: "); String c = in.nextLine();
                        System.out.print("CGPA: "); double g = Double.parseDouble(in.nextLine());
                        sm.add(n, c, g);
                        System.out.println("Added.");
                        break;
                    case "2": sm.print(sm.students.values()); break;
                    case "3":
                        System.out.print("ID: "); int id = Integer.parseInt(in.nextLine());
                        System.out.print("New CGPA: "); double ng = Double.parseDouble(in.nextLine());
                        System.out.println(sm.update(id, ng) ? "Updated." : "Student not found.");
                        break;
                    case "4":
                        System.out.print("ID: ");
                        System.out.println(sm.delete(Integer.parseInt(in.nextLine())) ? "Deleted." : "Student not found.");
                        break;
                    case "5": sm.print(sm.topN(3)); break;
                    case "6": sm.avgByCourse().forEach((k, v) -> System.out.printf("%s: %.2f%n", k, v)); break;
                    case "0": System.out.println("Bye!"); return;
                    default: System.out.println("Invalid choice.");
                }
            } catch (NumberFormatException e) {
                System.out.println("Please enter a valid number.");
            } catch (IllegalArgumentException e) {
                System.out.println("Error: " + e.getMessage());
            }
        }
    }
}
