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

    // this overload is used by PlanManager.import_data
    // initialize a Student preference directly with the student id, without needing the discrete target object (because it might not be initialized yet)
    Preference(String t, int i) {
        this.target = "Student";
        this.type = t;
        this.id = i;
    }

    Preference(String t, Landmark lm) {
        this.target = "Landmark";
        this.type = t;
        this.id = lm.id;
    }

    // Methods




}