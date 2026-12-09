package kingPeakRank.mvc.view.contribPrize
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.activity.view.mc.prize.ActivityPrizeItem;
   import game.xmlParsers.activity.prize.ActivityPrizeXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class ContribPane extends UISprite
   {
      
      public static const PRIZE_MAX_NUM:int = 8;
      
      public var selectBg:UISkin;
      
      public var prizePane:ScrollPane;
      
      public var prizeItemBox:UISprite;
      
      public var prizeRankBg:UISkin;
      
      public var prizeRankLabel:Label;
      
      private var _prizeBarList:Vector.<ActivityPrizeItem>;
      
      private var _updated:Boolean;
      
      public function ContribPane()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(630,380);
         _loc1_.x = -4;
         _loc1_.y = 16;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc2_.x = 136;
         _loc2_.y = 20;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("peakFightRank.64"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc3_.x = -4;
         _loc3_.y = 23;
         _loc3_.width = 140;
         _loc3_.autoSize = "center";
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("ServiceChallenge.52"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc4_.x = 145;
         _loc4_.y = 23;
         _loc4_.width = 450;
         _loc4_.autoSize = "center";
         addChild(_loc4_);
         this.selectBg = UIManager.getUISkin("select_mask");
         this.selectBg.setSize(592,86);
         this.prizePane = new ScrollPane(612,336);
         this.prizePane.x = 6;
         this.prizePane.y = 50;
         addChild(this.prizePane);
         this.prizeItemBox = new UISprite();
         this.prizePane.addToPane(this.prizeItemBox);
         this.prizeRankBg = UIManager.getUISkin("text_bg_2");
         this.prizeRankBg.x = 70;
         this.prizeRankBg.y = 404;
         this.prizeRankBg.setSize(490,66);
         addChild(this.prizeRankBg);
         var _loc5_:TextFormat = new TextFormat("Verdana",12,16772489,null,null,null,null,null,"center",null,null,null,4);
         this.prizeRankLabel = new Label("",_loc5_);
         this.prizeRankLabel.x = 70;
         this.prizeRankLabel.autoSize = "center";
         this.prizeRankLabel.width = 490;
         this.prizeRankLabel.multiline = true;
         this.prizeRankLabel.wordWrap = true;
         addChild(this.prizeRankLabel);
         this._prizeBarList = new Vector.<ActivityPrizeItem>();
      }
      
      public function update() : void
      {
         var _loc3_:ActivityPrizeItem = null;
         var _loc4_:int = 0;
         if(this._updated)
         {
            return;
         }
         this._updated = true;
         this.prizeRankLabel.text = Globalization.getString("peakFightRank.51");
         this.prizeRankLabel.y = (this.prizeRankBg.height - this.prizeRankLabel.height >> 1) + this.prizeRankBg.y;
         var _loc1_:Array = ActivityPrizeXmlManager.getPeakFightContribPrizeInfo();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = new ActivityPrizeItem();
            _loc3_.y = _loc2_ * 87;
            _loc4_ = PRIZE_MAX_NUM - _loc2_;
            if(_loc4_ < 1)
            {
               _loc4_ = 1;
            }
            _loc3_.setPrize(_loc1_[_loc2_],_loc4_);
            this.prizeItemBox.addChild(_loc3_);
            this._prizeBarList.push(_loc3_);
            _loc2_++;
         }
      }
   }
}

