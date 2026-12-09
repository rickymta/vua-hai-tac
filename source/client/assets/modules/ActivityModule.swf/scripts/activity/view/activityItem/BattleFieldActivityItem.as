package activity.view.activityItem
{
   import activity.manager.ActivityConfigs;
   import activity.view.mc.AutoBattleFightJoin;
   import activity.view.win.pirateBattle.HonourShopWin;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.AssetManager;
   import game.modules.activity.proxy.ActivityProxy;
   import game.modules.task.model.TeamTools;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.Activity;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class BattleFieldActivityItem extends BaseActicityItem
   {
      
      private var _introBtn:Button;
      
      private var _honourBtn:SimpleButton;
      
      private var _honourShopWin:HonourShopWin;
      
      private var _jionFightSetBtn:Button;
      
      private var _autoJoinBattleWin:AutoBattleFightJoin;
      
      private var isCanSetAutoFight:Boolean = false;
      
      public function BattleFieldActivityItem(param1:Activity)
      {
         super(param1);
         this._introBtn = new Button(Globalization.shuoming,null,90);
         this._introBtn.addEventListener(MouseEvent.CLICK,onClickIntroBtn);
         this._introBtn.x = -95;
         joinBtn.x = 10;
         this._honourBtn = AssetManager.getObject("HonourMedalBtn") as SimpleButton;
         this._honourBtn.x = 290;
         this._honourBtn.y = 10;
         this._honourBtn.addEventListener(MouseEvent.CLICK,this.onHonourBtnHandler);
         this._jionFightSetBtn = new Button(Globalization.getString("activity.11"),null,90);
         this._jionFightSetBtn.addEventListener(MouseEvent.CLICK,this.jionFightSetBtnHandler);
         this._jionFightSetBtn.x = 110;
         this._autoJoinBattleWin = new AutoBattleFightJoin();
      }
      
      private function onHonourBtnHandler(param1:MouseEvent) : void
      {
         this._honourShopWin = new HonourShopWin();
         PopUpCenter.addPopUp(HonourShopWin.NAME,this._honourShopWin,true,true);
      }
      
      private function jionFightSetBtnHandler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().groupData.roleModle.level < 40)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.37"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(MainData.getInstance().userData.vip < 6)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("battleFight.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.isCanSetAutoFight)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_TOGET_BATTLEFIGHT_INFO,{"openWin":true});
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("activity.12"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      override public function showBtns() : void
      {
         this.addChild(this._introBtn);
         this.addChild(joinBtn);
         this.addChild(this._jionFightSetBtn);
         if(MainData.getInstance().groupData.roleModle.level < 40)
         {
            joinBtn.setToolTip(Globalization.getString("activity.37"));
         }
         this.addChild(this._honourBtn);
         updateJoinBtnStatus(activityData.isActive());
      }
      
      override protected function onJoinHandler(param1:MouseEvent) : void
      {
         var _loc5_:Date = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:Number = NaN;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         if(TeamTools.isMopup())
         {
            return;
         }
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         var _loc3_:int = int(_loc2_.level);
         if(_loc3_ < ActivityConfigs.PIRATE_BATTLE_LEVEL_LIMIT)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.37"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            _loc5_ = StringToDate.transferOpenTimeToDate();
            _loc6_ = Number(TimeManager.getInstance().getTime());
            _loc7_ = 6 * 24 * 60 * 60 * 1000;
            _loc8_ = _loc6_ - _loc5_.getTime();
            if(_loc8_ < _loc7_)
            {
               _loc9_ = _loc7_ - _loc8_;
               _loc10_ = _loc9_ / 1000;
               _loc11_ = _loc10_ / (24 * 3600);
               _loc12_ = (_loc10_ - _loc11_ * 24 * 3600) / 3600;
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("activity.38"),_loc11_,_loc12_),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(activityData.isInSecondBattle())
         {
            _loc13_ = Number(activityData.secondStartTime());
            _loc14_ = int(_loc13_ / 60);
            _loc15_ = _loc13_ % 60;
            _loc16_ = StringUtil.substitute(Globalization.getString("activity.39"),_loc14_,_loc15_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc16_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc4_:ActivityProxy = AppFacade.instance.retrieveProxy(ActivityProxy.NAME) as ActivityProxy;
         _loc4_.getBattleFightBot("activityLatest");
      }
      
      public function set currentBossSetting(param1:Object) : void
      {
         var _loc2_:int = int(param1.isAuto);
         this.isCanSetAutoFight = Boolean(param1.canSet);
         if(_loc2_ == 1)
         {
            this._jionFightSetBtn.text = Globalization.yishezhi;
         }
         else
         {
            this._jionFightSetBtn.text = Globalization.shezhizidong;
         }
         this.autoJoinBattleWin.setBossBot(param1.isAuto);
      }
      
      override public function get diffX() : int
      {
         return 340;
      }
      
      public function get honourShopWin() : HonourShopWin
      {
         return this._honourShopWin;
      }
      
      public function get autoJoinBattleWin() : AutoBattleFightJoin
      {
         return this._autoJoinBattleWin;
      }
      
      public function openSetWin() : void
      {
         PopUpCenter.addPopUp(AutoBattleFightJoin.NAME,this._autoJoinBattleWin,true,true);
      }
   }
}

