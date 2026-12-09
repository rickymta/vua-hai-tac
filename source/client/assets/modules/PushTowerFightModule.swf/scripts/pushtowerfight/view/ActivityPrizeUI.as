package pushtowerfight.view
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class ActivityPrizeUI extends Sprite
   {
      
      public static const PRIZE_BG_WIDTH:int = 595;
      
      public static const PRIZE_BG_HEIGHT:int = 86;
      
      private var _selectBg:UISkin;
      
      private var _prizeItemPane:ScrollPane;
      
      private var _prizeItemBox:UISprite;
      
      private var _prizeRankLabel:Label;
      
      private var _prizeItemArr:Array = [];
      
      public function ActivityPrizeUI(param1:String = "stridePrizeBg")
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin(param1);
         _loc2_.setSize(625,384);
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 140;
         _loc3_.y = 2;
         this.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("ServiceChallenge.51"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc4_.y = 6;
         _loc4_.width = 130;
         _loc4_.autoSize = "center";
         this.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("ServiceChallenge.52"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc5_.x = 110;
         _loc5_.y = 6;
         _loc5_.width = 370;
         _loc5_.autoSize = "center";
         this.addChild(_loc5_);
         this._prizeItemPane = new ScrollPane(620,336);
         this._prizeItemPane.y = 36;
         this.addChild(this._prizeItemPane);
         this._prizeItemBox = new UISprite();
         this._prizeItemBox.x = 10;
         this._prizeItemPane.addToPane(this._prizeItemBox);
         this._selectBg = UIManager.getUISkin("select_mask");
         this._selectBg.setSize(PRIZE_BG_WIDTH,PRIZE_BG_HEIGHT);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc6_.x = 0;
         _loc6_.y = _loc2_.height + 8;
         _loc6_.setSize(625,28);
         this.addChild(_loc6_);
         this._prizeRankLabel = new Label(Globalization.getString("PushTowerFightTuituPan.7"),TextFormatLib.format_verdana_0xffed89_12px,null,true);
         this._prizeRankLabel.x = 0;
         this._prizeRankLabel.y = _loc6_.y + 4;
         this._prizeRankLabel.width = 625;
         this._prizeRankLabel.autoSize = "center";
         this.addChild(this._prizeRankLabel);
      }
      
      public function setPrizeItem(param1:Array) : void
      {
         var _loc4_:ActivityPrizeItem = null;
         if(param1.length == 0)
         {
            return;
         }
         while(this._prizeItemBox.numChildren)
         {
            this._prizeItemBox.removeChildAt(0) as ActivityPrizeItem;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._prizeItemArr[_loc3_])
            {
               _loc4_ = this._prizeItemArr[_loc3_];
            }
            else
            {
               _loc4_ = new ActivityPrizeItem();
               this._prizeItemArr.push(_loc4_);
            }
            _loc4_.y = _loc3_ * 86;
            this._prizeItemBox.addChild(_loc4_);
            _loc4_.setPrize(param1[_loc3_]);
            _loc3_++;
         }
      }
      
      public function setRankText(param1:String) : void
      {
         this._prizeRankLabel.text = param1 ? param1 : "";
      }
      
      public function setRankHighBg(param1:int, param2:int) : void
      {
         if(param2 == -1)
         {
            return;
         }
         if(param1 > 0)
         {
            this._prizeItemArr[param2 - 1].addChildAt(this._selectBg,1);
         }
         else
         {
            this._selectBg.parent && this._selectBg.parent.removeChild(this._selectBg);
         }
         this._prizeItemPane.nowUpdateUI();
         this._prizeItemPane.scrollTo((param2 - 1) / (this._prizeItemArr.length - 1));
      }
   }
}

