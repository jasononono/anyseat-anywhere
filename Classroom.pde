/*
Classroom.pde

Classroom class definition
*/


class Classroom {


    // Fields
    
    ArrayList<Student> students;
    ArrayList<Seat> seats;
    ArrayList<Landmark> landmarks;

    // Constructors

    Classroom() {
        students = new ArrayList<Student>();
        seats = new ArrayList<Seat>();
        landmarks = new ArrayList<Landmark>();
    }

    // Methods

    void draw() {
        for (Student st : students) {
            st.draw();
        }
    }

    void add_student(String name) {
        students.add(new Student(name, students.size()));
    }


}