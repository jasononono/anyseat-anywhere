/*
util.pde

Miscellaneous functions and algorithms
*/


// swap the seats or places of two students
void swap_students(Student st1, Student st2) {
    if (st1.seat == null && st2.seat == null) {
        return;
    }
    if (st1.seat == null) {
        st1.assign_seat(st2.seat);
        st1.seat.assign_student(st1);
        st2.unassign_seat();
        return;
    }
    if (st2.seat == null) {
        st2.assign_seat(st1.seat);
        st2.seat.assign_student(st2);
        st1.unassign_seat();
        return;
    }

    Seat se1 = st1.seat;
    Seat se2 = st2.seat;
    st1.assign_seat(se2);
    st2.assign_seat(se1);
    se1.assign_student(st2);
    se2.assign_student(st1);
}


String VALID_FILE_SYMBOLS = "1234567890qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM._-/";

boolean valid_file(String file_name) {
    if (file_name.length() == 0) {
        dialogue.show("Please provide a file name.");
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


void hide_toolbar() {
    add_student_button.setVisible(false);
    place_landmarks_button.setVisible(false);
    place_seats_button.setVisible(false);
    preferences_button.setVisible(false);
    place_landmarks_button.setText("Cancel");
    place_seats_button.setText("Cancel");
    preferences_button.setText("Cancel");
}

void show_toolbar() {
    add_student_button.setVisible(true);
    place_landmarks_button.setVisible(true);
    place_seats_button.setVisible(true);
    preferences_button.setVisible(true);
    place_landmarks_button.setText("Place Landmarks");
    place_seats_button.setText("Place Seats");
    preferences_button.setText("Add Preferences");
}
