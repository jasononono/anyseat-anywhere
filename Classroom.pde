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
    
    PImage classroom_img; // background image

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
        if (this.classroom_img != null) {
            image(this.classroom_img, this.origin.x, this.origin.y);
        }
        for (Seat se : this.seats) {
            se.draw(255); // draw with no transparency
        }
        for (Landmark lm : this.landmarks) {
            lm.draw(255); // draw with no transparency
        }
    }

    // draw students in reverse order (higher index below other ones)
    void draw_students() {
        for (int i = this.students.size()-1; i >= 0; i--) {
            this.students.get(i).draw();
        }
    } 

    // clears all students, seats, and landmarks
    void clear() {
        this.students.clear();
        this.seats.clear();
        this.landmarks.clear();
    }
    
    // add & delete functions

    void add_student(String name) {
        this.students.add(new Student(name, this.students.size()));
    }

    void add_seat(int x, int y) {
        this.seats.add(new Seat(x, y, this.seats.size()));
    }

    void add_landmark(String name, int x, int y) {
        this.landmarks.add(new Landmark(name, x, y, this.landmarks.size()));
    }
    
    void delete_student(int id) {
        this.students.remove(id);
        
        // update all stored ids and preferences
        for (int i = 0; i < this.students.size(); i++) {
            Student st = this.students.get(i);
            st.id = i;
            st.entry_position = new PVector(10, 50 + i*26); // recalculate entry position in the left panel
            
            // update all preferences of the student, and delete ones associated with the deleted student
            int j = 0; // loop through the preferences with this variable
            while (j < st.preferences.size()) {
                Preference p = st.preferences.get(j);
                if (!p.target.equals("Student")) {
                    j++; // skip this preference
                } else if (p.id == id) { // otherwise, if the target is the deleted student
                    st.preferences.remove(j);
                } else {
                    if (p.id > id) { // if the target student was a part of the id shift (id greater than the deleted student)
                        p.id--;
                    }
                    j++; // move on to next preference
                }
            }
        }
    }
    
    void delete_seat(int id) {
        this.seats.remove(id);
        
        // update all stored ids
        for (int i = 0; i < this.seats.size(); i++) {
            this.seats.get(i).id = i;
        }
    }

    void delete_landmark(int id) {
        this.landmarks.remove(id);
        
        // update all stored ids
        for (int i = 0; i < this.landmarks.size(); i++) {
            this.landmarks.get(i).id = i;
        }
        
        // update all preferences of the student, and delete ones associated with the deleted landmark
        for (int i = 0; i < this.students.size(); i++) {
            Student st = this.students.get(i);
  
            int j = 0; // loop through the preferences with this variable
            while (j < st.preferences.size()) {
                Preference p = st.preferences.get(j);
                if (!p.target.equals("Landmark")) {
                    j++; // skip this preference
                } else if (p.id == id) { // otherwise, if the target is the deleted landmark
                    st.preferences.remove(j);
                } else {
                    if (p.id > id) { // if the target landmark was a part of the id shift (id greater than the deleted landmark)
                        p.id--;
                    }
                    j++; // move on to next preference
                }
            }
        }
    }

    // checks whether a point on screen is in the classroom window's boundaries
    boolean in_bounds(PVector point) {
        if (point.x < this.origin.x || point.x > this.origin.x + this.size.x) {
            return false; // x coordinate outside of bounds
        }
        if (point.y < this.origin.y || point.y > this.origin.y + this.size.y) {
            return false; // y coordinate outside of bounds
        }
        return true;
    }
    
    // unseat all unanchored students
    void unseat_students() {
        for (Student st : this.students) {
            if (st.seat != null && !st.anchored) {
                // both the seat and the student's status must be changed
                st.seat.unassign_student();
                st.unassign_seat();
            }
        }
    }

    // unseat ALL students (including anchored ones)
    void unseat_all_students() {
        for (Student st : this.students) {
            if (st.seat != null) {
                // both the seat and the student's status must be changed
                st.seat.unassign_student();
                st.unassign_seat();
                if (st.anchored) {
                    st.toggle_anchor();
                }
            }
        }
    }
    
    // clear all students
    void clear_students() {
        this.unseat_all_students();
        this.students = new ArrayList<Student>(); // clear the actual array
    }
    
    // load classroom layout image
    void load_layout(String file_name) {
        classroom_img = loadImage(file_name);
        if (classroom_img == null) {
            dialogue.show("The image could not be loaded.");
            return;
        }
        
        // rescale the image to fit inside the classroom window
        // it must fit both vertically and horizontally, so take the minimum required scale factor
        float scale_factor = min(this.size.x / classroom_img.width, this.size.y / classroom_img.height);
        classroom_img.resize(int(classroom_img.width * scale_factor), int(classroom_img.height * scale_factor));
    }
    
    // clear and load a new list of students from a txt file
    void load_students(String file_name) {
        String[] lines = loadStrings(file_name);
        if (lines == null) {
            dialogue.show("The student names could not be loaded.");
            return;
        }
        
        this.clear_students();
        for (String line : lines) {
            this.add_student(line);
        }
    }
    

}
