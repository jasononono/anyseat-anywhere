/*
Classroom.pde

Classroom class definition
*/


class Classroom {


    // Fields
    
    ArrayList<Student> students;

    // Constructors

    Classroom() {
        students = new ArrayList<Student>();
    }

    // Methods

    void draw() {
        for (Student s : students) {
            s.draw();
        }
    }

    void add_student(String name) {
        students.add(new Student(name, students.size()));
    }


}