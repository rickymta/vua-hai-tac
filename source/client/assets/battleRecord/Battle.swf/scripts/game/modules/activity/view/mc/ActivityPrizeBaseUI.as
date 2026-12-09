package game.modules.activity.view.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class ActivityPrizeBaseUI extends Sprite
   {
      
      public static const PRIZE_BG_WIDTH:int = 595;
      
      public static const PRIZE_BG_HEIGHT:int = 86;
      
      protected var selectBg:UISkin;
      
      protected var prizeItemPane:ScrollPane;
      
      protected var prizeItemBox:UISprite;
      
      private var _prizeRankLabel:Label;
      
      protected var prizeItemArr:Array = [];
      
      public var prizeTitle1:Label;
      
      public function ActivityPrizeBaseUI(param1:String = "stridePrizeBg")
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin(param1);
         _loc2_.setSize(625,384);
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 140;
         _loc3_.y = 2;
         this.addChild(_loc3_);
         this.prizeTitle1 = new Label(Globalization.getString("ServiceChallenge.51"),TextFormatLib.format_0xc9a359_12px,null,true);
         this.prizeTitle1.y = 6;
         this.prizeTitle1.width = 130;
         this.prizeTitle1.autoSize = "center";
         this.addChild(this.prizeTitle1);
         var _loc4_:Label = new Label(Globalization.getString("ServiceChallenge.52"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc4_.x = 110;
         _loc4_.y = 6;
         _loc4_.width = 370;
         _loc4_.autoSize = "center";
         this.addChild(_loc4_);
         this.prizeItemPane = new ScrollPane(620,336);
         this.prizeItemPane.y = 36;
         this.addChild(this.prizeItemPane);
         this.prizeItemBox = new UISprite();
         this.prizeItemBox.x = 10;
         this.prizeItemPane.addToPane(this.prizeItemBox);
         this.selectBg = UIManager.getUISkin("select_mask");
         this.selectBg.setSize(PRIZE_BG_WIDTH,PRIZE_BG_HEIGHT);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(493,28);
         _loc5_.x = PRIZE_BG_WIDTH - _loc5_.width >> 1;
         _loc5_.y = _loc2_.height + 8;
         this.addChild(_loc5_);
         this._prizeRankLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px,null,true);
         this._prizeRankLabel.autoSize = "center";
         this._prizeRankLabel.x = _loc5_.x;
         this._prizeRankLabel.y = _loc5_.y + 4;
         this._prizeRankLabel.width = 493;
         this.addChild(this._prizeRankLabel);
      }
      
      public function setPrizeData(param1:Object, param2:int = 0) : void
      {
      }
      
      public function setRankText(param1:String) : void
      {
         this._prizeRankLabel.text = param1 ? param1 : "";
      }
      
      public function setRankHighBg(param1:int) : void
      {
      }
   }
}

