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