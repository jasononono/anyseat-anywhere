/*
Student.pde

Student class definition
*/


class Student {


    // Fields
    
    String name;
    int id;
    ArrayList<Preference> preferences;

    Seat seat; // the seat that this student occupies
    boolean anchored; // whether student's location cannot be changed by the arranger

    PVector entry_position;
    float entry_width; // width of the student's entry in the students panel

    String attendance; // in {"Present", "Absent"}

    // Constructors

    Student(String n, int i) {
        this.name = n;
        this.id = i;
        this.preferences = new ArrayList<Preference>();

        this.seat = null; // no assigned seat
        this.anchored = false;

        textSize(12);
        this.entry_position = new PVector(10, 50 + this.id*26);
        this.entry_width = textWidth(this.name) + 32; // calculate the entry width

        this.attendance = "Present";
    }

    // Methods

    void draw() {
        this.draw_entry();
        if (this.seat != null) {
            this.draw_nametag();
        }
    }

    // draw the student's entry in the students panel
    void draw_entry() {
        PVector topleft = new PVector(this.entry_position.x, this.entry_position.y-10);

        // bounding rectangle
        if (this.seat == null) {
            if (selected_student == this.id) {
                stroke(col_red0);
            } else if (student_hover == this.id) {
                stroke(col_blue0);
            } else {
                stroke(col_bg3);
            }
            fill(col_bg2);
        } else {
            stroke(col_bg3);
            fill(col_bg3);
        }
        strokeWeight(1.5);
        rect(topleft.x, topleft.y, this.entry_width, 20);

        // id number
        textSize(12);
        fill(col_bg4);
        textAlign(CENTER, CENTER);
        text(nf(this.id+1), topleft.x+10, this.entry_position.y);

        // name label
        if (this.seat == null) {
            fill(col_fg0);
        } else {
            fill(col_bg4);
        }
        textAlign(LEFT, CENTER);
        text(this.name, topleft.x+19, this.entry_position.y);
        
        // attendance indicator
        if (this.attendance == "Present") {
            fill(col_green0);
        } else if (this.attendance == "Excused") {
            fill(col_yellow0); 
        } else if (this.attendance == "Absent") {
            fill(col_red0);
        } else {
            fill(0, 0, 0, 0); // this should never happen, but just in case
        }
        noStroke();
        triangle(topleft.x + this.entry_width-10, topleft.y+2,
                 topleft.x + this.entry_width-2, topleft.y+2,
                 topleft.x + this.entry_width-2, topleft.y+10);
    }

    // draw the student's seated nametag on the classroom screen
    void draw_nametag() {
        PVector topleft = new PVector(this.seat.position.x - this.entry_width/2, this.seat.position.y-10);

        // bounding rectangle
        if (selected_student == this.id) {
            stroke(col_red0);
        } else if (student_hover == this.id) {
            stroke(col_blue0);
        } else {
            stroke(col_bg3);
        }
        fill(col_bg2);
        strokeWeight(1.5);
        rect(topleft.x, topleft.y, this.entry_width, 20);

        // id number
        textSize(12);
        fill(col_bg4);
        textAlign(CENTER, CENTER);
        text(nf(this.id+1), topleft.x+10, this.seat.position.y);

        // name label
        fill(col_fg0);
        textAlign(LEFT, CENTER);
        text(this.name, topleft.x+19, this.seat.position.y);

        // anchor icon
        if (this.anchored) {
            image(lock_img, topleft.x + this.entry_width-12, topleft.y+20-10);
        }
        
        // attendance indicator
        if (this.attendance == "Present") {
            fill(col_green0);
        } else if (this.attendance == "Excused") {
            fill(col_yellow0); 
        } else if (this.attendance == "Absent") {
            fill(col_red0);
        } else {
            fill(0, 0, 0, 0); // this should never happen, but just in case
        }
        noStroke();
        triangle(topleft.x + this.entry_width-10, topleft.y+2,
                 topleft.x + this.entry_width-2, topleft.y+2,
                 topleft.x + this.entry_width-2, topleft.y+10);
    }

    void assign_seat(Seat se) {
        this.seat = se;
    }

    void unassign_seat() {
        this.seat = null;
        this.anchored = false;
    }

    void toggle_anchor() {
        this.anchored = !this.anchored;
    }
    
    // set name and recalculate entry width
    void set_name(String n) {
        this.name = n;
        textSize(12);
        this.entry_width = textWidth(this.name) + 32; // calculate the entry width
    }

    // checks whether a point touches the student's entry/nametag
    boolean touching(PVector point) {
        PVector topleft;
        if (this.seat == null) {
            topleft = new PVector(this.entry_position.x, this.entry_position.y-12);
        } else {
            topleft = new PVector(this.seat.position.x - this.entry_width/2, this.seat.position.y-12);
        }
        if (point.x < topleft.x || point.x > topleft.x + this.entry_width) {
            return false;
        }
        if (point.y < topleft.y || point.y > topleft.y+24) {
            return false;
        }
        return true;
    }


}
