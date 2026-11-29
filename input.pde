/*
input.pde

Mouse and keyboard inputs
*/


void mouseMoved() {
    PVector mouse = new PVector(mouseX, mouseY);

    entry_hover = -1;
    for (Student s : room.students) {
        if (s.touching_entry(mouse)) {
            entry_hover = s.id;
            break;
        }
    }
}

void mousePressed() {
    if (entry_hover != -1) {
        println("asd");
    }
}