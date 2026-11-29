/*
Preference.pde

Preference class definition
*/


class Preference {


    // Fields
    
    String target; // {"Student", "Landmark"}
    String type; // {"near", "away"}
    int id; // id of the student or landmark

    // Constructors

    Preference(String t, Student s) {
        this.target = "Student";
        this.type = t;
        this.id = s.id;
    }

    Preference(String t, Landmark l) {
        this.target = "Landmark";
        this.type = t;
        // this.id = l.id;
    }

    // Methods




}