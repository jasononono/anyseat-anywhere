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
color col_blue1 = color(79, 149, 255);
color col_green0 = color(99, 227, 91);
color col_green1 = color(60, 181, 53);
color col_yellow0 = color(235, 215, 103);
color col_yellow1 = color(222, 177, 62);

PFont font;
PImage lock_img;

Classroom room;
Arranger arranger;
PlanManager plan_manager;
Attendance attendance;
Dialogue dialogue;

String mode = "Default"; // current toolbar mode, in {"Default", "Landmark", "Seat", "Preference"}

String hover_type = ""; // type of object being hovered by the mouse, in {"Student", "Seat", "Landmark"}
int hover_id = -1; // id of object being hovered over
String select_type = ""; // type of object selected by the mouse, in {"Student", "Seat", "Landmark"}
int select_id = -1; // id of the object selected

Landmark potential_landmark; // transparent preview during "Landmark" mode
Seat potential_seat; // transparent preview during "Seat" mode
PVector line_start; // start position of the "Preference" mode guidance line
String pref_type = "near"; // type that is selected during "Preference" mode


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

    potential_landmark = new Landmark("Landmark", 0, 0, -1);
    potential_seat = new Seat(0, 0, -1);
}


// Draw Functions

void draw() {
    background(col_bg0);

    room.draw();

    // draw transparent object preview
    if (mode.equals("Landmark")) {
        potential_landmark.position.x = mouseX;
        potential_landmark.position.y = mouseY;

        potential_landmark.draw(100);
    }

    if (mode.equals("Seat")) {
        potential_seat.position.x = mouseX;
        potential_seat.position.y = mouseY;

        potential_seat.draw(100);
    }

    draw_students_panel();
    draw_info_panel();
    draw_toolbar();
    draw_gui();

    room.draw_students();

    if (mode.equals("Preference") && select_type.equals("Student")) {
        strokeWeight(2);

        if (pref_type.equals("near")) {
            stroke(col_blue1);
        } else {
            stroke(col_red0);
        }

        line(line_start.x, line_start.y, mouseX, mouseY);
    }

    dialogue.draw();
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
    // Panel background
    noStroke();
    fill(col_bg2);
    rect(900, 0, 300, 600);
    fill(col_bg1);
    rect(903, 0, 297, 600);

    // Panel title
    textAlign(LEFT, TOP);
    textSize(18);
    fill(col_fg0);
    text("Information", 920, 15);

    // Nothing selected
    if (select_type.equals("")) {
        textSize(12);
        fill(col_fg1);
        text("Select an object to view its details.", 920, 35);
        return;
    }

    // Basic info
    textSize(14);
    fill(col_fg1);

    if (select_type.equals("Student")) {
        text("STUDENT", 920, 35);
        Student st = room.students.get(select_id);
        textSize(12);

        fill(col_fg3);
        text("Name", 925, 65);
        text("ID", 925, 85);
        text("Anchored", 925, 105);
        text("Attendance", 925, 125);
        fill(col_fg2);
        text(st.name, 1030, 65);
        text(st.id + 1, 1030, 85);
        text(st.anchored ? "Yes" : "No", 1030, 105);
        text(st.attendance, 1030, 125);

    } else if (select_type.equals("Landmark")) {
        text("LANDMARK", 920, 35);

        Landmark lm = room.landmarks.get(select_id);
        textSize(12);
        fill(col_fg3);
        text("Name", 925, 65);
        text("ID", 925, 85);
        fill(col_fg2);
        text(lm.name, 1030, 65);
        text(lm.id + 1, 1030, 85);

    } else if (select_type.equals("Seat")) {
        text("SEAT", 920, 35);
        Seat se = room.seats.get(select_id);
        textSize(12);
        fill(col_fg3);
        text("ID", 925, 65);
        fill(col_fg2);
        text(se.id + 1, 1030, 65);
    }

    // Additional information for students
    if (select_type.equals("Student")) {
        Student st = room.students.get(select_id);

        // Scenario
        textSize(14);
        fill(col_fg1);
        text("Scenario", 920, 155);
        textSize(12);
        fill(col_fg2);

        if (st.scenario.equals("")) {
            text("No scenario assigned.", 925, 175);
        } else {
            text(st.scenario, 925, 175, 260, 100);
        }


        // Preferences
        textSize(14);
        fill(col_fg1);
        text("Preferences", 920, 225);
        textSize(12);
        fill(col_fg2);

        if (st.preferences.size() == 0) {
            text("No preferences added.", 925, 250);
        } else {
            int y = 250;

            for (Preference p : st.preferences) {
                String preference_text = "";

                if (p.type.equals("near")) {
                    preference_text = "Near ";
                } else if (p.type.equals("away")) {
                    preference_text = "Away from ";
                }

                if (p.target.equals("Student")) {
                    preference_text += room.students.get(p.id).name;
                } else if (p.target.equals("Landmark")) {
                    preference_text += room.landmarks.get(p.id).name;
                }

                text(preference_text, 925, y);
                y += 22;
            }
        }


        // Notes
        textSize(14);
        fill(col_fg1);
        text("Notes", 920, 385);

        textSize(12);
        fill(col_fg2);

        if (st.notes.length() == 0) {
            text("No notes added.", 925, 405);
        } else {
            text(st.notes, 925, 405, 260, 40);
        }
    }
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
