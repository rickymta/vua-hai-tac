package formation.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class FormationInfoMC extends Sprite
   {
      
      public var name_label:Label;
      
      public var upValue_label:Label;
      
      public var level_label:Label;
      
      public var friend_label:Label;
      
      public var experence_label:Label;
      
      public var name_txt:Label;
      
      public var level_txt:Label;
      
      public var experence_txt:Label;
      
      public var ability_desc:Label;
      
      public var desc:Label;
      
      public function FormationInfoMC()
      {
         super();
         this.createBgSkin(6,10);
         this.createBgSkin(134,10);
         this.name_label = this.createLabel(Globalization.getString("formation.3"),6,10,60,TextFieldAutoSize.CENTER,TextFormatLib.format_0xFFB932_12px);
         addChild(this.name_label);
         this.level_label = this.createLabel(Globalization.getString("formation.4"),134,10,60,TextFieldAutoSize.CENTER,TextFormatLib.format_0xFFB932_12px);
         addChild(this.level_label);
         this.name_txt = this.createLabel("",65,10,60,TextFieldAutoSize.CENTER,TextFormatLib.format_0xFFF5CE_12px);
         addChild(this.name_txt);
         this.level_txt = this.createLabel("",193,10,60,TextFieldAutoSize.CENTER,TextFormatLib.format_0xFFF5CE_12px);
         addChild(this.level_txt);
         this.ability_desc = this.createLabel("",6,46,240,TextFieldAutoSize.LEFT,TextFormatLib.format_0xFFED89_12px);
         addChild(this.ability_desc);
      }
      
      private function createLabel(param1:String, param2:int, param3:int, param4:int, param5:String, param6:TextFormat) : Label
      {
         var _loc7_:Label = new Label(param1,param6,[FilterLib.glow_0x272727]);
         _loc7_.autoSize = param5;
         _loc7_.x = param2;
         _loc7_.y = param3;
         _loc7_.width = param4;
         _loc7_.height = 18;
         return _loc7_;
      }
      
      private function createBgSkin(param1:int, param2:int, param3:int = 119) : void
      {
         var _loc4_:UISkin = UIManager.getUISkin("level_bg");
         _loc4_.setSize(param3,18);
         _loc4_.x = param1;
         _loc4_.y = param2;
         addChild(_loc4_);
      }
   }
}

