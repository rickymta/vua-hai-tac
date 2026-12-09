package game.modules.task.view.com
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tree.TreeGpNodeModel;
   
   public class TaskTreeGpNode extends TreeGpNodeModel
   {
      
      private var openBtn:ImgButton;
      
      private var closeBtn:ImgButton;
      
      private var label:Label;
      
      private var bgskin:UISkin;
      
      public function TaskTreeGpNode()
      {
         super();
         this.bgskin = UIManager.getUISkin("descBorder");
         addChild(this.bgskin);
         this.bgskin.setSize(193,22);
         this.buttonMode = true;
         this.mouseChildren = false;
         this.openBtn = new ImgButton(UIManager.getMultiUISkin("btn_add1"));
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("btn_reduce2"));
         this.closeBtn.x = this.openBtn.x = 4;
         this.openBtn.y = 4;
         this.closeBtn.y = (this.openBtn.height - this.closeBtn.height) / 2 + this.openBtn.y + 1 >> 0;
         this.addChild(this.closeBtn);
         this.addChild(this.openBtn);
         this.label = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.label);
         this.label.x = this.closeBtn.x + this.closeBtn.width + 3;
         this.label.y = 1;
      }
      
      override public function handler_selected(param1:UISkin) : void
      {
         param1.parent && param1.parent.removeChild(param1);
      }
      
      override public function set isOpen(param1:Boolean) : void
      {
         super.isOpen = param1;
         this.openBtn.visible = !param1;
         this.closeBtn.visible = !this.openBtn.visible;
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
            this.closeBtn.visible = !this.openBtn.visible;
         }
         else
         {
            this.isOpen = false;
         }
         super.setCanOpen(param1);
      }
   }
}

