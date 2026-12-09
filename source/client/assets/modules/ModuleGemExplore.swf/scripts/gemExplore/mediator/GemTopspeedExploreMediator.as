package gemExplore.mediator
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.mvc.NoticeConst;
   import gemExplore.command.GemExploreCommand;
   import gemExplore.proxy.GemExploreProxy;
   import gemExplore.view.ExploreTopSpeedWindow;
   import gemExplore.view.GemExploreWindow;
   import gemExplore.view.ui.ExploreTopSpeedUI;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GemTopspeedExploreMediator extends PirateMediator
   {
      
      public static const NAME:String = "GemTopspeedExploreMediator";
      
      private var topspeedWin:ExploreTopSpeedWindow;
      
      private var exploreWindow:GemExploreWindow;
      
      private var mediator:GemExploreMediator;
      
      private var isAutoChange:Boolean = false;
      
      private var selectedBelly:int = 0;
      
      private var selectedStar:int = 0;
      
      private var isAutoSave:Boolean = false;
      
      private var timer:Timer;
      
      public function GemTopspeedExploreMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.topspeedWin = param1 as ExploreTopSpeedWindow;
         this.mediator = GemExploreMediator(this.facade.retrieveMediator(GemExploreMediator.NAME));
         this.exploreWindow = this.mediator._gemExploreWindow as GemExploreWindow;
         this.topspeedWin.showHander = this.showHandler;
         this.topspeedWin.ui.addEventListener(ExploreTopSpeedUI.SAVE_EVENT,this.onSaveHandler);
         this.topspeedWin.ui.addEventListener(ExploreTopSpeedUI.CLOSE_EVENT,this.onCloseHandler);
         this.topspeedWin.ui.addEventListener(ExploreTopSpeedUI.TOPSPEEDEXPLORE_EVENT,this.onExploreHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      public function onComplete() : void
      {
         var _loc1_:CommonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         _loc1_.getUserConfig();
         this.initView();
      }
      
      private function initView() : void
      {
         var boo:Boolean = false;
         var vip:int = 0;
         var xml:XML = null;
         var commonProxy:CommonProxy = null;
         boo = false;
         vip = int(MainData.getInstance().userData.vip);
         xml = XmlManager.vipConfing.vip.(@level == vip)[0];
         boo = xml.@exploreLimit == 1;
         this.topspeedWin.ui.setExploreState(boo);
         commonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         this.topspeedWin.ui.updateView();
         this.topspeedWin.ui.setSelectorView();
      }
      
      private function onSaveHandler(param1:Event) : void
      {
         if(!ExploreTopSpeedWindow.isNormalSave)
         {
            ExploreTopSpeedWindow.isNormalSave = param1 ? true : false;
         }
         this.isAutoChange = this.topspeedWin.ui.isAutoChange;
         this.selectedStar = this.topspeedWin.ui.selectedStar;
         var _loc2_:int = this.isAutoChange ? this.selectedStar : 0;
         var _loc3_:int = int(ExploreTopSpeedWindow.bellyCollection[this.topspeedWin.ui.index]);
         var _loc4_:int = this.topspeedWin.ui.pauseCheck.isCheck ? 1 : 0;
         sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":ExploreTopSpeedWindow.SAVE_KEY,
            "value":[_loc2_,_loc3_,_loc4_],
            "flag":param1,
            "isSave":ExploreTopSpeedWindow.isNormalSave
         });
      }
      
      private function onCloseHandler(param1:Event) : void
      {
         var okFunc:Function = null;
         var noFunc:Function = null;
         var msg:String = null;
         var e:Event = param1;
         okFunc = function():void
         {
            topspeedWin.ui.dispatchEvent(new Event(ExploreTopSpeedUI.SAVE_EVENT));
            topspeedWin.close();
         };
         noFunc = function():void
         {
            topspeedWin.close();
         };
         if(ExploreTopSpeedWindow.initSetArray[0] != ExploreTopSpeedWindow.newSetArray[0] || ExploreTopSpeedWindow.initSetArray[1] != ExploreTopSpeedWindow.newSetArray[1] || ExploreTopSpeedWindow.initSetArray[2] != ExploreTopSpeedWindow.newSetArray[2])
         {
            msg = Globalization.getString("explore.73");
            PopUpCenter.confirmWin(msg,okFunc,noFunc,0,true);
         }
         else
         {
            this.topspeedWin.close();
         }
      }
      
      private function effectHandler(param1:Array) : void
      {
         var len:int;
         var onTimer:Function = null;
         var timerComplete:Function = null;
         var array:Array = param1;
         onTimer = function(param1:TimerEvent):void
         {
            var _loc2_:Function = null;
            if(array[0] is Function)
            {
               _loc2_ = array[0] as Function;
               _loc2_();
               array.shift();
            }
         };
         timerComplete = function(param1:TimerEvent):void
         {
            timer.removeEventListener(TimerEvent.TIMER,onTimer);
            timer.removeEventListener(TimerEvent.TIMER_COMPLETE,timerComplete);
            timer.stop();
            timer.reset();
         };
         if(!array || array.length == 0)
         {
            return;
         }
         len = int(array.length);
         if(!this.timer)
         {
            this.timer = new Timer(1000,len);
         }
         if(!this.timer.hasEventListener(TimerEvent.TIMER))
         {
            this.timer.addEventListener(TimerEvent.TIMER,onTimer);
         }
         if(!this.timer.hasEventListener(TimerEvent.TIMER_COMPLETE))
         {
            this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,timerComplete);
         }
         this.timer.start();
      }
      
      private function onExploreHandler(param1:Event) : void
      {
         var _loc2_:GemExploreProxy = this.facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         if(_loc2_.isGemPosFull())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.baoshilanmantishi,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(ExploreTopSpeedWindow.isTopSpeedExplore)
         {
            return;
         }
         if(MainData.getInstance().userData.belly_num < ExploreTopSpeedWindow.bellyCollection[this.topspeedWin.ui.index])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.68")});
            return;
         }
         this.isAutoSave = true;
         this.onSaveHandler(null);
      }
      
      private function topSpeedExplore() : void
      {
         ExploreTopSpeedWindow.isTopSpeedExplore = true;
         this.selectedBelly = ExploreTopSpeedWindow.bellyCollection[this.topspeedWin.ui.index];
         sendNotification(NoticeConst.CS_TOPSPEED_EXPLORE,[this.mediator.exploreId,this.selectedBelly,ExploreTopSpeedWindow.SAVE_INFO[0]]);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_TOPSPEED_EXPLORE_SAVEINFO,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_GET_TOPSPEED_EXPLORE_SAVEINFO,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_TOPSPEED_EXPLORE,GemExploreCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_TOPSPEED_EXPLORE_SAVEINFO);
         facade.removeCommand(NoticeConst.CS_GET_TOPSPEED_EXPLORE_SAVEINFO);
         facade.removeCommand(NoticeConst.CS_TOPSPEED_EXPLORE);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SET_CONFIG_SAVEINFO,NoticeConst.SC_GET_TOPSPEED_EXPLORE_SAVEINFO,NoticeConst.SC_TOPSPEED_EXPLORE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:CommonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_SET_CONFIG_SAVEINFO:
               ExploreTopSpeedWindow.initSetArray = [this.topspeedWin.ui.autoTransferCheckBox.isCheck ? 1 : 0,this.topspeedWin.ui.fiveStarBox.isCheck ? 1 : 0,this.topspeedWin.ui.pauseCheck.isCheck ? 1 : 0];
               ExploreTopSpeedWindow.SAVE_INFO = _loc3_.userConfigDic[_loc2_];
               ExploreTopSpeedWindow.isNormalSave = true;
               if(this.isAutoSave)
               {
                  this.isAutoSave = false;
                  this.topSpeedExplore();
               }
               break;
            case NoticeConst.SC_GET_TOPSPEED_EXPLORE_SAVEINFO:
               this.topspeedWin.ui.updateView();
               this.topspeedWin.ui.setSelectorView();
               break;
            case NoticeConst.SC_TOPSPEED_EXPLORE:
               this.effectHandler(_loc2_.effectSendFuncs as Array);
               this.mediator.refreshGemInfo();
               this.mediator.playAnimation(this.exploreWindow.exploreMainUI.experienceIconContainer,{"value":int(_loc2_.getExp)});
         }
      }
   }
}

