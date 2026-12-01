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

    Preference(String t, Student st) {
        this.target = "Student";
        this.type = t;
        this.id = st.id;
    }

    Preference(String t, Landmark lm) {
        this.target = "Landmark";
        this.type = t;
        this.id = lm.id;
    }

    // Methods




}