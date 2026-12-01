/*
Dialogue.pde

Dialogue class definition
*/


class Dialogue {

  
    // Fields
    
    boolean visible;
  
    // Constructors
    
    Dialogue() {
        this.hide();
    }

    // Methods
    
    void draw() {
        if (this.visible != dialogue_box.isVisible()) { // only update visibility if it needs to be changed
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
