/*
Student.pde

Student class definition
*/


class Student {


    // Fields
    
    String name;
    int id; // 0-indexed
    ArrayList<Preference> preferences;

    Seat seat; // the seat that this student occupies
    boolean anchored; // student's location cannot be changed by thte arranger

    PVector entry_position;
    float entry_width; // width of the student's entry in the students panel

    // Constructors

    Student(String n, int i) {
        this.name = n;
        this.id = i;
        this.preferences = new ArrayList<Preference>();

        this.seat = null; // no assigned seat
        this.anchored = false;

        textSize(14);
        this.entry_position = new PVector(10, 30 + this.id*30);
        this.entry_width = textWidth(this.name) + 32; // calculate the entry width
    }

    // Methods

    void draw() {
        draw_entry();
    }

    // draw the student's entry in the students panel
    void draw_entry() {
        // bounding rectangle
        if (this.seat == null) {
            if (entry_hover == this.id) {
                stroke(col_hl1);
            } else {
                stroke(col_bg3);
            }
            fill(col_bg2);
        } else {
            stroke(col_bg3);
            fill(col_bg3);
        }
        strokeWeight(2);
        rect(this.entry_position.x, this.entry_position.y-12, this.entry_width, 24);

        // id number
        fill(col_bg4);
        textAlign(CENTER, CENTER);
        text(nf(this.id+1), this.entry_position.x+12, this.entry_position.y);

        // name label
        if (this.seat == null) {
            fill(col_fg0);
        } else {
            fill(col_bg4);
        }
        textAlign(LEFT, CENTER);
        text(this.name, this.entry_position.x+24, this.entry_position.y);
    }

    void assign_seat(Seat s) {
        this.seat = s;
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
        textSize(14);
        this.entry_width = textWidth(this.name) + 32; // calculate the entry width
    }

    // checks whether a point touches the student's entry
    boolean touching_entry(PVector point) {
        if (point.x < this.entry_position.x || point.x > this.entry_position.x + this.entry_width) {
            return false;
        }
        if (point.y < this.entry_position.y-12 || point.y > this.entry_position.y+12) {
            return false;
        }
        return true;
    }


}