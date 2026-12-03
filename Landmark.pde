/*
Landmark.pde

Landmark class definition
*/


class Landmark {


    //Fields

    String name;
    int id;
    PVector position;

    //Constructors

    Landmark(String n, int x, int y, int i) {
        this.name = n;
        this.id = i;
        this.position = new PVector(x, y);
    }

    //Methods

    void draw(float opacity) {
        if (select_type.equals("Landmark") && select_id == this.id) {
            stroke(col_red0, opacity);
        } else if (hover_type.equals("Landmark") && hover_id == this.id) {
            if (select_type.equals("Student") && mode == "Preference") {
                stroke(col_yellow1, opacity);
            } else {
                stroke(col_blue0);
            }
        } else {
            stroke(col_green1, opacity);
        }
        fill(col_green0, opacity);
        strokeWeight(1.5);
        circle(this.position.x, this.position.y, 14);

        fill(col_fg1, opacity);
        textAlign(CENTER);
        textSize(10);
        text(this.name, this.position.x, this.position.y + 20);
    }

    boolean touching(PVector point) {
        float dist = PVector.dist(point, position);
        if (dist < 7) {
            return true;
        }
        return false;
    }

    
}
