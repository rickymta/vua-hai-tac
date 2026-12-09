package kingPeakRank.mvc.view.contribPrize
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class PopularPane extends UISprite
   {
      
      public var prizeTitle1:Label;
      
      public var prizeTitle2:Label;
      
      public var selectBg:UISkin;
      
      public var prizePane:ScrollPane;
      
      public var prizeItemBox:UISprite;
      
      public var prizeRankBg:UISkin;
      
      public var prizeRankLabel:Label;
      
      private var _prizeBarList:Vector.<PopularItem>;
      
      private var _updated:Boolean;
      
      public function PopularPane()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(308,380);
         _loc1_.x = -4;
         _loc1_.y = 16;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc2_.x = 112;
         _loc2_.y = 20;
         addChild(_loc2_);
         this.prizeTitle1 = new Label("",TextFormatLib.format_0xc9a359_12px,null,true);
         this.prizeTitle1.x = 6;
         this.prizeTitle1.y = 23;
         this.prizeTitle1.width = 105;
         this.prizeTitle1.autoSize = "center";
         addChild(this.prizeTitle1);
         this.prizeTitle2 = new Label("",TextFormatLib.format_0xc9a359_12px,null,true);
         this.prizeTitle2.x = 115;
         this.prizeTitle2.y = 23;
         this.prizeTitle2.width = 150;
         this.prizeTitle2.autoSize = "center";
         addChild(this.prizeTitle2);
         this.selectBg = UIManager.getUISkin("select_mask");
         this.selectBg.setSize(592,86);
         this.prizePane = new ScrollPane(290,336);
         this.prizePane.x = 6;
         this.prizePane.y = 50;
         addChild(this.prizePane);
         this.prizeItemBox = new UISprite();
         this.prizePane.addToPane(this.prizeItemBox);
         this.prizeRankBg = UIManager.getUISkin("text_bg_2");
         this.prizeRankBg.x = -4;
         this.prizeRankBg.y = 404;
         this.prizeRankBg.setSize(308,66);
         addChild(this.prizeRankBg);
         var _loc3_:TextFormat = new TextFormat("Verdana",12,16772489,null,null,null,null,null,"center",null,null,null,4);
         this.prizeRankLabel = new Label("",_loc3_);
         this.prizeRankLabel.x = -4;
         this.prizeRankLabel.autoSize = "center";
         this.prizeRankLabel.width = 308;
         this.prizeRankLabel.multiline = true;
         this.prizeRankLabel.wordWrap = true;
         addChild(this.prizeRankLabel);
         this._prizeBarList = new Vector.<PopularItem>();
      }
      
      public function update(param1:int, param2:Array) : void
      {
         var _loc4_:PopularItem = null;
         if(this._updated)
         {
            return;
         }
         this._updated = true;
         this.setLabelText(param1);
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            _loc4_ = new PopularItem();
            _loc4_.setData(param2[_loc3_],_loc3_);
            _loc4_.y = _loc3_ * _loc4_.height;
            this.prizeItemBox.addChild(_loc4_);
            this._prizeBarList.push(_loc4_);
            _loc3_++;
         }
      }
      
      private function setLabelText(param1:int) : void
      {
         switch(param1)
         {
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               this.prizeTitle1.text = Globalization.getString("peakFightRank.54");
               this.prizeTitle2.text = Globalization.getString("peakFightRank.55");
               this.prizeRankLabel.text = Globalization.getString("peakFightRank.52");
               break;
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               this.prizeTitle1.text = Globalization.getString("peakFightRank.56");
               this.prizeTitle2.text = Globalization.getString("peakFightRank.55");
               this.prizeRankLabel.text = Globalization.getString("peakFightRank.53");
         }
         this.prizeRankLabel.y = (this.prizeRankBg.height - this.prizeRankLabel.height >> 1) + this.prizeRankBg.y;
      }
   }
}

