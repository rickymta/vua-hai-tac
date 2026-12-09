package redpaper.proxy
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PaperFriendProxy extends Proxy
   {
      
      public static const NAME:String = "PaperFriendProxy";
      
      public function PaperFriendProxy()
      {
         super(NAME);
      }
      
      public function getPaperFriendInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_FRIENDLIST,this.getPaperFriendInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_FRIENDLIST,new SocketCallback(NetConst.CS_GET_FRIENDLIST));
      }
      
      private function getPaperFriendInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GET_FRIENDLIST,this.getPaperFriendInfoHandler);
         if(param1.error == "ok")
         {
            _loc2_ = [];
            _loc3_ = [];
            MainData.getInstance().friendData.friendList = _loc2_;
            _loc4_ = int(param1.data.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               if(param1.data[_loc5_].friend_type == 1)
               {
                  _loc2_[_loc2_.length] = param1.data[_loc5_];
               }
               else
               {
                  _loc3_[_loc3_.length] = param1.data[_loc5_];
               }
               _loc5_ += 1;
            }
            sendNotification(NoticeConst.SC_REDPAPER_FRIENDS_INFO);
         }
      }
   }
}

