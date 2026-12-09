package kingPeakRank.mvc.view
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import kingPeakRank.mvc.mediator.KingPeakRankMediator;
   import kingPeakRank.mvc.proxy.data.RankListVO;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import kingPeakRank.mvc.view.mc.RankList;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.utils.CountTimer;
   import util.Globalization;
   
   public class KingPeakRankWin extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var btn_close:ImgButton;
      
      public var rank_tab:TabPane;
      
      public var name_title:Label;
      
      public var rankDesc_txt:Label;
      
      public var award_time:Label;
      
      public var rankList:RankList;
      
      public var btn_refresh:Button;
      
      public var refresh_time:Label;
      
      public var btn_exchangeShop:Button;
      
      public var btn_rewardPreview:Button;
      
      public function KingPeakRankWin()
      {
         super();
         isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("bg_edge_blue");
         _loc1_.setSize(234,350);
         _loc1_.x = 0;
         _loc1_.y = 30;
         addChild(_loc1_);
         var _loc2_:Array = [Globalization.getString("peakFightRank.30"),Globalization.getString("peakFightRank.31"),Globalization.getString("peakFightRank.32")];
         this.rank_tab = new TabPane(_loc2_,0,70);
         this.rank_tab.x = 5;
         this.rank_tab.y = 30;
         addChild(this.rank_tab);
         this.name_title = new Label("",TextFormatLib.format_0xFFF000_12px,[FilterLib.glow_0x272727]);
         this.name_title.autoSize = TextFieldAutoSize.CENTER;
         this.name_title.x = 0;
         this.name_title.width = 234;
         this.name_title.y = 38;
         addChild(this.name_title);
         _loc1_ = UIManager.getUISkin("line_blue");
         _loc1_.width = 234;
         _loc1_.x = 0;
         _loc1_.y = 56;
         addChild(_loc1_);
         var _loc3_:UISprite = new UISprite();
         _loc3_.x = 171;
         _loc3_.y = 63;
         addChild(_loc3_);
         _loc3_.setToolTip(Globalization.getString("peakFightRank.33"));
         this.rankDesc_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.rankDesc_txt.htmlText = Globalization.getString("peakFightRank.34");
         _loc3_.addChild(this.rankDesc_txt);
         this.award_time = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.award_time.x = 90;
         this.award_time.y = 80;
         addChild(this.award_time);
         this.rankList = new RankList();
         this.rankList.x = 10;
         this.rankList.y = 98;
         addChild(this.rankList);
         this.btn_refresh = this.createButton(Globalization.getString("peakFightRank.35"),TextFormatLib.format_0xFFB932_12px,75,"btn_normal",73,343);
         addChild(this.btn_refresh);
         this.refresh_time = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.refresh_time.x = 148;
         this.refresh_time.y = 349;
         addChild(this.refresh_time);
         this.btn_exchangeShop = this.createButton(Globalization.getString("peakFightRank.36"),TextFormatLib.format_0xFFB932_12px,75,"btn_normal",15,380);
         addChild(this.btn_exchangeShop);
         this.btn_rewardPreview = this.createButton(Globalization.getString("peakFightRank.37"),TextFormatLib.format_0xFFB932_12px,100,"btn_normal",106,380);
         addChild(this.btn_rewardPreview);
         AppFacade.instance.registerMediator(new KingPeakRankMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(KingPeakRankMediator.NAME);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
         this.x = Boolean(param1) && Boolean(param1.x) ? Number(param1.x) : 400;
         this.y = Boolean(param1) && Boolean(param1.y) ? Number(param1.y) : 10;
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      public function updateContribution(param1:int, param2:RankListVO, param3:Boolean = false) : void
      {
         this.name_title.text = this.getNameTitle(param1);
         this.rankList.updateData(param1,param2.rank_list,param3,param2.total_page);
      }
      
      public function updatePopularity(param1:int, param2:RankListVO) : void
      {
         this.name_title.text = this.getNameTitle(param1);
         this.rankList.updateData(param1,param2.rank_list);
      }
      
      private function getNameTitle(param1:int) : String
      {
         switch(param1)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
               return Globalization.getString("peakFightRank.38");
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               return Globalization.getString("peakFightRank.39");
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               return Globalization.getString("peakFightRank.40");
            default:
               return "";
         }
      }
      
      public function updateRefreshCD(param1:int) : void
      {
         this.refresh_time.htmlText = param1 > 0 ? CountTimer.formatTime(param1,CountTimer.showType_hour_minutes_seconds) : "";
      }
      
      public function updateAwardCD(param1:int) : void
      {
         this.award_time.htmlText = Globalization.getString("peakFightRank.41") + CountTimer.formatTime(param1,CountTimer.showType_hour_minutes_seconds);
      }
      
      private function createButton(param1:String, param2:TextFormat, param3:Number, param4:String, param5:Number, param6:Number) : Button
      {
         var _loc7_:Button = new Button(param1,param2,param3,UIManager.getMultiUISkin(param4));
         _loc7_.setTextOffset(0,-1);
         _loc7_.x = param5;
         _loc7_.y = param6;
         this.addChild(_loc7_);
         return _loc7_;
      }
   }
}

