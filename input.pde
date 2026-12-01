/*
input.pde

Mouse and keyboard inputs
*/


void mouseMoved() {
    PVector mouse = new PVector(mouseX, mouseY);

    student_hover = -1;
    for (Student st : room.students) {
        if (st.touching(mouse)) {
            student_hover = st.id;
            return;
        }
    }

    seat_hover = -1;
    for (Seat se : room.seats) {
        if (se.touching(mouse)) {
            seat_hover = se.id;
            return;
        }
    }
}

void mousePressed() {
    if (student_hover != -1) { // clicked on student
        if (selected_student == student_hover) {
            selected_student = -1;
        } else if (selected_student != -1) { // swap two students
            Student st1 = room.students.get(selected_student);
            Student st2 = room.students.get(student_hover);
            swap_students(st1, st2);
            selected_student = -1;
        } else {
            selected_student = student_hover;
        }
        return;
    }
    
    if (seat_hover != -1 && selected_student != -1) { // clicked on seat
        Student st = room.students.get(selected_student);
        Seat se = room.seats.get(seat_hover);
        st.assign_seat(se);
        se.assign_student(st);
        selected_student = -1;
        return;
    }

    if (mouseX < 200 && selected_student != -1) { // clicked on students panel
        Student st = room.students.get(selected_student);
        if (st.seat != null) {
            st.seat.unassign_student();
            st.unassign_seat();
        }
        selected_student = -1;
        return;
    }

    // clicked empty space
    selected_student = -1;
}

void keyPressed() {
    if (selected_student != -1) {
        Student st = room.students.get(selected_student);
        if (key == 'a' && st.seat != null) {
            st.toggle_anchor();
            selected_student = -1;
        }
        return;
    }
}