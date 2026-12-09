package game.modules.worldResBattle
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.mvc.NoticeConst;
   import game.xmlParsers.worldRes.WorldResTimeTool;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class WorldResBattleProxy extends Proxy
   {
      
      public static const NAME:String = "WorldResBattleProxy";
      
      private var timer:Timer;
      
      private var tempTimePart:int = -1;
      
      public function WorldResBattleProxy()
      {
         super(NAME);
         this.timer = new Timer(1000,int.MAX_VALUE);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimer);
         this.timer.start();
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         if(this.tempTimePart != WorldResTimeTool.instance.getTimePart())
         {
            this.tempTimePart = WorldResTimeTool.instance.getTimePart();
            if(this.tempTimePart == 2 || this.tempTimePart == 4)
            {
               sendNotification(NoticeConst.SHOW_WORLDSOURCEBATTLE,true);
            }
            else
            {
               sendNotification(NoticeConst.SHOW_WORLDSOURCEBATTLE,false);
            }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.onTimer);
         this.timer = null;
      }
   }
}

