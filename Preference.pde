/*
Preference.pde

Preference class definition
Used to bundle up the specifics of one preference
*/


class Preference {


    // Fields
    
    String target; // one of {"Student", "Landmark"}
    String type; // one of {"near", "away"}
    int id; // id of the target student or landmark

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


}