package choiceness.mvc.view.ui
{
   import choiceness.mvc.mediator.KingPeakMassMediator;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.createLabel;
   
   public class KingPeakMatchMassWin extends PopUpWindow
   {
      
      public static const NAME:String = "choiceness.mvc.view.ui.KingPeakMatchMassWin";
      
      public var sp:UISprite;
      
      public var desc:Label;
      
      public var desc1:Label;
      
      public var scroll:ScrollPane;
      
      public function KingPeakMatchMassWin()
      {
         super(560,380);
         this.isLive = false;
         setTitleImageData(AssetManager.getImgData("gains"));
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.x = 10;
         _loc1_.y = 40;
         _loc1_.setSize(540,230);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc2_.x = 50;
         _loc2_.y = 282;
         _loc2_.setSize(460,50);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 85;
         _loc3_.y = 45;
         addChild(_loc3_);
         createLabel(Globalization.getString("matchRule.26"),215,45,100,this,"left",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 180;
         _loc4_.y = 45;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("matchRule.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 333;
         _loc5_.y = 45;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc6_.x = 290;
         _loc6_.y = 45;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("matchRule.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 417;
         _loc7_.y = 45;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc8_.x = 396;
         _loc8_.y = 45;
         addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("matchRule.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 480;
         _loc9_.y = 45;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc10_.x = 462;
         _loc10_.y = 45;
         addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc11_.x = 528;
         _loc11_.y = 45;
         addChild(_loc11_);
         --_loc4_.x;
         _loc12_.y = _loc4_.y + _loc4_.height + 1;
         _loc12_.height = 196;
         addChild(_loc12_);
         --_loc6_.x;
         _loc13_.y = _loc12_.y;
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
         --_loc11_.x;
         _loc16_.y = _loc14_.y;
         _loc16_.height = 196;
         addChild(_loc16_);
         this.scroll = new ScrollPane(525,190);
         this.scroll.x = 13;
         this.scroll.y = 70;
         addChild(this.scroll);
         this.sp = new UISprite();
         this.sp.y = -2;
         this.scroll.addToPane(this.sp);
         this.desc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.desc.x = 170;
         this.desc.y = 290;
         addChild(this.desc);
         this.desc1 = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.desc1.x = 90;
         this.desc1.y = 305;
         addChild(this.desc1);
         var _loc17_:Button = new Button(Globalization.getString("matchRule.12"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc17_.x = 250;
         _loc17_.y = 338;
         addChild(_loc17_);
         _loc17_.addEventListener(MouseEvent.CLICK,this.onClick);
         AppFacade.instance.registerMediator(new KingPeakMassMediator(this));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(KingPeakMassMediator.NAME);
      }
   }
}

