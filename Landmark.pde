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

    void draw() {
        fill(col_red0);
        stroke(col_red1);
        strokeWeight(2);
        circle(this.position.x, this.position.y, 14);

        fill(col_fg1);
        textAlign(CENTER);
        textSize(10);
        text(this.name, this.position.x, this.position.y + 20);
    }

    
}
