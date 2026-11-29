/*
Student.pde

Student class definition
*/


class Student {


    // Fields
    
    String name;
    int id; // 1-indexed
    ArrayList<Preference> preferences;

    Seat seat; // the seat that this student occupies
    PVector position;

    // Constructors

    Student(String n, int i) {
        this.name = n;
        this.id = i;
        this.preferences = new ArrayList<Preference>();

        this.seat = null; // no assigned seat
    }

    // Methods

    void draw() {
        draw_entry();
    }

    // draw the student's entry in the students panel
    void draw_entry() {
        PVector position = new PVector(10, 30 + this.id*30);
        
        textSize(14);
        float width = textWidth(this.name) + 32; // calculate the width of the entry

        // bounding rectangle
        if (this.seat == null) {
            stroke(col_bg3);
            fill(col_bg2);
        } else {
            stroke(col_bg3);
            fill(col_bg3);
        }
        strokeWeight(2);
        rect(position.x, position.y-12, width, 24);

        // id number
        fill(col_bg4);
        textAlign(CENTER, CENTER);
        text(nf(this.id), position.x+12, position.y);

        // name label
        if (this.seat == null) {
            fill(col_fg0);
        } else {
            fill(col_bg4);
        }
        textAlign(LEFT, CENTER);
        text(this.name, position.x+24, position.y);
    }

    void assign_seat(Seat s) {
        this.seat = s;
    }

    void unassign_seat() {
        this.seat = null;
    }


}