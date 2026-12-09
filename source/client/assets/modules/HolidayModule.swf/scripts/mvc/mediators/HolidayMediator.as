package mvc.mediators
{
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.holiday.HolidayActivity;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mvc.commands.HolidayCommand;
   import mvc.proxys.HolidayProxy;
   import mvc.view.HolidayActivityWindow;
   import mvc.view.HolidayCardWin;
   import mvc.view.HolidayDropWin;
   import mx.resources.ResourceManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HolidayMediator extends Mediator
   {
      
      public static const NAME:String = "HolidayMediator";
      
      private var _viewComponent:HolidayActivityWindow;
      
      private var holidayCardWin:HolidayCardWin;
      
      private var timer:Timer;
      
      private var time:Number;
      
      private var holiActi:HolidayActivity;
      
      public function HolidayMediator(param1:HolidayActivityWindow = null)
      {
         super(NAME);
         this._viewComponent = param1;
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
         this._viewComponent.receiveBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this._viewComponent.btn_drop.addEventListener(MouseEvent.CLICK,this.showDropHandler);
         this._viewComponent.showHander = this.showHandler;
         if(this.holidayCardWin == null)
         {
            this.holidayCardWin = new HolidayCardWin();
         }
      }
      
      private function showDropHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(HolidayDropWin.NAME,new HolidayDropWin(),true,true,this.holiActi);
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         --this.time;
         if(this.time <= 0)
         {
            this.time = 0;
            this.timer.stop();
            this.timer.reset();
         }
         var _loc2_:String = "";
         var _loc3_:uint = Math.floor(this.time / (60 * 60 * 24));
         var _loc4_:int = Math.floor((this.time - _loc3_ * 86400) / (60 * 60));
         var _loc5_:int = Math.floor((this.time - _loc3_ * 86400 - _loc4_ * 3600) / 60);
         var _loc6_:int = Math.floor(this.time - _loc3_ * 86400 - _loc4_ * 3600 - _loc5_ * 60);
         if(_loc3_ > 0)
         {
            _loc2_ = ResourceManager.getInstance().getString("Globalization","Holiday.1",[_loc3_]);
         }
         _loc2_ = _loc2_ + this.formatTime(_loc4_) + ":" + this.formatTime(_loc5_) + ":" + this.formatTime(_loc6_);
         this._viewComponent.countdownTxt.text = _loc2_;
      }
      
      private function formatTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         if(this._viewComponent.count < 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","Holiday.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this.holidayCardWin.resetUI();
         PopUpCenter.addPopUp(HolidayCardWin.NAME,this.holidayCardWin,true,true);
      }
      
      public function showHandler(param1:Object) : void
      {
         var _loc2_:String = null;
         this.sendNotification(NoticeConst.HOLIDAY_INFO);
         this.holiActi = HolidayActivityManager.getInstance().getActiveHoliday();
         if(this.holiActi != null)
         {
            _loc2_ = decodeURIComponent(this.holiActi.timeInfo.toString()).replace(/\\n/g,"\n");
            if(_loc2_.indexOf("\n") != -1)
            {
               this._viewComponent.timeTxt.y = 205;
               this._viewComponent.timeInfoTxt.y = 223;
            }
            else
            {
               this._viewComponent.timeInfoTxt.y = 243;
               this._viewComponent.timeTxt.y = 225;
            }
            this._viewComponent.timeInfoTxt.htmlText = _loc2_;
            this._viewComponent.descriptionTxt1.htmlText = decodeURIComponent(this.holiActi.discribe.toString()).replace(/\\n/g,"\n");
            this._viewComponent.descriptionTxt2.htmlText = decodeURIComponent(this.holiActi.introduce.toString()).replace(/\\n/g,"\n");
            this._viewComponent.activityImg.setData(UrlManager.getHolidayActivityIMG(this.holiActi.icon));
            this.time = this.holiActi.surplusTime();
            this._viewComponent.isOpen = this.holiActi.kaiqi;
            this._viewComponent.drop = this.holiActi.drop;
            this.timer.start();
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(HolidayProxy.NAME))
         {
            facade.registerProxy(new HolidayProxy());
         }
         facade.registerCommand(NoticeConst.HOLIDAY_INFO,HolidayCommand);
         facade.registerCommand(NoticeConst.HOLIDAY_FLOPCARDS,HolidayCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.HOLIDAY_INFO);
         facade.removeCommand(NoticeConst.HOLIDAY_FLOPCARDS);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_HOLIDAY_INFO,NoticeConst.SC_HOLIDAY_FLOPCARDS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_HOLIDAY_INFO:
               if(!Boolean(_loc2_))
               {
                  return;
               }
               this._viewComponent.setInfo(_loc2_);
               this.holidayCardWin.setCount(_loc2_.times);
               break;
            case NoticeConst.SC_HOLIDAY_FLOPCARDS:
               this.holidayCardWin.setCardInfo(_loc2_);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}

