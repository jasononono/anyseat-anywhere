/*
Classroom.pde

Classroom class definition
*/


class Classroom {


    // Fields

    PVector origin; // top-left corner of the classroom
    PVector size;
    
    ArrayList<Student> students;
    ArrayList<Seat> seats;
    ArrayList<Landmark> landmarks;

    // Constructors

    Classroom(int x, int y, int w, int h) {
        this.origin = new PVector(x, y);
        this.size = new PVector(w, h);
        
        this.students = new ArrayList<Student>();
        this.seats = new ArrayList<Seat>();
        this.landmarks = new ArrayList<Landmark>();
    }

    // Methods

    void draw() {
        for (Seat se : this.seats) {
            se.draw();
        }
        for (Landmark lm : this.landmarks) {
            lm.draw();
        }
        for (Student st : this.students) {
            st.draw();
        }
    } 


    void clear() {
        this.students.clear();
        this.seats.clear();
        this.landmarks.clear();
    }

    void add_student(String name) {
        this.students.add(new Student(name, this.students.size()));
    }

    void add_seat(int x, int y) {
        this.seats.add(new Seat(x, y, this.seats.size()));
    }

    void add_landmark(String name, int x, int y) {
        this.landmarks.add(new Landmark(name, x, y, this.landmarks.size()));
    }

    boolean in_bounds(PVector point) {
        if (point.x < this.origin.x || point.x > this.origin.x + this.size.x) {
            return false;
        }
        if (point.y < this.origin.y || point.y > this.origin.y + this.size.y) {
            return false;
        }
        return true;
    }
    
    // unseat all unanchored students
    void unseat_students() {
        for (Student st : room.students) {
            if (st.seat != null && !st.anchored) {
                st.seat.unassign_student();
                st.unassign_seat();
            }
        }
    }


}
