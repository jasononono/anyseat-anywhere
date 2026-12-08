/*
Arranger.pde

Arranger class definition
A collection of functions related to the arranging algorithm.
The arranger will assign students based on the following principles:
    1. all students anchored to a seat will not be moved
    2. the remaining students are then shuffled (assigned in random order)
    3. the arrangement is then scored based on how well the students' preferences are satisfied
*/


class Arranger {


    // Fields

    int max_attempts; // number of times to shuffle and score the classroom per arranging
    
    // Constructors
    
    Arranger(int m) {
        this.max_attempts = m;
    }

    // Methods

    // place all unassigned students into seats
    void generate(Classroom room) {
        IntList available_students = new IntList(); // list of unanchored students
        IntList available_seats = new IntList(); // list of seats not occupied by anchored students
        for (Student st : room.students) {
            if (!st.anchored) {
                available_students.append(st.id);
            }
        }
        for (Seat se : room.seats) {
            if (se.student == null || !se.student.anchored) {
                available_seats.append(se.id);
            }
        }

        // check if there are enough seats
        if (available_students.size() > available_seats.size()) {
            dialogue.show("There aren't enough seats for all students.");
            return;
        }

        shuffle(room, available_students, available_seats); // initial shuffle
        float best_score = get_score(room);
        IntList best_arr = new IntList(); // save the best arrangement so far
        save(room, best_arr);

        float score;
        for (int i = 0; i < this.max_attempts; i++) {
            shuffle(room, available_students, available_seats);
            score = get_score(room);
            if (score > best_score) {
                best_score = score;
                save(room, best_arr); // save the best arrangement so far
            }
        }

        apply(room, best_arr); // apply the best arrangement
    }

    // shuffle
    void shuffle(Classroom room, IntList available_students, IntList available_seats) {
        available_students.shuffle();
        available_seats.shuffle();
        room.unseat_students();

        // set student seat
        for (int i = 0; i < available_students.size(); i++) {
            Student st = room.students.get(available_students.get(i));
            Seat se = room.seats.get(available_seats.get(i));
            // both the seat and the student's status must be changed
            st.assign_seat(se);
            se.assign_student(st);
        }
    }

    // give the current arrangement a score
    // for "away" preferences, the score increases by the distance (farther = better)
    // for "near" preferences, the score decreases by the distance (farther = worse)
    float get_score(Classroom room) {
        float score = 0;
        float dist = 0;

        for (Student st : room.students) {
            for (Preference p : st.preferences) {
                // calculate distance
                if (p.target.equals("Student")) {
                    dist = PVector.dist(st.seat.position, room.students.get(p.id).seat.position);
                } else if (p.target.equals("Landmark")) {
                    dist = PVector.dist(st.seat.position, room.landmarks.get(p.id).position);
                }
                // update score
                if (p.type.equals("near")) {
                    score -= dist; // the greater the distance, the less optimal
                } else if (p.type.equals("away")) {
                    score += dist; // the greater the distance, the better
                }
            }
        }

        return score;
    }

    // temporarily save the current room arrangement by storing each student's seat's id
    void save(Classroom room, IntList arr) {
        arr.clear();
        for (Student st : room.students) {
            arr.append(st.seat.id);
        }
    }

    // apply the changes listed in the array
    void apply(Classroom room, IntList arr) {
        for (Student st : room.students) {
            Seat se = room.seats.get(arr.get(st.id));
            // both the seat and the student's status must be changed
            st.assign_seat(se);
            se.assign_student(st);
        }
    }


}