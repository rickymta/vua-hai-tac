package game.modules.chat.msgInfo
{
   import flash.events.EventDispatcher;
   import game.modules.chat.events.MsgChangeEvent;
   
   public class MessageCollection extends EventDispatcher
   {
      
      private var _currentChannelMaxMsgs:int;
      
      private var _channelName:String;
      
      public var hasNewMsg:Boolean;
      
      private var _currentChannelAllMsgList:Array;
      
      public function MessageCollection(param1:String, param2:uint = 20)
      {
         super();
         this._channelName = param1;
         this._currentChannelMaxMsgs = param2;
         this._currentChannelAllMsgList = [];
      }
      
      private function isSystem(param1:String) : Boolean
      {
         return param1 == ChannelLib.CHANNEL_SYSTEM || param1 == ChannelLib.SYSTEM_BROADCAST;
      }
      
      public function addMessage(param1:MessageReceive, param2:Boolean = false) : void
      {
         var _loc3_:MsgChangeEvent = null;
         this.hasNewMsg = true;
         this._currentChannelAllMsgList.push(param1);
         if(this._currentChannelAllMsgList.length > this._currentChannelMaxMsgs)
         {
            this._currentChannelAllMsgList.shift();
         }
         _loc3_ = new MsgChangeEvent(MsgChangeEvent.MSGLIST_CHANGE);
         _loc3_.channel = param1.channel;
         param2 && dispatchEvent(_loc3_);
      }
      
      public function removeMessage(param1:MessageReceive) : void
      {
         var _loc2_:int = this._currentChannelAllMsgList.indexOf(param1);
         if(_loc2_ == -1)
         {
            return;
         }
         this._currentChannelAllMsgList.splice(_loc2_,1);
         this.hasNewMsg = true;
      }
      
      public function removeCurChannelAllMessage() : void
      {
         var _loc1_:int = int(this._currentChannelAllMsgList.length);
         var _loc2_:Number = _loc1_ - 1;
         while(_loc2_ >= 0)
         {
            this._currentChannelAllMsgList.pop();
            _loc2_--;
         }
      }
      
      public function getMessageList() : Array
      {
         return this._currentChannelAllMsgList.slice();
      }
      
      public function getCurrentLength() : uint
      {
         return this._currentChannelAllMsgList.length;
      }
      
      public function get maxLength() : uint
      {
         return this._currentChannelMaxMsgs;
      }
      
      public function get channel() : String
      {
         return this._channelName;
      }
   }
}

