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

    void draw() {
        if (seat_hover == this.id && selected_student != -1) {
            stroke(col_red0);
        } else if (seat_hover == this.id) {
            stroke(col_blue0);
        } else {
            stroke(col_bg4);
        }
        fill(col_bg3);
        strokeWeight(2);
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
