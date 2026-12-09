package
{
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.net.URLRequest;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class UserHeadMC extends UISprite
   {
      
      public var icon:Sprite;
      
      public var label_name:Label;
      
      public var ldr:Loader;
      
      public function UserHeadMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("renren_head_bg");
         _loc1_.x = 9;
         addChild(_loc1_);
         this.icon = new Sprite();
         this.icon.x = 13;
         this.icon.y = 4;
         addChild(this.icon);
         var _loc2_:Sprite = new Sprite();
         _loc2_.graphics.beginFill(0);
         _loc2_.graphics.drawRoundRect(0,0,50,50,4,4);
         _loc2_.graphics.endFill();
         this.icon.addChild(_loc2_);
         this.icon.mask = _loc2_;
         this.label_name = new Label("",TextFormatLib.format_0xFFFFFF_12px,[]);
         this.label_name.autoSize = "center";
         this.label_name.y = 60;
         this.label_name.x = 0;
         this.label_name.width = 76;
         addChild(this.label_name);
      }
      
      public function setImg(param1:String) : void
      {
         this.ldr = new Loader();
         this.icon.addChild(this.ldr);
         this.ldr.load(new URLRequest(param1));
      }
      
      override public function dispose() : void
      {
         this.icon.removeChild(this.ldr);
         super.dispose();
      }
   }
}

