/*
input.pde

Mouse and keyboard inputs
*/


void mouseMoved() {
    if (!program_started) {
        return;
    }
    if (mode.equals("Landmark") || mode.equals("Seat")) {
        return;
    }
    PVector mouse = new PVector(mouseX, mouseY);
    hover_id = -1;
    hover_type = "";

    for (Student st : room.students) {
        if (st.touching(mouse)) {
            hover_type = "Student";
            hover_id = st.id;
            return;
        }
    }
    for (Seat se : room.seats) {
        if (se.touching(mouse)) {
            hover_type = "Seat";
            hover_id = se.id;
            return;
        }
    }
    for (Landmark lm : room.landmarks) {
        if (lm.touching(mouse)) {
            hover_type = "Landmark";
            hover_id = lm.id;
            return;
        }
    }
}

void mousePressed() {
    if (!program_started) {
        return;
    }
    PVector mouse = new PVector(mouseX, mouseY);
    line_start = null;

    if (mode.equals("Landmark")) {
        if (room.in_bounds(mouse)) {
            room.add_landmark("Landmark", int(mouse.x), int(mouse.y));
        }
        return;
    }
    if (mode.equals("Seat")) {
        if (room.in_bounds(mouse)) {
            room.add_seat(int(mouse.x), int(mouse.y));
        }
        return;
    }
    if (mode.equals("Preference") && select_type.equals("") && hover_type.equals("Student")) { // clicked on the first student in preference mode
        Student st = room.students.get(hover_id);
        if (st.seat == null) {
            line_start = new PVector(st.entry_position.x + st.entry_width/2, st.entry_position.y);
        } else {
            line_start = st.seat.position.copy();
        }
    }

    if (hover_type.equals(select_type) && hover_id == select_id) { // clicked on the same object twice
        select_type = "";
        select_id = -1;
        hide_info_fields();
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
            select_type = "";
            select_id = -1;
            hide_info_fields();
            return;
        }
        if (hover_type.equals("Seat")) {
            Seat se = room.seats.get(hover_id);
            if (mode.equals("Default")) { // assign student to seat
                st.assign_seat(se);
                se.assign_student(st);
            }
            select_type = "";
            select_id = -1;
            hide_info_fields();
            return;
        }
        if (hover_type.equals("Landmark")) {
            Landmark lm = room.landmarks.get(hover_id);
            if (mode.equals("Preference")) {
                st.preferences.add(new Preference(pref_type, lm));
            }
            select_type = "";
            select_id = -1;
            hide_info_fields();
            return;
        }
        if (mouse.x < 200) { // clicked on students panel
            if (st.seat != null && mode.equals("Default")) {
                st.seat.unassign_student();
                st.unassign_seat();
            }
            select_type = "";
            select_id = -1;
            hide_info_fields();
            return;
        }
    }

    if (hover_type.equals("") && room.in_bounds(mouse)) { // clicked on empty space (and not a gui panel)
        select_type = "";
        select_id = -1;
        hide_info_fields();
    } else if (!hover_type.equals("")) { // otherwise, if some object is clicked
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
            pref_type = "away";
        }
    }
}

void keyReleased() {
    if (!program_started) {
        return;
    }
    if (key == CODED) {
        if (keyCode == SHIFT && mode.equals("Preference")) {
            pref_type = "near";
        }
    }
}
