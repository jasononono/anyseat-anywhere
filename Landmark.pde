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
        fill(255, 210, 100);
        stroke(0);
        strokeWeight(2);
        circle(this.position.x, this.position.y, 25);

        fill(0);
        textAlign(CENTER);
        text(this.name, this.position.x, this.position.y + 20);
        textAlign(LEFT);
    }

    
}
