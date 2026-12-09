package matchPane.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import matchPane.mediator.MassMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class MatchMassWin extends PopUpWindow
   {
      
      public var sp:Sprite;
      
      public var desc:Label;
      
      public var desc1:Label;
      
      public function MatchMassWin(param1:int = 100, param2:int = 100)
      {
         super(500,380);
         this.isLive = true;
         setTitleImageData(AssetManager.getImgData("gains"));
         var _loc3_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc3_.x = 10;
         _loc3_.y = 40;
         _loc3_.setSize(480,230);
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc4_.x = 50;
         _loc4_.y = 282;
         _loc4_.setSize(400,50);
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 85;
         _loc5_.y = 45;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc6_.x = 180;
         _loc6_.y = 45;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("matchRule.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 222;
         _loc7_.y = 45;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc8_.x = 290;
         _loc8_.y = 45;
         addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("matchRule.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 317;
         _loc9_.y = 45;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc10_.x = 370;
         _loc10_.y = 45;
         addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("matchRule.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc11_.x = 395;
         _loc11_.y = 45;
         addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc12_.x = 450;
         _loc12_.y = 45;
         addChild(_loc12_);
         --_loc6_.x;
         _loc13_.y = _loc6_.y + _loc6_.height + 1;
         _loc13_.height = 196;
         addChild(_loc13_);
         --_loc8_.x;
         _loc14_.y = _loc13_.y;
         _loc14_.height = 196;
         addChild(_loc14_);
         --_loc10_.x;
         _loc15_.y = _loc14_.y;
         _loc15_.height = 196;
         addChild(_loc15_);
         --_loc12_.x;
         _loc16_.y = _loc15_.y;
         _loc16_.height = 196;
         addChild(_loc16_);
         var _loc17_:ScrollPane = new ScrollPane(465,190);
         _loc17_.x = 13;
         _loc17_.y = 70;
         addChild(_loc17_);
         this.sp = new Sprite();
         this.sp.y = -2;
         _loc17_.addToPane(this.sp);
         this.desc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.desc.x = 170;
         this.desc.y = 290;
         addChild(this.desc);
         this.desc1 = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.desc1.x = 60;
         this.desc1.y = 305;
         addChild(this.desc1);
         var _loc18_:Button = new Button(Globalization.getString("matchRule.12"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc18_.x = 200;
         _loc18_.y = 338;
         addChild(_loc18_);
         _loc18_.addEventListener(MouseEvent.CLICK,this.onClick);
         AppFacade.instance.registerMediator(new MassMediator(this));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

