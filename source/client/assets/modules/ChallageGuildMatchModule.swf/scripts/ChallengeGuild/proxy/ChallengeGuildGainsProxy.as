package ChallengeGuild.proxy
{
   import flash.utils.ByteArray;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Base64Coder;
   
   public class ChallengeGuildGainsProxy extends Proxy
   {
      
      public static const NAME:String = "ChallengeGuildGainsProxy";
      
      public var guildRecordInfos:Object = {};
      
      public function ChallengeGuildGainsProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getGainsInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDWAR_GETHISTORYFIGHTINFO,this.gainsFinishInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_GETHISTORYFIGHTINFO,new SocketCallback(NetConst.RE_GUILDWAR_GETHISTORYFIGHTINFO));
      }
      
      public function gainsFinishInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDWAR_GETHISTORYFIGHTINFO,this.gainsFinishInfo);
         sendNotification(NoticeConst.SC_CHALLENGEWORSHIPMYGAINS,param1.data);
      }
      
      public function getRecord(param1:String, param2:* = 0) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEGUILD_STRING_RECORD,this.getRecordHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.RE_BATTLEGUILD_STRING_RECORD,[param1,param2]),param1);
      }
      
      private function getRecordHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEGUILD_STRING_RECORD,this.getRecordHandler);
         var _loc2_:Object = this.parseBase64(param1.data.toString());
         var _loc3_:Array = [];
         this.guildRecordInfos[param1.callbackParames[0]] = _loc2_;
         sendNotification(NoticeConst.SC_GET_GUILDSERVICEWAR_GETRECORD,_loc2_);
         _loc2_ = null;
      }
      
      private function parseBase64(param1:String) : Object
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_ = Base64Coder.decodeToByteArray(param1);
         _loc2_.position = 0;
         _loc2_.uncompress();
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public function getRecordByID(param1:int, param2:* = 0) : Object
      {
         if(this.guildRecordInfos[param1])
         {
            return this.guildRecordInfos[param1];
         }
         return null;
      }
   }
}

