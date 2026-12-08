/*
Seat.pde

Seat class definition
*/


class Seat {


    // Fields
    
    int id; // index of the seat in Classroom.seats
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
        // select the correct outline colour
        if (select_type.equals("Seat") && select_id == this.id) {
            stroke(col_red0, opacity); // selected normally
        } else if (hover_type.equals("Seat") && hover_id == this.id && !mode.equals("Preference")) {
            if (select_type.equals("Student")) {
                stroke(col_yellow1, opacity); // hovered as a target
            } else {
                stroke(col_blue0, opacity); // hovered normally
            }
        } else {
            stroke(col_bg4, opacity); // default
        }
        fill(col_bg3, opacity);
        strokeWeight(1.5);
        circle(this.position.x, this.position.y, SEAT_RADIUS*2);
    }

    void assign_student(Student st) {
        this.student = st;
    }

    void unassign_student() {
        this.student = null;
    }

    // checks whether a point on the screen overlaps with the seat
    boolean touching(PVector point) {
        float dist = PVector.dist(point, position);
        if (dist < SEAT_RADIUS) {
            return true;
        }
        return false;
    }


}
