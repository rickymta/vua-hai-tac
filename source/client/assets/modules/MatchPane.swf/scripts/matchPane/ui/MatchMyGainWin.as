package matchPane.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import matchPane.mediator.MatchMyGainMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class MatchMyGainWin extends PopUpWindow
   {
      
      public var sp:Sprite;
      
      public var outDesc:Label;
      
      public var outDesc1:Label;
      
      public function MatchMyGainWin()
      {
         super(515,380);
         this.isLive = true;
         setTitleImageData(AssetManager.getImgData("gains"));
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.x = 10;
         _loc1_.y = 40;
         _loc1_.setSize(490,230);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc2_.x = 50;
         _loc2_.y = 282;
         _loc2_.setSize(400,50);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 80;
         _loc3_.y = 45;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 150;
         _loc4_.y = 45;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("matchRule.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 300;
         _loc5_.y = 45;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc6_.x = 368;
         _loc6_.y = 45;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("matchRule.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 188;
         _loc7_.y = 45;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc8_.x = 258;
         _loc8_.y = 45;
         addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("matchRule.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 384;
         _loc9_.y = 45;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc10_.x = 420;
         _loc10_.y = 45;
         addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("matchRule.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc11_.x = 430;
         _loc11_.y = 45;
         addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc12_.x = 470;
         _loc12_.y = 45;
         addChild(_loc12_);
         --_loc4_.x;
         _loc13_.y = _loc4_.y + _loc4_.height + 1;
         _loc13_.height = 196;
         addChild(_loc13_);
         --_loc6_.x;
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
         --_loc8_.x;
         _loc17_.y = _loc16_.y;
         _loc17_.height = 196;
         addChild(_loc17_);
         var _loc18_:ScrollPane = new ScrollPane(480,190);
         _loc18_.x = 13;
         _loc18_.y = 70;
         addChild(_loc18_);
         this.sp = new Sprite();
         this.sp.x = -15;
         this.sp.y = -10;
         _loc18_.addToPane(this.sp);
         this.outDesc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.outDesc.x = 160;
         this.outDesc.y = 290;
         addChild(this.outDesc);
         this.outDesc1 = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.outDesc1.x = 155;
         this.outDesc1.y = 305;
         addChild(this.outDesc1);
         var _loc19_:Button = new Button(Globalization.getString("matchRule.12"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc19_.x = 200;
         _loc19_.y = 338;
         addChild(_loc19_);
         _loc19_.addEventListener(MouseEvent.CLICK,this.onClick);
         AppFacade.instance.registerMediator(new MatchMyGainMediator(this));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

