package game.modules.worldboss.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.view.WorldBossCDPane;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class WorldBossCDPaneMediator extends PirateMediator
   {
      
      public static const NAME:String = "WorldBossCDPaneMediator";
      
      private var cdTimer:CountTimer;
      
      public function WorldBossCDPaneMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this.getView().btnGold.addEventListener(MouseEvent.CLICK,this.clickGold);
         this.getView().btnrevive.addEventListener(MouseEvent.CLICK,this.clickRevive);
         this.getView().btnClearCd.addEventListener(MouseEvent.CLICK,this.clickClearCd);
         this.getView().btnExp.addEventListener(MouseEvent.CLICK,this.clickExp);
         this.getView().addEventListener(ModuleEvent.modulePart_Show,this.moduleShowEvent);
         var _loc3_:int = int(XmlManager.worldBossInspireConf.elements()[0].@inspireGold);
         var _loc4_:String = StringUtil.substitute(Globalization.getString("Gl.118"),_loc3_.toString());
         this.getView().btnGold.setToolTip(_loc4_);
         this.getView().btnClearCd.setToolTip(Globalization.getString("Gl.119"));
         this.getView().btnrevive.setToolTip(Globalization.getString("Gl.120"));
         this.cdTimer = new CountTimer();
         this.cdTimer.addEventListener(CountTimer.EVENT_TIMER,this.cdTimerEvent);
         this.cdTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.cdTimerComplete);
         this.getView().addEventListener(ModuleEvent.modulePart_Close,this.viewClose);
      }
      
      private function clickLineUpHandler() : void
      {
         sendNotification(NoticeConst.IS_USE_LINEUP,this.getView().isUseLineUp);
      }
      
      private function viewClose(param1:Event) : void
      {
         this.cdTimer.stop();
      }
      
      private function cdTimerEvent(param1:Event) : void
      {
         this.getView().lblCDtime.text = this.cdTimer.nextTimeFormat;
      }
      
      private function cdTimerComplete(param1:Event) : void
      {
         this.getView().lblCDtime.text = "00:00:00";
         this.getView().btnClearCd.visible = false;
      }
      
      private function moduleShowEvent(param1:ModuleEvent) : void
      {
         var event:ModuleEvent = param1;
         this.getView().btnrevive.visible = true;
         this.updatePos();
         super.checkDataAvialable(function():void
         {
            addTips();
            updateReliveBtn();
         });
         this.updateInc();
         this.updateCd();
      }
      
      private function updateReliveBtn() : void
      {
         this.getView().btnrevive.visible = MainData.getInstance().userData.vip >= int(BossInfo.getInspireXml().@vipReliveLevel);
      }
      
      private function updateCd() : void
      {
         if(!BossInfo.ins().hasCd())
         {
            this.cdTimer.stop();
            this.cdTimerComplete(null);
            return;
         }
         this.getView().btnClearCd.visible = !BossInfo.ins().flags;
         this.cdTimer.start(BossInfo.ins().cdTime());
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().userData];
      }
      
      private function addTips() : void
      {
         var _loc1_:int = int(XmlManager.worldBossInspireConf.elements()[0].@inspireExp);
         var _loc2_:String = StringUtil.substitute(Globalization.getString("Gl.168"),MainData.getInstance().groupData.roleModle.level * _loc1_);
         this.getView().btnExp.setToolTip(_loc2_);
      }
      
      private function updateInc() : void
      {
         this.getView().lblinc.text = "+" + BossInfo.ins().inspire;
         this.getView().uiinc.setToolTip(StringUtil.substitute(Globalization.getString("Gl.121"),BossInfo.ins().inspire));
      }
      
      private function updatePos() : void
      {
         this.getView().x = Core.stgW - this.getView().width >> 1;
         this.getView().y = 110;
      }
      
      private function clickExp(param1:Event) : void
      {
         if(BossInfo.ins().inspire >= int(BossInfo.getInspireXml().@attackLevel))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.122")});
            return;
         }
         sendNotification(NoticeConst.CS_BOSS_INSPIRE);
      }
      
      private function clickGold(param1:Event) : void
      {
         if(BossInfo.ins().inspire >= int(BossInfo.getInspireXml().@attackLevel))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.122")});
            return;
         }
         sendNotification(NoticeConst.CS_BOSS_INSPIREBYGOLD);
      }
      
      private function clickRevive(param1:Event) : void
      {
         var gold:int = 0;
         var okfun:Function = null;
         var event:Event = param1;
         okfun = function():void
         {
            if(MainData.getInstance().userData.gold_num < gold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.124")});
               return;
            }
            sendNotification(NoticeConst.CS_BOSS_REVIVE);
         };
         gold = BossInfo.getReviveGold();
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Boss_RebirthNow))
         {
            okfun();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Gl.123"),gold),okfun,null,0,true);
      }
      
      private function clickClearCd(param1:Event) : void
      {
         var txt:String;
         var okfun:Function = null;
         var event:Event = param1;
         okfun = function():void
         {
            if(!BossInfo.ins().hasCd())
            {
               return;
            }
            if(MainData.getInstance().userData.gold_num < BossInfo.getInspireXml().@clearCdGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.126")});
               return;
            }
            sendNotification(NoticeConst.CS_BOSS_SUBCDTIME);
         };
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Boss_RebirthCD))
         {
            okfun();
            return;
         }
         txt = StringUtil.substitute(Globalization.getString("Gl.125"),BossInfo.getInspireXml().@clearCdGold,BossInfo.getInspireXml().@clearCDTime);
         PopUpCenter.confirmWin(txt,okfun,null,0,true);
      }
      
      public function getView() : WorldBossCDPane
      {
         return this.getViewComponent() as WorldBossCDPane;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               if(this.getView().isShow)
               {
                  this.updatePos();
               }
               break;
            case NoticeConst.SC_BOSS_INSPIRE:
               this.updateInc();
               break;
            case NoticeConst.SC_BOSS_SUBCDTIME:
               this.updateCd();
               break;
            case NoticeConst.USE_LINEUP_SUC:
               _loc2_ = int(param1.getBody());
               this.updateBtn(_loc2_);
               break;
            case NoticeConst.CLICK_LINEUP_BTN:
               this.clickLineUpHandler();
               break;
            case NoticeConst.SAVE_BOSS_LINEUP_SUC:
               this.getView().refreshBtn();
               break;
            case NoticeConst.CHANE_BTN_NAME_LINEUP:
               this.getView().changeBtnName();
         }
      }
      
      private function updateBtn(param1:int) : void
      {
         if(param1 == 0)
         {
            this.getView().isUseLineUp = 1;
            this.getView().btnUseLineUp.text = Globalization.getString("saveBossLineUp.3");
         }
         else
         {
            this.getView().isUseLineUp = 0;
            this.getView().btnUseLineUp.text = Globalization.getString("saveBossLineUp.5");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_BOSS_INSPIRE,NoticeConst.SC_BOSS_SUBCDTIME,NoticeConst.USE_LINEUP_SUC,NoticeConst.CLICK_LINEUP_BTN,NoticeConst.SAVE_BOSS_LINEUP_SUC,NoticeConst.CHANE_BTN_NAME_LINEUP];
      }
   }
}

