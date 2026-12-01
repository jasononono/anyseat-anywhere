/*
Attendance.pde

Attendance class definition
*/

class Attendance {
    //fields & constructors not needed for this class

    //methods
    void snapshot(Classroom classroom) {
        //load the student roster
        String[] roster = loadStrings("attendance.txt");

        //stop if the roster cannot be loaded
        if (roster == null) {
            println("Student roster could not be loaded.");
            return;
        }

        //load previous attendance records
        String[] old_data = loadStrings("attendance_history.txt");

        ArrayList<String> data = new ArrayList<String>();

        //keep previous records
        if (old_data != null) {
            for (String line : old_data) {
                data.add(line);
            }
        } else {
            data.add("Date,ID,Name,Attendance");
        }

        //get today's date
        String date = year() + "-" + month() + "-" + day();

        //loop through students
        for (Student st : classroom.students) {
            //find the student's ID in the roster
            for (int i = 1; i < roster.length; i++) {

                String[] info = split(roster[i], ",");

                //match the student's name
                if (info[1].equals(st.name)) {

                    //add attendance record
                    data.add(date + "," + info[0] + "," + st.name + "," + st.attendance);

                    break;
                }
            }
        }

        //save attendance records
        saveStrings("attendance_history.txt", data.toArray(new String[0]));
    }
}
