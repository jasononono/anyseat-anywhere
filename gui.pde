/* =========================================================
 * ====                   WARNING                        ===
 * =========================================================
 * The code in this tab has been generated from the GUI form
 * designer and care should be taken when editing this file.
 * Only add/edit code inside the event handlers i.e. only
 * use lines between the matching comment tags. e.g.

 void myBtnEvents(GButton button) { //_CODE_:button1:12356:
     // It is safe to enter your event code here  
 } //_CODE_:button1:12356:
 
 * Do not rename this tab!
 * =========================================================
 */

public void load_plan_clicked(GButton source, GEvent event) { //_CODE_:load_plan_button:614249:
  String file_name = trim(load_plan_entry.getText());
  if (!valid_file(file_name)) {
    return;
  }
  plan_manager.import_data(room, "user_data/" + file_name);
} //_CODE_:load_plan_button:614249:

public void save_plan_clicked(GButton source, GEvent event) { //_CODE_:save_plan_button:556429:
  String file_name = trim(save_plan_entry.getText());
  if (!valid_file(file_name)) {
    return;
  }
  plan_manager.export_data(room, "user_data/" + file_name);
} //_CODE_:save_plan_button:556429:

public void screenshot_clicked(GButton source, GEvent event) { //_CODE_:screenshot_button:914232:
  String file_name = trim(screenshot_entry.getText());
  if (!valid_file(file_name)) {
    return;
  }
  plan_manager.screenshot("user_data/" + file_name);
} //_CODE_:screenshot_button:914232:

public void attendance_clicked(GButton source, GEvent event) { //_CODE_:attendance_button:922540:
  String file_name = trim(attendance_entry.getText());
  if (!valid_file(file_name)) {
    return;
  }
  attendance.snapshot(room, "user_data/" + file_name);
} //_CODE_:attendance_button:922540:

public void arrange_clicked(GButton source, GEvent event) { //_CODE_:arrange_button:653003:
  arranger.generate(room);
} //_CODE_:arrange_button:653003:

public void load_names_clicked(GButton source, GEvent event) { //_CODE_:load_names_button:953999:
  String file_name = trim(load_names_entry.getText());
  if (!valid_file(file_name)) {
    return;
  }
  room.load_students("user_data/" + load_names_entry.getText());
} //_CODE_:load_names_button:953999:

public void load_layout_clicked(GButton source, GEvent event) { //_CODE_:load_layout_button:376224:
  String file_name = trim(load_layout_entry.getText());
  if (!valid_file(file_name)) {
    return;
  }
  room.load_layout("user_data/" + file_name);
} //_CODE_:load_layout_button:376224:

public void ok_clicked(GButton source, GEvent event) { //_CODE_:ok_button:567272:
  dialogue.hide();
} //_CODE_:ok_button:567272:

public void unseat_clicked(GButton source, GEvent event) { //_CODE_:unseat_button:354649:
  room.unseat_all_students();
} //_CODE_:unseat_button:354649:

public void add_student_clicked(GButton source, GEvent event) { //_CODE_:add_student_button:639785:
  room.add_student("Student");
} //_CODE_:add_student_button:639785:

public void place_seats_clicked(GButton source, GEvent event) { //_CODE_:place_seats_button:620996:
  // set the toolbar mode based on what's currently selected
  if (mode.equals("Default")) {
    mode = "Seat";
    hide_toolbar();
    place_seats_button.setVisible(true); // show cancel button
  } else {
    mode = "Default";
    show_toolbar();
  }
} //_CODE_:place_seats_button:620996:

public void place_landmarks_clicked(GButton source, GEvent event) { //_CODE_:place_landmarks_button:863163:
  // set the toolbar mode based on what's currently selected
  if (mode.equals("Default")) {
    mode = "Landmark";
    hide_toolbar();
    place_landmarks_button.setVisible(true); // show cancel button
  } else {
    mode = "Default";
    show_toolbar();
  }
} //_CODE_:place_landmarks_button:863163:

public void preferences_clicked(GButton source, GEvent event) { //_CODE_:preferences_button:935664:
  // set the toolbar mode based on what's currently selected
  if (mode.equals("Default")) {
    mode = "Preference";
    hide_toolbar();
    preferences_button.setVisible(true); // show cancel button
  } else {
    mode = "Default";
    show_toolbar();
  }
} //_CODE_:preferences_button:935664:

public void credits_clicked(GButton source, GEvent event) { //_CODE_:credits_button:886407:
  showCredits = true;
  credits_button.setVisible(false);
} //_CODE_:credits_button:886407:

public void name_changed(GTextField source, GEvent event) { //_CODE_:name_entry:538667:
  // make sure to change the correct object's name field
  if (select_type.equals("Student")) {
    room.students.get(select_id).set_name(name_entry.getText());
  } else if (select_type.equals("Landmark")) {
    room.landmarks.get(select_id).name = name_entry.getText();
  }
} //_CODE_:name_entry:538667:

