/*
PlanManager.pde

PlanManager class definition
*/


class PlanManager {


    // Fields
    


    // Constructors

    PlanManager() {}

    // Methods

    void export_data(Classroom room, String file_name) {
        PrintWriter pw = createWriter(file_name);

        pw.println(room.seats.size());
        for (Seat se : room.seats) {
            pw.print(se.position.x);
            pw.print('\t');
            pw.println(se.position.y);
        }

        pw.println(room.landmarks.size());
        for (Landmark lm : room.landmarks) {
            pw.print(lm.name);
            pw.print('\t');
            pw.print(lm.position.x);
            pw.print('\t');
            pw.println(lm.position.y);
        }
        
        pw.println(room.students.size());
        for (Student st : room.students) {
            pw.print(st.name);
            pw.print('\t');
            pw.print(st.seat != null ? st.seat.id : -1);
            pw.print('\t');
            pw.print(st.anchored);
            pw.print('\t');
            pw.print(st.notes);
            pw.print('\t');
            pw.println(st.preferences.size());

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

    void import_data(Classroom room, String file_name) {
        String[] lines = loadStrings(file_name);
        if (lines == null) {
            dialogue.show("Seating plan could not be imported.");
            return;
        }
        int index = 0;
        String[] line;

        room.clear();

        int num_seats = int(lines[index]);
        index++;
        for (int i = 0; i < num_seats; i++) {
            line = split(lines[index], '\t');
            index++;
            room.add_seat(int(line[0]), int(line[1]));
        }

        int num_landmarks = int(lines[index]);
        index++;
        for (int i = 0; i < num_landmarks; i++) {
            line = split(lines[index], '\t');
            index++;
            room.add_landmark(line[0], int(line[1]), int(line[2]));
        }

        int num_students = int(lines[index]);
        index++;
        int num_preferences;
        for (int i = 0; i < num_students; i++) {
            line = split(lines[index], '\t');
            index++;
            room.add_student(line[0]);

            Student st = room.students.get(room.students.size()-1);
            if (int(line[1]) != -1) {
                Seat se = room.seats.get(int(line[1]));
                st.assign_seat(se);
                se.assign_student(st);
            }
            if (line[2].equals("true")) {
                st.toggle_anchor();
            }
            st.notes = line[3];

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
        
        select_type = "";
        select_id = 0;
        hide_info_fields();
    }
    
    void screenshot(String file_name) {
        saveFrame(file_name);
    }


}
