/*
PlanManager.pde

PlanManager class definition
A collection of save & load functions
*/


class PlanManager {


    // Constructors

    PlanManager() {}

    // Methods

    // export the current arrangement, seats, and student info (excluding attendance) to a file
    void export_data(Classroom room, String file_name) {
        PrintWriter pw = createWriter(file_name);

        // save all seat positions
        pw.println(room.seats.size());
        for (Seat se : room.seats) {
            pw.print(se.position.x);
            pw.print('\t');
            pw.println(se.position.y);
        }

        // save all landmark names & positions
        pw.println(room.landmarks.size());
        for (Landmark lm : room.landmarks) {
            pw.print(lm.name);
            pw.print('\t');
            pw.print(lm.position.x);
            pw.print('\t');
            pw.println(lm.position.y);
        }
        
        // save all student information
        pw.println(room.students.size());
        for (Student st : room.students) {
            // basic info fields (including number of preferences)
            pw.print(st.name);
            pw.print('\t');
            pw.print(st.seat != null ? st.seat.id : -1); // -1 is written if the student's seat is null
            pw.print('\t');
            pw.print(st.anchored);
            pw.print('\t');
            pw.print(st.notes);
            pw.print('\t');
            pw.println(st.preferences.size());

            // save each preference of the student
            for (Preference p : st.preferences) {
                pw.print(p.target);
                pw.print('\t');
                pw.print(p.type);
                pw.print('\t');
                pw.println(p.id);
            }
        }

        pw.close();
    }

    // load a file saved by the above function
    void import_data(Classroom room, String file_name) {
        String[] lines = loadStrings(file_name);
        if (lines == null) { // file could not be read
            dialogue.show("Seating plan could not be imported.");
            return;
        }
        int index = 0;
        String[] line;

        room.clear();

        // load all seats
        int num_seats = int(lines[index]);
        index++;
        for (int i = 0; i < num_seats; i++) {
            line = split(lines[index], '\t');
            index++;
            room.add_seat(int(line[0]), int(line[1]));
        }

        // load all landmarks
        int num_landmarks = int(lines[index]);
        index++;
        for (int i = 0; i < num_landmarks; i++) {
            line = split(lines[index], '\t');
            index++;
            room.add_landmark(line[0], int(line[1]), int(line[2]));
        }

        // load all students
        int num_students = int(lines[index]);
        index++;
        int num_preferences;
        for (int i = 0; i < num_students; i++) {
            line = split(lines[index], '\t');
            index++;
            room.add_student(line[0]);

            Student st = room.students.get(room.students.size()-1);
            if (int(line[1]) != -1) { // if the student occupies a seat
                Seat se = room.seats.get(int(line[1]));
                st.assign_seat(se);
                se.assign_student(st);
            }
            if (line[2].equals("true")) { // if the student is anchored
                st.toggle_anchor();
            }
            st.notes = line[3];

            // load all preferences of the student
            num_preferences = int(line[4]);
            for (int j = 0; j < num_preferences; j++) {
                line = split(lines[index], '\t');
                index++;
                
                if (line[0].equals("Student")) {
                    st.preferences.add(new Preference(line[1], int(line[2]))); // see Preference.pde for an explanation of this overload
                } else if (line[0].equals("Landmark")) {
                    st.preferences.add(new Preference(line[1], room.landmarks.get(int(line[2]))));
                }
            }
        }
        
        clear_selected();
    }
    
    // take a screenshot of the program
    void screenshot(String file_name) {
        saveFrame(file_name);
    }


}
