package game.modules.worldboss.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.modules.mainUI.view.CountList;
   import game.modules.town.MapId;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.view.WorldBossStatisticsPane;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.Core;
   import mmo.utils.CountTimer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WorldBossStatisticsPaneMediator extends Mediator
   {
      
      public static var Name:String = "WorldBossStatisticsPaneMediator";
      
      private var timer:CountTimer;
      
      public function WorldBossStatisticsPaneMediator(param1:String = null, param2:Object = null)
      {
         super(Name,param2);
         this.getView().btnLeave.addEventListener(MouseEvent.CLICK,this.clickLeave);
         this.getView().addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
         this.getView().addEventListener(ModuleEvent.modulePart_Close,this.closeHandler);
         this.getView().btnShow.addEventListener(MouseEvent.CLICK,this.clickShow);
         this.getView().btnHide.addEventListener(MouseEvent.CLICK,this.clickHide);
         this.timer = new CountTimer();
         this.timer.addEventListener(CountTimer.EVENT_TIMER,this.eventTimer);
         this.timer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.eventComplete);
      }
      
      private function clickShow(param1:Event) : void
      {
         param1.stopPropagation();
         this.showList();
      }
      
      private function clickHide(param1:Event) : void
      {
         param1.stopPropagation();
         this.showList();
      }
      
      private function showList() : void
      {
         this.getView().parent.addChild(this.getView());
         this.getView().addChild(CountList.ins);
         CountList.ins.x = this.getView().btnShow.x + this.getView().btnShow.width / 2;
         CountList.ins.y = this.getView().btnShow.y + this.getView().btnShow.height;
         CountList.ins.show();
      }
      
      private function eventComplete(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_BOSS_OVER);
      }
      
      private function closeHandler(param1:Event) : void
      {
         this.timer.stop();
      }
      
      private function eventTimer(param1:Event) : void
      {
         this.getView().lbltime.text = this.timer.nextTimeFormat;
      }
      
      private function showHandler(param1:ModuleEvent) : void
      {
         if(MapId.showHeroCount < 0)
         {
            sendNotification(NoticeConst.CS_USER_GETSETTINGS);
         }
         this.updatePos();
         var _loc2_:Activity = ActivityManager.getActivityByID(BossInfo.getBossXml(BossInfo.ins().bossId).@activityId);
         this.timer.start(_loc2_.surplusTime());
         this.getView().lblcount.text = BossInfo.ins().user_count.toString();
         this.updateShowBtn();
      }
      
      private function updateShowBtn() : void
      {
         if(MapId.showHeroCount > 0)
         {
            this.getView().btnHide.visible = true;
            this.getView().btnShow.visible = false;
         }
         else
         {
            this.getView().btnHide.visible = false;
            this.getView().btnShow.visible = true;
         }
      }
      
      private function updateBtn() : void
      {
         if(MapId.showHero)
         {
            this.getView().btnHide.visible = true;
            this.getView().btnShow.visible = false;
         }
         else
         {
            this.getView().btnHide.visible = false;
            this.getView().btnShow.visible = true;
         }
      }
      
      private function updatePos() : void
      {
         this.getView().x = Core.stgW - this.getView().width;
         this.getView().y = 12;
      }
      
      private function clickLeave(param1:MouseEvent) : void
      {
         this.timer.stop();
         sendNotification(NoticeConst.CS_BOSS_LEAVEBOSS);
      }
      
      public function getView() : WorldBossStatisticsPane
      {
         return this.getViewComponent() as WorldBossStatisticsPane;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               if(this.getView().isShow)
               {
                  this.updatePos();
               }
               break;
            case NoticeConst.SC_BOSS_UPDATEUSERCOUNT:
               this.getView().lblcount.text = BossInfo.ins().user_count.toString();
               break;
            case NoticeConst.SC_TOWN_HIDE:
               this.updateShowBtn();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_BOSS_UPDATEUSERCOUNT,NoticeConst.SC_TOWN_HIDE];
      }
   }
}

