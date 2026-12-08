/*
Dialogue.pde

Dialogue class definition
This class is responsible for showing and hiding the message box that appears when a warning is generated.
*/


class Dialogue {

  
    // Fields
    
    boolean visible;
  
    // Constructors
    
    Dialogue() {
        this.hide(); // hidden initially
    }

    // Methods
    
    void draw() {
        // only update the gui's visibility if it needs to be changed
        if (this.visible != dialogue_box.isVisible()) {
            dialogue_box.setVisible(this.visible);
        }
    }
    
    void show(String t) {
        this.visible = true;
        dialogue_label.setText(t);
    }
    
    void hide() {
        this.visible = false;
    }
    

}
