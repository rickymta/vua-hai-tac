package ChallengeGuild.view
{
   import ChallengeGuild.mediator.ChallengeGuildSupportMediator;
   import flash.events.MouseEvent;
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
   
   public class MyChangeGuildArms extends PopUpWindow
   {
      
      private var _width:int = 462;
      
      private var _height:int = 352;
      
      public var text:Label;
      
      public var sp:UISprite;
      
      public function MyChangeGuildArms()
      {
         super(this._width,this._height);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("mySup").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(440,220);
         _loc1_.x = 15;
         _loc1_.y = 35;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 67;
         _loc2_.y = 43;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 165;
         _loc3_.y = 40;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("matchRule.27"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 260;
         _loc4_.y = 43;
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc5_.x = 408;
         _loc5_.y = 40;
         addChild(_loc5_);
         var _loc6_:ScrollPane = new ScrollPane(440,180);
         _loc6_.y = 65;
         addChild(_loc6_);
         this.sp = new UISprite();
         this.sp.x = 25;
         this.sp.y = -8;
         _loc6_.addToPane(this.sp);
         var _loc7_:UISkin = UIManager.getUISkin("split_small_ver");
         _loc7_.x = 164;
         _loc7_.y = 65;
         _loc7_.height = 186;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("split_small_ver");
         _loc8_.x = 406;
         _loc8_.y = 65;
         _loc8_.height = 186;
         addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc9_.x = 45;
         _loc9_.y = 262;
         _loc9_.setSize(380,40);
         addChild(_loc9_);
         this.text = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.text.x = 50;
         this.text.y = 272;
         this.text.width = 360;
         this.text.autoSize = "center";
         addChild(this.text);
         var _loc10_:Button = new Button(Globalization.getString("matchRule.12"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc10_.x = this._width - _loc10_.width >> 1;
         _loc10_.y = 315;
         addChild(_loc10_);
         _loc10_.addEventListener(MouseEvent.CLICK,this.onClick);
         AppFacade.instance.registerMediator(new ChallengeGuildSupportMediator(this));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

