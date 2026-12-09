package game.modules.chat.events
{
   import flash.events.Event;
   import game.modules.chat.msgInfo.MessageReceive;
   
   public class MsgChangeEvent extends Event
   {
      
      public static const SYSTEM_MSG_CHANGE:String = "systemMsgChange";
      
      public static const MSGLIST_CHANGE:String = "msgListChange";
      
      public var changeMsg:MessageReceive;
      
      public var channel:String;
      
      public function MsgChangeEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      override public function clone() : Event
      {
         var _loc1_:MsgChangeEvent = new MsgChangeEvent(type,bubbles,cancelable);
         _loc1_.changeMsg = this.changeMsg;
         _loc1_.channel = this.channel;
         return _loc1_;
      }
      
      override public function toString() : String
      {
         return formatToString("MsgChangeEvent","type","bubbles","cancelable");
      }
   }
}

