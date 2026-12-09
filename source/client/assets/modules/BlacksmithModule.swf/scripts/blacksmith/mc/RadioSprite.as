package blacksmith.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   
   public class RadioSprite extends Sprite
   {
      
      public var index:int = 0;
      
      public var radio:RadioButton;
      
      public function RadioSprite(param1:int, param2:String, param3:String, param4:String, param5:int = 140, param6:int = 0, param7:int = 22)
      {
         super();
         this.index = param1;
         var _loc8_:UISkin = UIManager.getUISkin(param4);
         _loc8_.width = param5;
         param6 && (_loc8_.height = param6);
         _loc8_.x = param7;
         _loc8_.y = 0;
         addChild(_loc8_);
         this.radio = new RadioButton(param2,TextFormatLib.format_0xFFB932_12px,param3,false,UIManager.getMultiUISkin("btn_radio2"));
         this.radio.setTextOffset(28,0);
         this.radio.x = 4;
         addChild(this.radio);
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.radio.enabled = param1;
         mouseChildren = param1;
         mouseEnabled = param1;
      }
   }
}

