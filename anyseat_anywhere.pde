/*
anyseat_anywhere.pde

Main program
*/


// Global Variables

// colours: smaller number = lighter gradient
color col_bg0 = color(247, 243, 225);
color col_bg1 = color(248, 242, 214);
color col_bg2 = color(235, 228, 195);
color col_bg3 = color(209, 201, 163);
color col_bg4 = color(163, 156, 121);
color col_fg0 = color(6, 89, 125);
color col_fg1 = color(4, 69, 97);
color col_fg2 = color(2, 51, 71);
color col_fg3 = color(1, 22, 31);

PFont font;

Classroom room;

Student alhussain = new Student("al-hussain", 1);
Student jason = new Student("jason", 2);
Student polina = new Student("polina", 3);
Seat s = new Seat();

// Setup Functions

void setup() {
    size(1200, 600);
    frameRate(120);

    font = createFont("Montserrat.ttf", 11);
    textFont(font);

    jason.assign_seat(s);
}

// Draw Functions

void draw() {
    background(col_bg0);

    // room.draw();
    draw_students_panel();
    draw_info_panel();
    draw_toolbar();

    alhussain.draw();
    jason.draw();
    polina.draw();
}

void draw_students_panel() {
    noStroke();
    fill(col_bg2);
    rect(0, 0, 200, 600);
    fill(col_bg1);
    rect(0, 0, 197, 600);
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
    rect(200, 550, 700, 50);
    fill(col_bg1);
    rect(200, 553, 700, 50);
}