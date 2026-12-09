package game.modules.arena
{
   import flash.utils.ByteArray;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Base64Coder;
   
   public class ArenaNoticeProxy extends Proxy
   {
      
      public static const NAME:String = "ArenaNoticeProxy";
      
      private var _history:Vector.<ArenaNoticeData>;
      
      public var showing:Boolean;
      
      private const MAX_ITEM_NUM:int = 3;
      
      private var fakeCallBackData:String = "eNrjZGbk4mYULMgvzizJzM9jYZIsS4zPLyjIz0vNKynm5GZkYWRhZWFn4WDhFk4sSs1LjM8tTudilE9JTUvNS4mH62OUTiwpSUzOji9KLchJrGRpeLbzkyhUUWlmCkvTXjFRuIpiFkZxKKckMzeV1fGK8L5QBwYGmAqQhsZ5bDA1eYm5qWzCHpU5T1cvfrppljjUWLAw74vu/hf9m+ShShH+YGQEAL4eS3Y=";
      
      public function ArenaNoticeProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ARENA_DEFEATEDNOTICE,this.handleNotice);
         this._history = new Vector.<ArenaNoticeData>();
      }
      
      override public function onRemove() : void
      {
      }
      
      public function requestArenaState() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_ARENA_DEFEATEDNOTICE,this.handleGetNotice);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ARENA_DEFEATEDNOTICE,new SocketCallback(NetConst.CS_GET_ARENA_DEFEATEDNOTICE));
      }
      
      public function resetData() : void
      {
         this._history.length = 0;
      }
      
      public function fakeOneData() : void
      {
         var _loc5_:ArenaNoticeData = null;
         var _loc1_:ByteArray = util.Base64Coder.decodeToByteArray(this.fakeCallBackData);
         _loc1_.uncompress();
         var _loc2_:Array = _loc1_.readObject() as Array;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new ArenaNoticeData();
            _loc5_.praseData(_loc2_[_loc4_].arena_msg);
            this._history.unshift(_loc5_);
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc5_.attackid,_loc5_.attackName);
            _loc4_++;
         }
         if(this._history.length > this.MAX_ITEM_NUM)
         {
            this._history.length = this.MAX_ITEM_NUM;
         }
      }
      
      public function fakeData() : void
      {
         var _loc5_:ArenaNoticeData = null;
         var _loc1_:ByteArray = util.Base64Coder.decodeToByteArray(this.fakeCallBackData);
         _loc1_.uncompress();
         var _loc2_:Array = _loc1_.readObject() as Array;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new ArenaNoticeData();
            _loc5_.praseData(_loc2_[_loc4_].arena_msg);
            this._history.unshift(_loc5_);
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc5_.attackid,_loc5_.attackName);
            _loc4_++;
         }
         if(this._history.length > this.MAX_ITEM_NUM)
         {
            this._history.length = this.MAX_ITEM_NUM;
         }
         if(!this.showing)
         {
            AppFacade.instance.sendNotification(NoticeConst.NOTICE_INFOTIP,NoticeInfoLib.BATTLEAREA);
         }
      }
      
      private function saveToString(param1:Object) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.compress();
         var _loc3_:String = util.Base64Coder.encodeByteArray(_loc2_);
      }
      
      private function handleGetNotice(param1:SocketDataEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:ArenaNoticeData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GET_ARENA_DEFEATEDNOTICE,this.handleGetNotice);
         var _loc2_:Array = param1.data as Array;
         _loc2_.reverse();
         var _loc3_:int = int(_loc2_.length);
         if(_loc3_ > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = new ArenaNoticeData();
               _loc5_.praseData(_loc2_[_loc4_]);
               this._history.unshift(_loc5_);
               UserBaseInfoGroup.instance.addUserBaseInfo(_loc5_.attackid,_loc5_.attackName);
               _loc4_++;
            }
            if(this._history.length > this.MAX_ITEM_NUM)
            {
               this._history.length = this.MAX_ITEM_NUM;
            }
            if(!this.showing)
            {
               AppFacade.instance.sendNotification(NoticeConst.NOTICE_INFOTIP,NoticeInfoLib.BATTLEAREA);
            }
         }
      }
      
      private function handleNotice(param1:SocketDataEvent) : void
      {
         var _loc5_:ArenaNoticeData = null;
         var _loc2_:Array = param1.data as Array;
         _loc2_.reverse();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new ArenaNoticeData();
            _loc5_.praseData(_loc2_[_loc4_].arena_msg);
            this._history.unshift(_loc5_);
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc5_.attackid,_loc5_.attackName);
            _loc4_++;
         }
         if(this._history.length > this.MAX_ITEM_NUM)
         {
            this._history.length = this.MAX_ITEM_NUM;
         }
         if(!this.showing)
         {
            AppFacade.instance.sendNotification(NoticeConst.NOTICE_INFOTIP,NoticeInfoLib.BATTLEAREA);
         }
      }
      
      public function get history() : Vector.<ArenaNoticeData>
      {
         return this._history;
      }
   }
}

