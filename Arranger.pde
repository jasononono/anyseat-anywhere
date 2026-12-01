/*
Arranger.pde

Arranger class definition
The arranger will assign students based on the following principles:
    1. all students anchored to a seat will not be moved
    2. the remaining students are then shuffled (assigned in random order)
    3. the arrangement is then scored based on how well the students' preferences are satisfied
*/


class Arranger {


    // Fields

    int max_attempts;
    
    // Constructors
    
    Arranger(int m) {
        this.max_attempts = m; 
    }

    // Methods

    // place all unassigned students into seats
    void generate(Classroom room) {
        IntList available_students = new IntList();
        IntList available_seats = new IntList();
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

        shuffle(room, available_students, available_seats);
        float best_score = get_score(room);
        IntList best_arr = new IntList(); // best arrangement
        save(room, best_arr);

        float score;
        for (int i = 0; i < this.max_attempts; i++) {
            shuffle(room, available_students, available_seats);
            score = get_score(room);
            if (score > best_score) {
                best_score = score;
                save(room, best_arr);
            }
        }

        apply(room, best_arr);
    }

    void shuffle(Classroom room, IntList available_students, IntList available_seats) {
        available_students.shuffle();
        available_seats.shuffle();

        // unseat all unanchored students
        for (Student st : room.students) {
            if (st.seat != null && !st.anchored) {
                st.seat.unassign_student();
                st.unassign_seat();
            }
        }

        // rearrange
        for (int i = 0; i < available_students.size(); i++) {
            Student st = room.students.get(available_students.get(i));
            Seat se = room.seats.get(available_seats.get(i));
            st.assign_seat(se);
            se.assign_student(st);
        }
    }

    float get_score(Classroom room) {
        float score = 0;
        float dist = 0;

        for (Student st : room.students) {
            for (Preference p : st.preferences) {
                if (p.target.equals("Student")) {
                    dist = PVector.dist(st.seat.position, room.students.get(p.id).seat.position);
                } else if (p.target.equals("Landmark")) {
                    dist = PVector.dist(st.seat.position, room.landmarks.get(p.id).position);
                }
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

    void apply(Classroom room, IntList arr) {
        for (Student st : room.students) {
            Seat se = room.seats.get(arr.get(st.id));
            st.assign_seat(se);
            se.assign_student(st);
        }
    }


}
