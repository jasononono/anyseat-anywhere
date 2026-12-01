/*
Attendance.pde

Attendance class definition
*/


class Attendance {


    // Constructors

    Attendance() {}

    // Methods

    void snapshot(Classroom room, String file_name) {
        // load the student roster
        if (!valid_file(file_name)) {
            return;
        }
        String[] old_data = loadStrings(file_name);

        if (old_data == null || old_data.length == 0) { // if records don't exist, create from scratch
            this.new_records(room, file_name);
            old_data = loadStrings(file_name); // load again
        }
        
        // read and check student names
        String[] names = split(old_data[0], ',');
        if (names.length-1 != room.students.size()) {
            dialogue.show("Students in the attendance file don't match students in the program.");
            return;
        }
        for (Student st : room.students) {
            if (!names[st.id+1].equals(st.name)) {
                dialogue.show("Students in the attendance file don't match students in the program.");
                return;
            }
        }

        ArrayList<String> data = new ArrayList<String>();
        for (String line : old_data) { // keep previous records
            data.add(line);
        }

        // get today's date and start a new line in the records
        String line = year() + "-" + month() + "-" + day() + ",";
        
        // loop through students
        for (Student st : room.students) {
            line += st.attendance;
            if (st.id != room.students.size()-1) {
                line += ",";
            }
        }
        data.add(line);

        // save attendance records
        saveStrings(file_name, data.toArray(new String[0]));
    }
    
    void new_records(Classroom room, String file_name) {
        PrintWriter pw = createWriter(file_name);
        pw.print("names,");
        for (Student st : room.students) {
            pw.print(st.name);
            if (st.id != room.students.size()-1) {
                pw.print(",");
            }
        }
        pw.println();
        pw.close();
    }

    
}
