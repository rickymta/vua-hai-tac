package game.modules.activity.view.win.prize
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.activity.mediator.TeamPrizeMediator;
   import game.modules.activity.utils.ActivityUtils;
   import game.modules.activity.view.mc.ActivityPromotePrizeUI;
   import game.modules.activity.view.mc.ActivityRankPrizeUI;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.prize.ActivityPrizeXmlManager;
   import game.xmlParsers.activity.prize.WorldTreePrizeData;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TeamChallengePrizeWin extends PopUpWindow
   {
      
      private var _prizeTab:TabPane;
      
      private var _prizeRankUI:ActivityRankPrizeUI;
      
      private var _prizePromoteUI:ActivityPromotePrizeUI;
      
      public function TeamChallengePrizeWin()
      {
         super(ActivityUtils.PRIZE_WIN_WIDTH,ActivityUtils.PRIZE_WIN_HEIGHT);
         this.setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         this._prizeTab = new TabPane([Globalization.getString("ActiTeamChallenge.6"),Globalization.getString("ActiTeamChallenge.7")],0,100);
         this._prizeTab.x = 3;
         this._prizeTab.y = 23;
         pane.addChild(this._prizeTab);
         this._prizeTab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         this._prizeRankUI = new ActivityRankPrizeUI("intro_small_bg");
         this._prizeRankUI.x = 3;
         this._prizeRankUI.y = 50;
         this._prizePromoteUI = new ActivityPromotePrizeUI("intro_small_bg");
         this._prizePromoteUI.x = 3;
         this._prizePromoteUI.y = 50;
         this._prizePromoteUI.getPrizeBtn.addEventListener(MouseEvent.CLICK,this.onGetPrizeHandler);
         AppFacade.instance.registerMediator(new TeamPrizeMediator(this));
      }
      
      private function onPrizeTabChange(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:WorldTreePrizeData = null;
         var _loc7_:WorldTreePrizeData = null;
         var _loc8_:int = 0;
         if(this._prizeTab.selectedIndex == 0)
         {
            this._prizeRankUI.parent && this._prizeRankUI.parent.removeChild(this._prizeRankUI);
            this._prizePromoteUI.setPrizeData(this._prizeTab.selectedIndex);
            pane.addChild(this._prizePromoteUI);
         }
         else
         {
            this._prizePromoteUI.parent && this._prizePromoteUI.parent.removeChild(this._prizePromoteUI);
            _loc2_ = MainData.getInstance().teamChallengeData.preRank;
            _loc3_ = MainData.getInstance().teamChallengeData.id;
            _loc4_ = int(ActivityUtils.getTeamBattlePrizeIds(_loc3_,this._prizeTab.selectedIndex)[0]);
            _loc5_ = ActivityPrizeXmlManager.getScorePrizeInfoById(_loc4_);
            for each(_loc7_ in _loc5_)
            {
               if(_loc2_ >= _loc7_.rankTop && _loc2_ <= _loc7_.rankBottom)
               {
                  _loc6_ = _loc7_;
                  break;
               }
            }
            _loc8_ = _loc6_ ? _loc6_.index : 0;
            this._prizeRankUI.setPrizeData(_loc5_);
            this._prizeRankUI.setRankHighBg(_loc8_);
            if(_loc2_ > 0)
            {
               this._prizeRankUI.setRankText(StringUtil.substitute(Globalization.getString("ActiTeamChallenge.12"),_loc2_));
            }
            else
            {
               this._prizeRankUI.setRankText(Globalization.getString("ActiTeamChallenge.11"));
            }
            pane.addChild(this._prizeRankUI);
         }
      }
      
      private function onGetPrizeHandler(param1:MouseEvent) : void
      {
         var prizeId:int = 0;
         var prizeXml:XML = null;
         var userGrid:int = 0;
         var getItemArr:Array = null;
         var event:MouseEvent = param1;
         prizeId = MainData.getInstance().teamChallengeData.arinaPrizeId;
         prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
         userGrid = MainData.getInstance().bagData.userBag.getLastGridsNum();
         if(prizeXml.@reward_items != "")
         {
            getItemArr = prizeXml.@reward_items.split(",");
            if(userGrid < getItemArr.length)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("valueBook.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_CHALLENGE_GETPRIZE,prizeId);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_CHALLENGE_GETPRIZE,prizeId);
         }
      }
      
      public function setTabIndex(param1:int) : void
      {
         this._prizeTab.selectedIndex = param1;
      }
      
      public function updatePrizeBtn() : void
      {
         this._prizePromoteUI.getPrizeBtn.text = Globalization.getString("openprize.9");
         this._prizePromoteUI.getPrizeBtn.enabled = false;
      }
      
      override public function get posHeight() : Number
      {
         return ActivityUtils.PRIZE_WIN_HEIGHT;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamPrizeMediator.NAME);
         super.dispose();
      }
   }
}

