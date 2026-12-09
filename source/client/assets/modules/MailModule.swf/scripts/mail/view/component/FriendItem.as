package mail.view.component
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   
   public class FriendItem extends ItemRender
   {
      
      private var lvTF:Label;
      
      private var userNameTF:Label;
      
      public var userName:String;
      
      public function FriendItem()
      {
         super();
         this.lvTF = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],false);
         this.lvTF.x = 4;
         this.lvTF.y = 2;
         this.lvTF.width = 50;
         this.lvTF.mouseEnabled = false;
         this.lvTF.autoSize = TextFieldAutoSize.LEFT;
         this.addChild(this.lvTF);
         this.userNameTF = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],false);
         this.userNameTF.x = 52;
         this.userNameTF.autoSize = TextFieldAutoSize.LEFT;
         this.userNameTF.y = 2;
         this.userNameTF.width = 50;
         this.userNameTF.mouseEnabled = false;
         this.addChild(this.userNameTF);
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(16777215,0);
         _loc1_.graphics.drawRect(0,0,150,23);
         _loc1_.graphics.endFill();
         this.addChild(_loc1_);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.lvTF.text = " lv." + param1[0];
         this.userNameTF.text = param1[1];
         this.userName = param1.funame;
      }
   }
}

