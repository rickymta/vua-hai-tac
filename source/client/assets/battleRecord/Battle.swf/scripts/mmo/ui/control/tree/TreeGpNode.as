package mmo.ui.control.tree
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.TxtLabel;
   
   public class TreeGpNode extends TreeGpNodeModel
   {
      
      private var openBtn:ImgButton;
      
      private var closeBtn:ImgButton;
      
      private var label:TxtLabel;
      
      public function TreeGpNode()
      {
         super();
         this.openBtn = new ImgButton(UIManager.getMultiUISkin("btn_add"));
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("btn_reduce"));
         this.closeBtn.y = this.openBtn.y = 2;
         this.addChild(this.closeBtn);
         this.addChild(this.openBtn);
         this.label = new TxtLabel("",0,TextFormatLib.white_12px,null,16771412,14470022,16771412);
         addChild(this.label);
         this.label.x = this.closeBtn.width + 3;
      }
      
      override public function set isOpen(param1:Boolean) : void
      {
         super.isOpen = param1;
         this.openBtn.visible = !param1;
      }
      
      override public function set data(param1:Object) : void
      {
         this.label.text = param1.toString();
      }
      
      override public function get data() : Object
      {
         return this.label.text;
      }
      
      override public function setCanOpen(param1:Boolean) : void
      {
         if(param1)
         {
            this.openBtn.visible = !this.isOpen;
         }
         else
         {
            this.isOpen = false;
         }
         super.setCanOpen(param1);
      }
   }
}

