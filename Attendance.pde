/*
Attendance.pde

Attendance class definition
A collection of functions related to updating attendance records.
*/


class Attendance {


    // Constructors

    Attendance() {}

    // Methods

    // append the current attendance records to the specified file
    void snapshot(Classroom room, String file_name) {
        // load the student roster
        String[] old_data = loadStrings(file_name);

        // if records don't exist, create from scratch
        if (old_data == null || old_data.length == 0) {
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
            if (!names[st.id+1].equals(st.name)) { // check if the names match in order
                dialogue.show("Students in the attendance file don't match students in the program.");
                return;
            }
        }

        // load previous records into a new data array
        ArrayList<String> data = new ArrayList<String>();
        for (String line : old_data) {
            data.add(line);
        }

        // get today's date and start a new line in the records
        String line = year() + "-" + month() + "-" + day() + ",";
        
        // loop through students
        for (Student st : room.students) {
            line += st.attendance;
            if (st.id != room.students.size()-1) {
                line += ","; // adda
            }
        }
        data.add(line);

        // save attendance records
        saveStrings(file_name, data.toArray(new String[0]));
    }
    
    // create the list of names from scratch on a fresh file
    void new_records(Classroom room, String file_name) {
        PrintWriter pw = createWriter(file_name);
        pw.print("names,"); // names heading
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
