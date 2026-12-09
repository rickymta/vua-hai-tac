package halloffame.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class HallOfFameProxy extends Proxy
   {
      
      public static const NAME:String = "HallOfFameProxy";
      
      public function HallOfFameProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getHallOfFameInfo(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_HALLOFFAMEINFO,this.reHallOfFameInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_HALLOFFAMEINFO,new SocketCallback(NetConst.RE_GET_HALLOFFAMEINFO,[param1,param2]),param1,param2);
      }
      
      private function reHallOfFameInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_HALLOFFAMEINFO,this.reHallOfFameInfo);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_TOGET_HALLOFFAMEINFO,{
               "data":param1.data,
               "typeId":_loc2_,
               "pageNum":_loc3_
            });
         }
      }
      
      public function getHallOfFameDetailInfo(param1:int, param2:int, param3:String, param4:int, param5:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETDHALLOFFAME_ETAIL,this.reHallOfFameDetailInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETDHALLOFFAME_ETAIL,new SocketCallback(NetConst.RE_GETDHALLOFFAME_ETAIL,[param3,param4,param5]),param1,param2);
      }
      
      private function reHallOfFameDetailInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:String = (param1.callbackParames as Array)[0];
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETDHALLOFFAME_ETAIL,this.reHallOfFameDetailInfo);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_HALLOFFAME_DETAILINFO,{
               "data":param1.data,
               "curHtid":_loc3_,
               "curName":_loc2_,
               "curDressId":_loc4_
            });
         }
      }
   }
}

