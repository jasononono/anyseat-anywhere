/*
Seat.pde

Seat class definition
*/


class Seat {


    // Fields
    
    int id;
    PVector position;

    Student student; // the student that occupies this seat

    // Constructors

    Seat(int x, int y, int i) {
        this.id = i;
        this.position = new PVector(x, y);

        this.student = null; // no assigned student
    }

    // Methods

    void draw(float opacity) {
        if (select_type.equals("Seat") && select_id == this.id) {
            stroke(col_red0, opacity);
        } else if (hover_type.equals("Seat") && hover_id == this.id && !mode.equals("Preference")) {
            if (select_type.equals("Student")) {
                stroke(col_yellow1, opacity);
            } else {
                stroke(col_blue0, opacity);
            }
        } else {
            stroke(col_bg4, opacity);
        }
        fill(col_bg3, opacity);
        strokeWeight(1.5);
        circle(this.position.x, this.position.y, 16);
    }

    void assign_student(Student st) {
        this.student = st;
    }

    void unassign_student() {
        this.student = null;
    }

    boolean touching(PVector point) {
        float dist = PVector.dist(point, position);
        if (dist < 10) {
            return true;
        }
        return false;
    }


}
