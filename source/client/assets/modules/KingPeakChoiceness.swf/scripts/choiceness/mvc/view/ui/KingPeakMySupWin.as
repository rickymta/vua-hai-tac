package choiceness.mvc.view.ui
{
   import choiceness.mvc.mediator.KingPeakMySupMediator;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class KingPeakMySupWin extends PopUpWindow
   {
      
      public static const NAME:String = "choiceness.mvc.view.ui.KingPeakMySupWin";
      
      private var _width:int = 470;
      
      private var _height:int = 352;
      
      public var text:Label;
      
      public var sp:Sprite;
      
      public function KingPeakMySupWin(param1:int = 100, param2:int = 100)
      {
         super(this._width,this._height);
         this.isLive = false;
         setTitleImageData(AssetManager.getImgData("mySup"));
         var _loc3_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc3_.setSize(440,220);
         _loc3_.x = 15;
         _loc3_.y = 35;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 67;
         _loc4_.y = 43;
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc5_.x = 165;
         _loc5_.y = 40;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("matchRule.27"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 260;
         _loc6_.y = 43;
         addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc7_.x = 408;
         _loc7_.y = 40;
         addChild(_loc7_);
         var _loc8_:ScrollPane = new ScrollPane(440,180);
         _loc8_.y = 65;
         addChild(_loc8_);
         this.sp = new Sprite();
         this.sp.x = 25;
         this.sp.y = -8;
         _loc8_.addToPane(this.sp);
         var _loc9_:UISkin = UIManager.getUISkin("split_small_ver");
         _loc9_.x = 164;
         _loc9_.y = 65;
         _loc9_.height = 186;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("split_small_ver");
         _loc10_.x = 406;
         _loc10_.y = 65;
         _loc10_.height = 186;
         addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc11_.x = 45;
         _loc11_.y = 262;
         _loc11_.setSize(380,40);
         addChild(_loc11_);
         this.text = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.text.x = 180;
         this.text.y = 272;
         addChild(this.text);
         var _loc12_:Button = new Button(Globalization.getString("matchRule.12"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc12_.x = this._width - _loc12_.width >> 1;
         _loc12_.y = 315;
         addChild(_loc12_);
         _loc12_.addEventListener(MouseEvent.CLICK,this.onClick);
         AppFacade.instance.registerMediator(new KingPeakMySupMediator(this));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
         AppFacade.instance.removeMediator(KingPeakMySupMediator.NAME);
      }
      
      override public function get width() : Number
      {
         return this._width;
      }
      
      override public function get height() : Number
      {
         return this._height;
      }
   }
}

