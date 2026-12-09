package game.modules.activity.view.win.prize
{
   import flash.events.Event;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.ActivityPrizeTypeConst;
   import game.modules.activity.view.mc.ActivityRankPrizeUI;
   import game.xmlParsers.activity.prize.ActivityPrizeXmlManager;
   import game.xmlParsers.activity.prize.WorldTreePrizeData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GuildDefendPrizeWin extends PopUpWindow
   {
      
      public static const WIDTH:int = 640;
      
      public static const HEIGHT:int = 532;
      
      private var _prizeTab:TabPane;
      
      private var _prizeDamageUI:ActivityRankPrizeUI;
      
      private var _prizeLevelUI:ActivityRankPrizeUI;
      
      public function GuildDefendPrizeWin()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         this._prizeTab = new TabPane([Globalization.getString("activity.131"),Globalization.getString("activity.132")],0,100);
         this._prizeTab.x = 3;
         this._prizeTab.y = 23;
         pane.addChild(this._prizeTab);
         this._prizeTab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         this._prizeDamageUI = new ActivityRankPrizeUI("intro_small_bg");
         this._prizeDamageUI.x = 3;
         this._prizeDamageUI.y = 40;
         this._prizeLevelUI = new ActivityRankPrizeUI("intro_small_bg");
         this._prizeLevelUI.x = 3;
         this._prizeLevelUI.y = 40;
         this._prizeTab.selectedIndex = 0;
      }
      
      private function onPrizeTabChange(param1:Event) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:WorldTreePrizeData = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         if(this._prizeTab.selectedIndex == 0)
         {
            this._prizeLevelUI.parent && this._prizeLevelUI.parent.removeChild(this._prizeLevelUI);
            _loc2_ = ActivityPrizeXmlManager.getGuildDefendDamageInfo();
            this._prizeDamageUI.setPrizeData(_loc2_);
            pane.addChild(this._prizeDamageUI);
            _loc5_ = MainData.getInstance().guildData.guildboss_selfrank;
            _loc6_ = "";
            if(_loc5_ <= 0)
            {
               _loc6_ = Globalization.getString("activity.134");
            }
            else
            {
               _loc6_ = StringUtil.substitute(Globalization.getString("activity.135"),_loc5_);
               for each(_loc4_ in _loc2_)
               {
                  if(_loc4_.rankTop <= _loc5_ && _loc5_ <= _loc4_.rankBottom)
                  {
                     _loc3_ = _loc4_.index;
                     break;
                  }
               }
            }
            if(_loc3_ > 0)
            {
               this._prizeDamageUI.setRankHighBg(_loc3_);
            }
            this._prizeDamageUI.setRankText(_loc6_);
         }
         else
         {
            this._prizeDamageUI.parent && this._prizeDamageUI.parent.removeChild(this._prizeDamageUI);
            _loc2_ = ActivityPrizeXmlManager.getGuildDefendLevelInfo();
            this._prizeLevelUI.setPrizeData(_loc2_,ActivityPrizeTypeConst.GUILD_DEFEND_LEVEL);
            pane.addChild(this._prizeLevelUI);
            _loc7_ = MainData.getInstance().guildData.guildboss_level;
            this._prizeLevelUI.setRankText(StringUtil.substitute(Globalization.getString("activity.136"),_loc7_));
            for each(_loc4_ in _loc2_)
            {
               if(_loc4_.rankTop <= _loc5_ && _loc5_ <= _loc4_.rankBottom)
               {
                  _loc3_ = _loc4_.index;
                  break;
               }
            }
            if(_loc3_ == 0)
            {
               return;
            }
            this._prizeLevelUI.setRankHighBg(_loc3_);
         }
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

