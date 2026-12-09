package game.modules.world.mediator
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.world.proxys.WorldProxy;
   import game.modules.world.view.WorldResourcesScene;
   import game.modules.world.view.com.AreaPage;
   import game.modules.world.view.com.TitlePanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class WorldResourcesSceneMediator extends PirateMediator
   {
      
      public static const NAME:String = "WordResourcesSceneMediator";
      
      public var _view:WorldResourcesScene;
      
      private var _timer:Timer;
      
      private var _proxy:WorldProxy;
      
      public function WorldResourcesSceneMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         this._view = this.viewComponent as WorldResourcesScene;
         this._view.areaPage.addEventListener(AreaPage.event_pageChange,this.pageChange);
         this._view.titlePanel.addEventListener(TitlePanel.event_clickGotoArea,this.goPort);
         super.checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.CS_PORT_GETCURPORT);
            sendNotification(NoticeConst.CS_PORT_SELFRESOURCEINFO);
         });
         this._proxy = this.facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
            this._timeRun();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         if(this._proxy.festivals)
         {
            this._view.updateFestivals(this._proxy.festivals,_loc1_);
            if(_loc1_ >= this._proxy.festivalsShowTime && _loc1_ <= this._proxy.festivalsHideTime)
            {
               this._view.updateFestivalsCD(TextStyle.formatTime(_loc1_,this._proxy.festivalsShowTime,this._proxy.festivalsHideTime));
            }
            else
            {
               this._view.updateFestivalsCD();
            }
         }
         else
         {
            if(this._view.portId)
            {
               this._proxy.getFestivals(this._view.portId);
            }
            this._view.updateFestivalsCD();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().ownFormationsData,MainData.getInstance().guildData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PORT_RESOURCELIST,NoticeConst.SC_PORT_UPDATERES,NoticeConst.BATTLE_PLAY_END,NoticeConst.SC_PORT_SELFRESOURCEINFO,NoticeConst.SC_PORT_GIVENUPRESOURCE,NoticeConst.STAGE_RESIZE,NoticeConst.PORT_EXTEND_RESOURCE_TIME_BY_GOLD_OK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_PORT_RESOURCELIST:
               this._view.refreshData(param1.getBody());
               this._setTimer();
               break;
            case NoticeConst.SC_PORT_UPDATERES:
               _loc3_ = param1.getBody();
               _loc4_ = int(_loc3_.port_id);
               _loc5_ = int(_loc3_.page_id);
               if(_loc4_ == this._view.portId && _loc5_ == this._view.areaPage.curPage)
               {
                  this._view.callPageData(this._view.areaPage.curPage);
               }
               if(this._view.resStateWin.isNeedChange(_loc5_,_loc3_.resource_info))
               {
                  sendNotification(NoticeConst.CS_PORT_SELFRESOURCEINFO);
               }
               break;
            case NoticeConst.BATTLE_PLAY_END:
               this._view.callPageData(this._view.areaPage.curPage);
               sendNotification(NoticeConst.CS_PORT_SELFRESOURCEINFO);
               break;
            case NoticeConst.SC_PORT_SELFRESOURCEINFO:
               this.updataTownState(this._view.resStateWin.refresh(param1.getBody() as Array));
               break;
            case NoticeConst.SC_PORT_GIVENUPRESOURCE:
               sendNotification(NoticeConst.CS_PORT_SELFRESOURCEINFO);
               _loc2_ = param1.getBody() as Array;
               MainData.getInstance().resourceHoldState.updateDueTime(_loc2_[0],_loc2_[1],_loc2_[2],0);
               break;
            case NoticeConst.STAGE_RESIZE:
               this._view.resetPos();
               break;
            case NoticeConst.PORT_EXTEND_RESOURCE_TIME_BY_GOLD_OK:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("world.5"),param1.getBody()[0] / 3600),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               _loc2_ = this._view.resStateWin.changeOccupyCD(param1.getBody()[0],param1.getBody()[1]);
               if(_loc2_)
               {
                  MainData.getInstance().resourceHoldState.updateDueTime(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]);
               }
         }
      }
      
      private function updataTownState(param1:Array) : void
      {
         var _loc2_:* = int(param1.length - 1);
         while(_loc2_ > -1)
         {
            MainData.getInstance().resourceHoldState.updateDueTime(param1[_loc2_][0],param1[_loc2_][1],param1[_loc2_][2],param1[_loc2_][3]);
            _loc2_--;
         }
      }
      
      private function pageChange(param1:Event) : void
      {
         this._view.callPageData(this._view.areaPage.curPage);
      }
      
      private function goSelfPort(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_SEAPORTFORSELF,MainData.getInstance().userData.curSeaPort);
      }
      
      private function goPort(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_SEAPORT,this._view.portId);
      }
   }
}