public void attendance_changed(GDropList source, GEvent event) { //_CODE_:attendance_list:330348:
  room.students.get(select_id).attendance = attendance_list.getSelectedText();
} //_CODE_:attendance_list:330348:

public void notes_changed(GTextArea source, GEvent event) { //_CODE_:notes_entry:720819:
  room.students.get(select_id).notes = notes_entry.getText();
} //_CODE_:notes_entry:720819:

public void anchor_clicked(GCheckbox source, GEvent event) { //_CODE_:anchor_toggle:733478:
  room.students.get(select_id).toggle_anchor();
} //_CODE_:anchor_toggle:733478:

public void delete_clicked(GButton source, GEvent event) { //_CODE_:delete_button:805948:
  if (select_type.equals("Student")) {
    room.delete_student(select_id);
  } else if (select_type.equals("Landmark")) {
    room.delete_landmark(select_id);
  } else if (select_type.equals("Seat")) {
    room.delete_seat(select_id);
  }
  clear_selected();
  hover_type = "";
  hover_id = -1;
} //_CODE_:delete_button:805948:



// Create all the GUI controls. 
// autogenerated do not edit
public void createGUI(){
  G4P.messagesEnabled(false);
  G4P.setGlobalColorScheme(GCScheme.GOLD_SCHEME);
  G4P.setMouseOverEnabled(false);
  GButton.useRoundCorners(false);
  G4P.setDisplayFont("Chalkboard", G4P.PLAIN, 14);
  G4P.setInputFont("Chalkboard", G4P.PLAIN, 14);
  G4P.setSliderFont("Chalkboard", G4P.PLAIN, 14);
  surface.setTitle("Anyseat Anywhere");
  load_plan_button = new GButton(this, 500, 540, 135, 30);
  load_plan_button.setText("Load plan from ...");
  load_plan_button.addEventHandler(this, "load_plan_clicked");
  load_plan_entry = new GTextField(this, 640, 540, 120, 30, G4P.SCROLLBARS_NONE);
  load_plan_entry.setText("planDEMO.txt");
  load_plan_entry.setPromptText("File name");
  load_plan_entry.setOpaque(true);
  save_plan_button = new GButton(this, 500, 575, 120, 30);
  save_plan_button.setText("Save plan as ...");
  save_plan_button.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  save_plan_button.addEventHandler(this, "save_plan_clicked");
  save_plan_entry = new GTextField(this, 625, 575, 120, 30, G4P.SCROLLBARS_NONE);
  save_plan_entry.setPromptText("File name");
  save_plan_entry.setOpaque(true);
  screenshot_button = new GButton(this, 500, 610, 160, 30);
  screenshot_button.setText("Save screenshot as ...");
  screenshot_button.setLocalColorScheme(GCScheme.BLUE_SCHEME);
  screenshot_button.addEventHandler(this, "screenshot_clicked");
  label1 = new GLabel(this, 500, 510, 140, 20);
  label1.setText("Import and Export");
  label1.setOpaque(false);
  attendance_button = new GButton(this, 805, 540, 170, 30);
  attendance_button.setText("Record attendance to ...");
  attendance_button.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  attendance_button.addEventHandler(this, "attendance_clicked");
  label2 = new GLabel(this, 805, 510, 140, 20);
  label2.setText("Attendance");
  label2.setOpaque(false);
  attendance_entry = new GTextField(this, 980, 540, 150, 30, G4P.SCROLLBARS_NONE);
  attendance_entry.setText("attendanceDEMO.txt");
  attendance_entry.setPromptText("File name");
  attendance_entry.setOpaque(true);
  label3 = new GLabel(this, 210, 510, 160, 20);
  label3.setText("Classroom controls");
  label3.setOpaque(false);
  arrange_button = new GButton(this, 210, 540, 100, 30);
  arrange_button.setText("Arrange");
  arrange_button.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  arrange_button.addEventHandler(this, "arrange_clicked");
  load_names_button = new GButton(this, 210, 575, 145, 30);
  load_names_button.setText("Load names from ...");
  load_names_button.addEventHandler(this, "load_names_clicked");
  load_layout_button = new GButton(this, 210, 610, 145, 30);
  load_layout_button.setText("Load layout from ...");
  load_layout_button.addEventHandler(this, "load_layout_clicked");
  load_names_entry = new GTextField(this, 360, 575, 120, 30, G4P.SCROLLBARS_NONE);
  load_names_entry.setText("namesDEMO.txt");
  load_names_entry.setPromptText("File name");
  load_names_entry.setOpaque(true);
  load_layout_entry = new GTextField(this, 360, 610, 120, 30, G4P.SCROLLBARS_NONE);
  load_layout_entry.setText("lhss1705.png");
  load_layout_entry.setPromptText("File name");
  load_layout_entry.setOpaque(true);
  screenshot_entry = new GTextField(this, 665, 610, 120, 30, G4P.SCROLLBARS_NONE);
  screenshot_entry.setPromptText("File name");
  screenshot_entry.setOpaque(true);
  dialogue_box = new GPanel(this, 480, 265, 240, 120, "Dialogue");
  dialogue_box.setCollapsible(false);
  dialogue_box.setText("Dialogue");
  dialogue_box.setOpaque(true);
  dialogue_label = new GLabel(this, 7, 25, 225, 50);
  dialogue_label.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  dialogue_label.setText("Something went wrong.");
  dialogue_label.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  dialogue_label.setOpaque(false);
  ok_button = new GButton(this, 80, 83, 80, 30);
  ok_button.setText("OK");
  ok_button.addEventHandler(this, "ok_clicked");
  dialogue_box.addControl(dialogue_label);
  dialogue_box.addControl(ok_button);
  unseat_button = new GButton(this, 325, 540, 130, 30);
  unseat_button.setText("Unseat Students");
  unseat_button.setLocalColorScheme(GCScheme.RED_SCHEME);
  unseat_button.addEventHandler(this, "unseat_clicked");
  add_student_button = new GButton(this, 205, 467, 100, 30);
  add_student_button.setText("Add Student");
  add_student_button.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  add_student_button.addEventHandler(this, "add_student_clicked");
  place_seats_button = new GButton(this, 310, 467, 95, 30);
  place_seats_button.setText("Place Seats");
  place_seats_button.setLocalColorScheme(GCScheme.YELLOW_SCHEME);
  place_seats_button.addEventHandler(this, "place_seats_clicked");
  place_landmarks_button = new GButton(this, 410, 467, 125, 30);
  place_landmarks_button.setText("Place Landmarks");
  place_landmarks_button.setLocalColorScheme(GCScheme.YELLOW_SCHEME);
  place_landmarks_button.addEventHandler(this, "place_landmarks_clicked");
  preferences_button = new GButton(this, 540, 467, 120, 30);
  preferences_button.setText("Add Preferences");
  preferences_button.setLocalColorScheme(GCScheme.YELLOW_SCHEME);
  preferences_button.addEventHandler(this, "preferences_clicked");
  credits_button = new GButton(this, 1125, 610, 65, 30);
  credits_button.setText("Credits");
  credits_button.setLocalColorScheme(GCScheme.PURPLE_SCHEME);
  credits_button.addEventHandler(this, "credits_clicked");
  name_entry = new GTextField(this, 1025, 60, 120, 20, G4P.SCROLLBARS_NONE);
  name_entry.setLocalColorScheme(GCScheme.BLUE_SCHEME);
  name_entry.setOpaque(true);
  name_entry.addEventHandler(this, "name_changed");
  attendance_list = new GDropList(this, 1025, 120, 90, 80, 3, 10);
  attendance_list.setItems(loadStrings("list_330348"), 0);
  attendance_list.setLocalColorScheme(GCScheme.BLUE_SCHEME);
  attendance_list.addEventHandler(this, "attendance_changed");
  notes_entry = new GTextArea(this, 910, 325, 280, 120, G4P.SCROLLBARS_NONE);
  notes_entry.setLocalColorScheme(GCScheme.BLUE_SCHEME);
  notes_entry.setOpaque(true);
  notes_entry.addEventHandler(this, "notes_changed");
  anchor_toggle = new GCheckbox(this, 1025, 100, 120, 20);
  anchor_toggle.setIconAlign(GAlign.LEFT, GAlign.MIDDLE);
  anchor_toggle.setLocalColorScheme(GCScheme.BLUE_SCHEME);
  anchor_toggle.setOpaque(false);
  anchor_toggle.addEventHandler(this, "anchor_clicked");
  delete_button = new GButton(this, 915, 467, 110, 30);
  delete_button.setText("Delete Object");
  delete_button.setLocalColorScheme(GCScheme.RED_SCHEME);
  delete_button.addEventHandler(this, "delete_clicked");
}

// Variable declarations 
// autogenerated do not edit
GButton load_plan_button; 
GTextField load_plan_entry; 
GButton save_plan_button; 
GTextField save_plan_entry; 
GButton screenshot_button; 
GLabel label1; 
GButton attendance_button; 
GLabel label2; 
GTextField attendance_entry; 
GLabel label3; 
GButton arrange_button; 
GButton load_names_button; 
GButton load_layout_button; 
GTextField load_names_entry; 
GTextField load_layout_entry; 
GTextField screenshot_entry; 
GPanel dialogue_box; 
GLabel dialogue_label; 
GButton ok_button; 
GButton unseat_button; 
GButton add_student_button; 
GButton place_seats_button; 
GButton place_landmarks_button; 
GButton preferences_button; 
GButton credits_button; 
GTextField name_entry; 
GDropList attendance_list; 
GTextArea notes_entry; 
GCheckbox anchor_toggle; 
GButton delete_button; 
