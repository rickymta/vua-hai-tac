package game.modules.world.view.com
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class PlayerTxt extends UISprite
   {
      
      private var label:Label;
      
      public var uid:int;
      
      public var uname:String;
      
      public function PlayerTxt()
      {
         super();
         this.label = new Label("",TextFormatLib.format_0xFFED89_12px);
         addChild(this.label);
      }
      
      public function text(param1:String) : void
      {
         this.label.text = param1;
      }
      
      public function init(param1:int, param2:String) : void
      {
         this.label.text = param2;
         this.uid = param1;
         this.uname = param2;
      }
   }
}

