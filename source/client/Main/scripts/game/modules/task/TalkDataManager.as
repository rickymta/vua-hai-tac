package game.modules.task
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import game.events.BaseEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class TalkDataManager
   {
      
      private static var _ins:TalkDataManager;
      
      private var loader:TalkDataLoad = new TalkDataLoad();
      
      private var talkid:int;
      
      private var stepid:int;
      
      private var npcid:int;
      
      public var isStop:Boolean;
      
      public function TalkDataManager()
      {
         super();
         this.loader.addEventListener(IOErrorEvent.IO_ERROR,this.ioErrorHandler);
         this.loader.addEventListener(Event.COMPLETE,this.completeHandler);
      }
      
      public static function get ins() : TalkDataManager
      {
         if(!_ins)
         {
            _ins = new TalkDataManager();
         }
         return _ins;
      }
      
      private function ioErrorHandler(param1:Event) : void
      {
         var _loc2_:int = this.loader.talkid;
         trace("talk载入失败",_loc2_);
         if(this.isStop)
         {
            return;
         }
         if(_loc2_ != this.talkid)
         {
            this.load(this.talkid,this.stepid);
         }
      }
      
      private function completeHandler(param1:BaseEvent) : void
      {
         if(this.isStop)
         {
            return;
         }
         var _loc2_:int = int(param1.data.talkid);
         if(_loc2_ == this.talkid)
         {
            if(this.npcid == int.MIN_VALUE)
            {
               AppFacade.instance.sendNotification(NoticeConst.START_TALK,{
                  "talkid":this.talkid,
                  "stepid":this.stepid
               });
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.SC_CLICKNPC,this.npcid);
            }
         }
         else
         {
            this.load(this.talkid,this.stepid);
         }
      }
      
      public function load(param1:int, param2:int, param3:int = -2147483648) : void
      {
         this.talkid = param1;
         this.stepid = param2;
         this.npcid = param3;
         this.isStop = false;
         this.loader.load(param1,param2);
      }
   }
}

