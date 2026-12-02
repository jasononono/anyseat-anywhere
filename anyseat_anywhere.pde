/*
anyseat_anywhere.pde

Main program
*/


import g4p_controls.*;


// Global Variables

// colours: smaller number = lighter gradient
// bg: background (sand yellow), fg: foreground (navy blue)
color col_bg0 = color(247, 243, 225);
color col_bg1 = color(248, 242, 214);
color col_bg2 = color(235, 228, 195);
color col_bg3 = color(209, 201, 163);
color col_bg4 = color(163, 156, 121);
color col_fg0 = color(6, 89, 125);
color col_fg1 = color(4, 69, 97);
color col_fg2 = color(2, 51, 71);
color col_fg3 = color(1, 22, 31);
color col_red0 = color(255, 115, 87);
color col_red1 = color(219, 84, 57);
color col_blue0 = color(162, 190, 232);
color col_green0 = color(99, 227, 91);
color col_yellow0 = color(235, 215, 103);

PFont font;

PImage lock_img;

Classroom room;
Arranger arranger;
PlanManager plan_manager;
Attendance attendance;
Dialogue dialogue;

String mode = "Default"; // current toolbar mode, in {"Default", "Landmark", "Seat", "Preference"}

int student_hover = -1; // id of the student's entry/nametag hovered by the mouse, -1 by default
int selected_student = -1; // id of the student selected first by the mouse, -1 by default
int seat_hover = -1; // id of the seat hovered by the mouse, -1 by default

// Setup Functions

void setup() {
    size(1200, 650);
    frameRate(120);

    font = createFont("Montserrat.ttf", 11);
    textFont(font);

    lock_img = loadImage("lock.png");
    lock_img.resize(14, 14);
    
    createGUI();

    room = new Classroom(200, 0, 700, 460);
    arranger = new Arranger(1000);
    plan_manager = new PlanManager();
    attendance = new Attendance();
    dialogue = new Dialogue();

    room.add_student("al-hussain");
    room.add_student("jason");
    room.add_student("polina");

    room.add_seat(500, 100);
    room.add_seat(500, 200);
    room.add_seat(500, 300);
    room.add_seat(600, 100);
    room.add_seat(600, 200);
    room.add_seat(600, 300);
    room.add_seat(700, 100);
    room.add_seat(700, 200);
    room.add_seat(700, 300);

    room.add_landmark("whiteboard", 400, 200);

    room.students.get(0).preferences.add(new Preference("away", room.landmarks.get(0)));

}

// Draw Functions

void draw() {
    background(col_bg0);
    
    room.draw();

    draw_students_panel();
    draw_info_panel();
    draw_toolbar();
    draw_gui();
    
    dialogue.draw();
    room.draw_students();
}

void draw_students_panel() {
    noStroke();
    fill(col_bg2);
    rect(0, 0, 200, 800);
    fill(col_bg1);
    rect(0, 0, 197, 800);

    textSize(18);
    textAlign(LEFT);
    fill(col_fg0);
    text("Students", 15, 30);
}

void draw_info_panel() {
    noStroke();
    fill(col_bg2);
    rect(900, 0, 300, 600);
    fill(col_bg1);
    rect(903, 0, 303, 600);
}

void draw_toolbar() {
    fill(col_bg2);
    rect(200, 460, 700, 40);
    fill(col_bg1);
    rect(200, 463, 700, 40);
}

void draw_gui() {
    fill(col_bg2);
    rect(200, 500, 1000, 200);
    fill(col_bg1);
    rect(200, 503, 1000, 200);

    stroke(col_bg3);
    strokeWeight(3);
    line(490, 510, 490, 640);
    line(795, 510, 795, 640);
}
