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
    
    PImage classroom_img;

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
            se.draw(255);
        }
        for (Landmark lm : this.landmarks) {
            lm.draw(255);
        }
    }

    // draw students in reverse order (higher index below other ones)
    void draw_students() {
        for (int i = this.students.size()-1; i >= 0; i--) {
            this.students.get(i).draw();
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
        for (Student st : this.students) {
            if (st.seat != null && !st.anchored) {
                st.seat.unassign_student();
                st.unassign_seat();
            }
        }
    }
    
    // clear all students
    void clear_students() {
        for (Student st : this.students) {
            if (st.seat != null) {
                st.seat.unassign_student();
                st.unassign_seat();
            }
        }
        this.students = new ArrayList<Student>();
    }
    
    // load classroom layout image
    void load_layout(String file_name) {
        if (!valid_file(file_name)) {
            return;
        }
        classroom_img = loadImage(file_name);
        if (classroom_img == null) {
            dialogue.show("The image could not be loaded.");
            return;
        }
        
        // rescale the image to fit inside the classroom screen
        float scale_factor = min(this.size.x / classroom_img.width, this.size.y / classroom_img.height);
        classroom_img.resize(int(classroom_img.width * scale_factor), int(classroom_img.height * scale_factor));
    }
    
    void load_students(String file_name) {
        if (!valid_file(file_name)) {
            return;
        }
        String[] lines = loadStrings(file_name);
        if (lines == null) {
            dialogue.show("The student names could not be loaded.");
            return;
        }
        
        this.clear_students();
        for (String line : lines) {
            this.add_student(line);
        }
        
        this.assign_scenarios("user_data/scenarios.txt");
    }
    
    void assign_scenarios(String file_name) {
        String[] lines = loadStrings(file_name);

        if (lines == null) {
            dialogue.show("The scenarios could not be loaded.");
            return;
        }

        ArrayList<String> available_scenarios = new ArrayList<String>();

        for (String line : lines) {
            if (!line.trim().equals("")) {
                available_scenarios.add(line.trim());
            }
        }

        // Clear any scenarios assigned previously
        for (Student st : this.students) {
            st.scenario = "";
        }

        // Randomly assign scenarios without repeats
        for (Student st : this.students) {
            if (available_scenarios.size() == 0) {
                break;
            }

            int random_index = int(random(available_scenarios.size()));
            st.scenario = available_scenarios.get(random_index);
            available_scenarios.remove(random_index);
        }
    }

}
