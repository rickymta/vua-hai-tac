package game.modules.guildClub.view
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.modules.guildClub.proxy.GuildClubProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.events.ModuleEvent;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class FeastCountdownMediator extends Mediator
   {
      
      public static var NAME:String = "FeastCountdownMediator";
      
      public var feastSumtime:Number = 300000;
      
      public var feastTimer:Timer;
      
      public function FeastCountdownMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this.getView().addEventListener(ModuleEvent.modulePart_Show,this.show);
         this.getView().experience = 0;
         this.feastTimer = new Timer(10000);
      }
      
      private function timerComplete(param1:Event) : void
      {
         this.feastTimer.stop();
         sendNotification(NoticeConst.CS_GUILD_ENDBANQUET);
      }
      
      override public function onRegister() : void
      {
         this.getView().timer.addEventListener(CountTimer.EVENT_TIMER,this.timerEvent);
         this.getView().timer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.timerComplete);
         this.feastTimer.addEventListener(TimerEvent.TIMER,this.feastTimerEvent);
      }
      
      override public function onRemove() : void
      {
         this.getView().timer.removeEventListener(CountTimer.EVENT_TIMER,this.timerEvent);
         this.getView().timer.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.timerComplete);
         this.feastTimer.removeEventListener(TimerEvent.TIMER,this.feastTimerEvent);
         this.feastTimer.stop();
         this.getView().timer.stop();
      }
      
      private function feastTimerEvent(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_GUILD_REFRESHBANQUET);
      }
      
      private function timerEvent(param1:Event) : void
      {
         this.getView().lblTime.text = this.getView().timer.nextTimeFormat;
      }
      
      private function show(param1:ModuleEvent) : void
      {
         var _loc2_:Object = param1.data;
         this.getView().time = _loc2_[0] as Number;
         if(GuildClubProxy.isAlready)
         {
            this.getView().lblGain.text = Globalization.getString("Gl.7");
            this.getView().lbldesc.text = Globalization.getString("Gl.8");
         }
         else
         {
            this.setGain(_loc2_[1]);
            this.getView().lbldesc.text = Globalization.getString("Gl.9");
         }
         var _loc3_:Number = this.getView().time + this.feastSumtime;
         var _loc4_:Number = _loc3_ - TimeManager.getInstance().getTime();
         this.feastTimer.start();
         this.getView().timer.start(_loc4_ / 1000);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILD_ENDBANQUET,NoticeConst.SC_GUILD_REFRESHBANQUET,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILD_ENDBANQUET:
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_FeastCountdown,ModuleParams.act_Close));
               break;
            case NoticeConst.SC_GUILD_REFRESHBANQUET:
               _loc3_ = _loc2_.experience - this.getView().experience;
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc3_;
               sendNotification(NoticeConst.GUILDCLUB_BANQUETADDEXP,_loc3_);
               this.setGain(_loc2_.experience);
               break;
            case NoticeConst.STAGE_RESIZE:
               this.getView().pos();
         }
      }
      
      public function setGain(param1:Number) : void
      {
         this.getView().experience = param1;
         this.getView().lblGain.text = StringUtil.substitute(Globalization.getString("Globalization.357"),param1);
      }
      
      public function getView() : FeastCountdown
      {
         return this.viewComponent as FeastCountdown;
      }
   }
}

