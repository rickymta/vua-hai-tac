package mmo.ui.control.tree.treeStyle2
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.TxtLabel;
   import mmo.ui.control.tree.TreeGpNodeModel;
   
   public class TreeGpNode4 extends TreeGpNodeModel
   {
      
      public var openBtn:ImgButton;
      
      public var closeBtn:ImgButton;
      
      private var label:TxtLabel;
      
      public function TreeGpNode4()
      {
         super();
         this.openBtn = new ImgButton(UIManager.getMultiUISkin("btn_add1"));
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("btn_reduce2"));
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_4");
         _loc1_.width = 140;
         _loc1_.height = 20;
         this.addChild(_loc1_);
         this.openBtn.x = this.closeBtn.x = 4;
         this.openBtn.y = 3;
         this.closeBtn.y = 8;
         this.addChild(this.closeBtn);
         this.addChild(this.openBtn);
         this.label = new TxtLabel("",0,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727],16759090,16759090,16759090);
         addChild(this.label);
         this.label.x = this.closeBtn.width + 10;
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

