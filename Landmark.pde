/*
Landmark.pde

Landmark class definition
*/


class Landmark {


    //Fields

    String name;
    int id; // index of the landmark in Classroom.landmarks
    PVector position;

    //Constructors

    Landmark(String n, int x, int y, int i) {
        this.name = n;
        this.id = i;
        this.position = new PVector(x, y);
    }

    //Methods

    void draw(float opacity) {
        // select the correct outline colour
        if (select_type.equals("Landmark") && select_id == this.id) {
            stroke(col_red0, opacity); // selected
        } else if (hover_type.equals("Landmark") && hover_id == this.id) {
            if (select_type.equals("Student") && mode == "Preference") {
                stroke(col_yellow1, opacity);  // hovered as a target of a preference
            } else {
                stroke(col_blue0); // hovered normally
            }
        } else {
            stroke(col_green1, opacity); // default outline
        }
        fill(col_green0, opacity);
        strokeWeight(1.5);
        circle(this.position.x, this.position.y, LANDMARK_RADIUS*2);

        // name of the landmark
        fill(col_fg1, opacity);
        textAlign(CENTER, CENTER);
        textSize(10);
        text(this.name, this.position.x, this.position.y + LANDMARK_RADIUS+10);
    }

    // checks whether a point on the screen overlaps with the landmark
    boolean touching(PVector point) {
        float dist = PVector.dist(point, position);
        if (dist < LANDMARK_RADIUS) {
            return true;
        }
        return false;
    }

    
}
