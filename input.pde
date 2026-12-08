/*
input.pde

Mouse and keyboard inputs
*/


// this function majorily updates what the mouse is hovering over
void mouseMoved() {
    if (!program_started) {
        return;
    }
    if (mode.equals("Landmark") || mode.equals("Seat")) {
        return; // don't need to check mouse hover in these modes
    }
    // reset hover every frame
    hover_type = "";
    hover_id = -1;
    PVector mouse = new PVector(mouseX, mouseY);

    for (Student st : room.students) {
        if (st.touching(mouse)) { // if mouse hovers over a student
            hover_type = "Student";
            hover_id = st.id;
            return; // early stop
        }
    }
    for (Seat se : room.seats) {
        if (se.touching(mouse)) { // if mouse hovers over a seat
            hover_type = "Seat";
            hover_id = se.id;
            return; // early stop
        }
    }
    for (Landmark lm : room.landmarks) {
        if (lm.touching(mouse)) { // if mouse hovers over a landmark
            hover_type = "Landmark";
            hover_id = lm.id;
            return; // early stop
        }
    }
}

void mousePressed() {
    if (!program_started) {
        return;
    }
    if (showCredits) { // clicking anywhere hides the credit screen
        showCredits = false;
        credits_button.setVisible(true);
        return;
    }

    PVector mouse = new PVector(mouseX, mouseY);

    if (mode.equals("Landmark")) { // if the user is placing landmarks, skip all selection logic below
        if (room.in_bounds(mouse)) {
            room.add_landmark("Landmark", int(mouse.x), int(mouse.y));
        }
        return;
    }
    if (mode.equals("Seat")) { // if the user is placing seats, skip all selection logic below
        if (room.in_bounds(mouse)) {
            room.add_seat(int(mouse.x), int(mouse.y));
        }
        return;
    }

    if (hover_type.equals(select_type) && hover_id == select_id) { // clicked on the same object twice de-selects it
        clear_selected();
        return;
    }

    if (select_type.equals("Student")) { // selected a student previous, so perform some action with that student
        Student st = room.students.get(select_id);
        
        if (hover_type.equals("Student")) { // clicked on another student
            Student st2 = room.students.get(hover_id);
            if (mode.equals("Default")) { // swap two students
                swap_students(st, st2);
            } else if (mode.equals("Preference")) { // add a preference
                st.preferences.add(new Preference(pref_type, st2));
            }
            clear_selected();
            return;
        }
        if (hover_type.equals("Seat")) { // clicked a seat
            Seat se = room.seats.get(hover_id);
            if (mode.equals("Default")) { // assign student to seat
                // both the student and the seat must receive updates
                st.assign_seat(se);
                se.assign_student(st);
            }
            clear_selected();
            return;
        }
        if (hover_type.equals("Landmark")) { // clicked a landmark
            Landmark lm = room.landmarks.get(hover_id);
            if (mode.equals("Preference")) { // set the landmark as the target of a student's preference
                st.preferences.add(new Preference(pref_type, lm));
            }
            clear_selected();
            return;
        }
        if (mouse.x < 200) { // clicked on students panel
            if (st.seat != null && mode.equals("Default")) {
                // both the student and the seat must receive unassign updates
                st.seat.unassign_student();
                st.unassign_seat();
            }
            clear_selected();
            return;
        }
    }

    if (hover_type.equals("") && room.in_bounds(mouse)) { // clicked on empty space (and not a gui panel)
        clear_selected();
    } else if (!hover_type.equals("")) { // otherwise, if some object is clicked/selected
        select_type = hover_type;
        select_id = hover_id;
        show_info_fields();
    }
}

void keyPressed() {
    if (!program_started) {
        return;
    }
    if (key == CODED) {
        if (keyCode == SHIFT && mode.equals("Preference")) {
            pref_type = "away"; // shift held during preference mode
        }
    }
}

void keyReleased() {
    if (!program_started) {
        return;
    }
    if (key == CODED) {
        if (keyCode == SHIFT && mode.equals("Preference")) {
            pref_type = "near"; // shift unheld during preference mode
        }
    }
}
