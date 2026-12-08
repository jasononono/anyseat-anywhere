/*
anyseat_anywhere.pde

This is the main program.
*/


import g4p_controls.*;


// Global Variables

String VALID_FILE_SYMBOLS = "1234567890qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM._-"; // valid characters in a file name
float LANDMARK_RADIUS = 7;
float SEAT_RADIUS = 8;

// preset colour templates: smaller number = lighter gradient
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

// external fonts and images
PFont font;
PImage lock_img;
PImage logo_img;

// Startup logo variables
boolean program_started = false;
int logo_start_frame = 0;

//credits screen variable
boolean showCredits = false;

// program objects
Classroom room;
Arranger arranger;
PlanManager plan_manager;
Attendance attendance;
Dialogue dialogue;

String mode = "Default"; // current toolbar mode, one of {"Default", "Landmark", "Seat", "Preference"}

String hover_type = ""; // type of object being hovered by the mouse, in {"Student", "Seat", "Landmark"}
int hover_id = -1; // id of object being hovered over
String select_type = ""; // type of object selected by the mouse, in {"Student", "Seat", "Landmark"}
int select_id = -1; // id of the object selected

Landmark potential_landmark; // transparent preview during "Landmark" mode
Seat potential_seat; // transparent preview during "Seat" mode
String pref_type = "near"; // type that is currently selected during "Preference" mode


// Setup Functions

void setup() {
    size(1200, 650);
    frameRate(120);

    font = createFont("Montserrat.ttf", 11);
    textFont(font);

    lock_img = loadImage("lock.png");
    lock_img.resize(14, 14);

    // Load the startup logo
    logo_img = loadImage("logo.png");

    // Remember when the logo animation starts
    logo_start_frame = frameCount;
}


// Draw Functions

void draw() {

    // Show the logo until the startup animation is finished
    if (!program_started) {
        background(col_bg1);

        int frames_passed = frameCount - logo_start_frame;

        // Grow the logo from tiny to large over 0.5 seconds
        float logo_size = map(frames_passed, 0, 60, 10, 500);
        logo_size = constrain(logo_size, 10, 500);
        
        imageMode(CENTER);
        image(logo_img, width / 2, height / 2, logo_size, logo_size);
        imageMode(CORNER);
        
        // Start the program after 1 second and initialize variables
        if (frames_passed >= 150) {
            program_started = true;

            createGUI();
            hide_info_fields(); // info fields are initially hidden

            room = new Classroom(200, 0, 700, 460);
            arranger = new Arranger(100000);
            plan_manager = new PlanManager();
            attendance = new Attendance();
            dialogue = new Dialogue();

            potential_landmark = new Landmark("Landmark", 0, 0, -1); // initialize with placeholder values
            potential_seat = new Seat(0, 0, -1); // initialize with placeholder values
        }

        return;
    }

    background(col_bg0);

    room.draw();

    // draw transparent object preview
    if (mode.equals("Landmark")) {
        potential_landmark.position.x = mouseX;
        potential_landmark.position.y = mouseY;

        potential_landmark.draw(100); // draw as half-transparent
    }

    if (mode.equals("Seat")) {
        potential_seat.position.x = mouseX;
        potential_seat.position.y = mouseY;

        potential_seat.draw(100); // draw as half-transparent
    }

    // draw gui elements
    draw_students_panel();
    draw_info_panel();
    draw_toolbar();
    draw_gui();

    room.draw_students();

    // draw preference indicator line
    if (mode.equals("Preference")) {
        strokeWeight(2);

        if (pref_type.equals("near")) {
            stroke(col_blue1);
        } else {
            stroke(col_red0);
        }
        if (select_type.equals("Student")) { // currently selected a student
            Student st = room.students.get(select_id);
            if (st.seat == null) { // calculate and draw from the start position of the guidance line
                line(st.entry_position.x + st.entry_width/2, st.entry_position.y, mouseX, mouseY);  
            } else {
                line(st.seat.position.x, st.seat.position.y, mouseX, mouseY);
            }   
        }
    }

    if (showCredits) {
        drawCredits();
    }
    
    dialogue.draw();
}

