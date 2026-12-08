/*
util.pde

Miscellaneous functions and algorithms
*/


// swap the seats or places of two students
void swap_students(Student st1, Student st2) {
    if (st1.seat == null && st2.seat == null) {
        return; // both unseated, no change occurs
    }
    if (st1.seat == null) { // student 1 gets seated, while student 2 gets unseated
        st1.assign_seat(st2.seat);
        st1.seat.assign_student(st1);
        st2.unassign_seat();
        return;
    }
    if (st2.seat == null) { // student 2 gets seated, while student 1 gets unseated
        st2.assign_seat(st1.seat);
        st2.seat.assign_student(st2);
        st1.unassign_seat();
        return;
    }

    // swap seats
    Seat se1 = st1.seat;
    Seat se2 = st2.seat;
    st1.assign_seat(se2);
    st2.assign_seat(se1);
    se1.assign_student(st2);
    se2.assign_student(st1);
}


// checks whether a file name is valid
boolean valid_file(String file_name) {
    if (file_name.length() == 0) {
        dialogue.show("Please provide a non-empty file name.");
        return false;
    }
    
    // check if everything is a valid symbol
    char c;
    for (int i = 0; i < file_name.length(); i++) {
        c = file_name.charAt(i);
        if (VALID_FILE_SYMBOLS.indexOf(c) == -1) {
            dialogue.show("The file name contains invalid characters.");
            return false;
        }
    } 
    
    return true;
}


// hide all buttons in the toolbar (and set labels to 'Cancel' for exiting the mode)
void hide_toolbar() {
    add_student_button.setVisible(false);
    place_landmarks_button.setVisible(false);
    place_seats_button.setVisible(false);
    preferences_button.setVisible(false);
    place_landmarks_button.setText("Cancel");
    place_seats_button.setText("Cancel");
    preferences_button.setText("Cancel");
    
    clear_selected();
}

// reset all buttons in the toolbar
void show_toolbar() {
    add_student_button.setVisible(true);
    place_landmarks_button.setVisible(true);
    place_seats_button.setVisible(true);
    preferences_button.setVisible(true);
    place_landmarks_button.setText("Place Landmarks");
    place_seats_button.setText("Place Seats");
    preferences_button.setText("Add Preferences");
    
    clear_selected();
}

// hide GUI elements in the right info panel
void hide_info_fields() {
    name_entry.setVisible(false);
    anchor_toggle.setVisible(false);
    attendance_list.setVisible(false);
    notes_entry.setVisible(false);
    delete_button.setVisible(false);
}

// show GUI elements in the right info panel depending on the selected object type
void show_info_fields() {
    if (select_type.equals("Student")) { // show name text field, anchor checkbox, attendance droplist, and notes text field
        Student st = room.students.get(select_id); 
        name_entry.setVisible(true);
        name_entry.setText(st.name);
        anchor_toggle.setVisible(true);
        anchor_toggle.setSelected(st.anchored);
        attendance_list.setVisible(true);
        // set the selected attendance status to the appropriate option
        if (st.attendance.equals("Present")) {
            attendance_list.setSelected(0);
        } else if (st.attendance.equals("Excused")) {
            attendance_list.setSelected(1);
        } else if (st.attendance.equals("Absent")) {
            attendance_list.setSelected(2);
        }
        notes_entry.setVisible(true);
        notes_entry.setText(st.notes);
    } else if (select_type.equals("Landmark")) { // show name text field
        Landmark lm = room.landmarks.get(select_id);
        name_entry.setVisible(true);
        name_entry.setText(lm.name);
    }
    
    delete_button.setVisible(true);
}

// clear the current mouse selection
void clear_selected() {
    select_type = "";
    select_id = -1;
    hide_info_fields();
}

// clear the current mouse selection
void clear_selected() {
    select_type = "";
    select_id = -1;
    hide_info_fields();
}