/*
Arranger.pde

Arranger class definition
The arranger will assign students based on the following principles:
    1. all students anchored to a seat will not be moved
    2. the remaining students are then shuffled (assigned in random order)
    3. the arrangement is then scored based on how well the students' preferences are satisfied
*/


static class Arranger {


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
            if (se.student == null) {
                available_seats.append(se.id);
            }
        }

        if (available_students.size() > available_seats.size()) {
            println("Not enough seats");
            return;
        }

        this.shuffle(room, available_students, available_seats);
        int best_score = this.get_score(room);
        IntList best_arr; // best arrangement
        this.save(best_arr);

        int score;
        for (int i = 0; i < 100; i++) {
            this.shuffle(room, available_students, available_seats);
            score = this.get_score(room);
            if (score > best_score) {
                best_score = score;
                this.save(best_arr);
            }
        }

        this.apply(room, best_arr);
    }

    void shuffle(Classroom room, IntList available_students, IntList available_seats) {
        available_students.shuffle();
        available_seats.shuffle();
        for (int i = 0; i < available_students.size(); i++) {
            Student st = room.students.get(available_students.get(i));
            Seat se = room.seats.get(available_seats.get(i));
            s.assign_seat(se);
            se.assign_student(s);
        }
    }

    int get_score(Classroom room) {
        int score = 0;
        int dist;

        for (Student st : room.students) {
            for (Preference p : st.preferences) {
                if (p.target == "Student") {
                    dist = PVector.dist(st.seat.position, room.students.get(p.id).seat.position);
                } else if (p.target == "Landmark") {
                    dist = PVector.dist(st.seat.position, room.landmarks.get(p.id).position);
                }
                if (p.type == "near") {
                    score -= dist; // the greater the distance, the less optimal
                } else {
                    score += dist; // the greater the distance, the better
                }
            }
        }

        return score;
    }

    // temporarily save the current room arrangement by storing each student's seat's id
    void save(IntList arr) {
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