// draw the credits box
void drawCredits() {
    float w = 380;
    float h = 210;
    float x = (width - w) / 2.0;
    float y = (height - h) / 2.0;

    fill(col_bg1);
    stroke(col_fg3);
    strokeWeight(2);
    rect(x, y, w, h);

    fill(col_fg0);
    textAlign(CENTER, TOP);
    textSize(18);
    text("Credits", x + w / 2.0, y + 18);

    textSize(14);
    text("Al-Hussain Al-Attas", x + w / 2.0, y + 60);
    text("Polina Saltevsky", x + w / 2.0, y + 86);
    text("Jason Liao", x + w / 2.0, y + 112);

    fill(col_fg1);
    textSize(11);
    text("Copyright © AnyseatAnywhere™ 2026", x + w / 2.0, y + 160);

    textSize(12);
    text("(Click anywhere to close)", x + w / 2.0, y + h - 32);
}

// left students panel geometry
void draw_students_panel() {
    noStroke();
    fill(col_bg3);
    rect(0, 0, 200, 800);

    fill(col_bg1);
    rect(0, 0, 197, 800);

    textSize(18);
    textAlign(LEFT);
    fill(col_fg0);
    text("Students", 15, 30);
}

// right info panel geometry & text
void draw_info_panel() {
    // Panel background
    noStroke();
    fill(col_bg3);
    rect(900, 0, 300, 600);
    fill(col_bg1);
    rect(903, 0, 297, 600);

    // Panel title
    textAlign(LEFT, TOP);
    textSize(18);
    fill(col_fg0);
    text("Information", 920, 15);

    // if nothing is selected
    if (select_type.equals("")) {
        textSize(12);
        fill(col_fg1);
        text("Select an object to view & edit its details.", 920, 35);
        return;
    }
    
    // divider line
    stroke(col_bg2);
    strokeWeight(2);
    line(915, 460, 1185, 460);

    // Basic info (e.g. name, id), drawn based on what object is selected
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
        text(st.id + 1, 1030, 85);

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

        // Preferences
        textSize(14);
        fill(col_fg1);
        text("Preferences", 920, 155);
        textSize(12);
        fill(col_fg2);

        if (st.preferences.size() == 0) {
            text("No preferences added.", 925, 175);
        } else {
            int y = 175;

            // display each student preference
            for (Preference p : st.preferences) {
                String preference_text = ""; // the message to be displayed per line

                // append preference type
                if (p.type.equals("near")) {
                    preference_text += "Near ";
                } else if (p.type.equals("away")) {
                    preference_text += "Away from ";
                }
                // append target's name
                if (p.target.equals("Student")) {
                    preference_text += room.students.get(p.id).name;
                } else if (p.target.equals("Landmark")) {
                    preference_text += room.landmarks.get(p.id).name;
                }

                text(preference_text, 925, y);
                y += 22;
            }
        }

        // Notes heading
        textSize(14);
        fill(col_fg1);
        text("Notes", 920, 300);
    }
}

// draw the geometry of the middle tool bar
void draw_toolbar() {
    noStroke();
    fill(col_bg3);
    rect(200, 460, 700, 40);
    fill(col_bg1);
    rect(200, 463, 700, 40);

    if (mode.equals("Preference")) {
        textSize(12);
        textAlign(LEFT, CENTER);
        fill(col_fg0);
        text("Hold SHIFT to assign 'away' preferences", 210, 480);
    }
}

// draw bottom controls panel geometry
void draw_gui() {
    noStroke();
    fill(col_bg3);
    rect(200, 500, 1000, 200);
    fill(col_bg1);
    rect(200, 503, 1000, 200);

    stroke(col_bg2);
    strokeWeight(2);
    line(490, 510, 490, 640);
    line(795, 510, 795, 640);
}
