package game.modules.friend.proxys
{
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.resources.ResourceManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class FriendProxy extends Proxy
   {
      
      public static const NAME:String = "FriendProxy";
      
      public function FriendProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_FRIENDNOTIFY,this.friendNotify);
      }
      
      public function addFriend(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ADD_FRIEND,this.addFriendResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ADD_FRIEND,new SocketCallback(NetConst.CS_ADD_FRIEND),param1);
      }
      
      private function addFriendResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("add friends error!");
         }
         if(param1.data.err == "exceed_max")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.chaoguoshangxian});
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.addFriendOK});
         if(MainData.getInstance().friendData.available)
         {
            this.friendListUpdate(param1.data,MainData.getInstance().friendData.blackList,false);
            this.friendListUpdate(param1.data,MainData.getInstance().friendData.friendList,true);
         }
      }
      
      public function deleteFriend(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_FRIENDLIST,this.deleteFriendListResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_FRIENDLIST,new SocketCallback(NetConst.CS_DELETE_FRIENDLIST,[param1]),param1);
      }
      
      private function deleteFriendListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("delete friends error!");
         }
         if(MainData.getInstance().friendData.available)
         {
            this.friendListUpdate({"fuid":param1.callbackParames[0]},MainData.getInstance().friendData.blackList,false);
            this.friendListUpdate({"fuid":param1.callbackParames[0]},MainData.getInstance().friendData.friendList,false);
         }
      }
      
      public function addBlack(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ADDBLACK,this.addBlackResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ADDBLACK,new SocketCallback(NetConst.CS_ADDBLACK),param1);
      }
      
      private function addBlackResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("add black friend error!");
         }
         if(param1.data.err == "exceed_max")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.heimingdanshangxian});
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.addBlackOK});
         if(MainData.getInstance().friendData.available)
         {
            this.friendListUpdate(param1.data,MainData.getInstance().friendData.friendList,false);
            this.friendListUpdate(param1.data,MainData.getInstance().friendData.blackList,true);
         }
      }
      
      public function getorderByID(param1:int, param2:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_KITCHEN_GETUSERORDERINFO,this.getorderByIDResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KITCHEN_GETUSERORDERINFO,new SocketCallback(NetConst.CS_KITCHEN_GETUSERORDERINFO,[param1,param2]),param1);
      }
      
      private function getorderByIDResult(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:ModuleParams = null;
         if(param1.error != "ok")
         {
            throw new Error("get order ByID Result error!");
         }
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","friend.21"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         _loc2_ = param1.callbackParames[1];
         _loc3_ = int(param1.callbackParames[0]);
         _loc4_ = new ModuleParams(ModuleName.module_OrderWindow,ModuleParams.act_Open);
         _loc4_.isCenter = true;
         _loc4_.isModel = false;
         _loc4_.data = {
            "name":_loc2_,
            "uid":_loc3_
         };
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
      }
      
      private function friendNotify(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         for each(_loc2_ in MainData.getInstance().friendData.friendList)
         {
            if(_loc2_.fuid == param1.data[0])
            {
               _loc2_.status = param1.data[1];
            }
         }
         for each(_loc3_ in MainData.getInstance().friendData.blackList)
         {
            if(_loc3_.fuid == param1.data[0])
            {
               _loc3_.status = param1.data[1];
            }
         }
         this.sendNotification(NoticeConst.FRIENDNOTIFY,param1.data);
      }
      
      private function friendListUpdate(param1:Object, param2:Array, param3:Boolean) : void
      {
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         if(param3)
         {
            _loc4_ = {};
            _loc4_.friend_type = param1.friend_type;
            _loc4_.fuid = param1.fuid;
            _loc4_.funame = param1.funame;
            _loc4_.level = param1.level;
            _loc4_.status = param1.status;
            _loc4_.utid = param1.utid;
            _loc4_.group = param1.group;
            param2.push(_loc4_);
         }
         else
         {
            for(_loc5_ in param2)
            {
               if(param2[_loc5_].fuid == param1.fuid)
               {
                  param2 = param2.splice(_loc5_,1);
                  break;
               }
            }
         }
         sendNotification(NoticeConst.SET_MAILFRIEND,MainData.getInstance().friendData.friendList);
         sendNotification(NoticeConst.SET_FRIENDLIST,[MainData.getInstance().friendData.friendList,MainData.getInstance().friendData.blackList]);
      }
      
      public function getRecommend(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_FRIENDRECOMMEND,this.getRecommendResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.SC_FRIENDRECOMMEND,new SocketCallback(NetConst.SC_FRIENDRECOMMEND),param1,param2);
      }
      
      private function getRecommendResult(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.FRIEND_SET_RECOMMEND,[param1.data.userinfo,param1.data.count]);
      }
      
      public function addfriendbyrecommend(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ADDFRIENDRECOMMEND,this.addfriendbyrecommendResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.SC_ADDFRIENDRECOMMEND,new SocketCallback(NetConst.SC_ADDFRIENDRECOMMEND),param1);
      }
      
      private function addfriendbyrecommendResult(param1:SocketDataEvent) : void
      {
         if(param1.data.err == "exceed_max")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.chaoguoshangxian});
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.addFriendOK});
         var _loc2_:Array = param1.data as Array;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this.friendListUpdate(_loc2_[_loc4_],MainData.getInstance().friendData.friendList,true);
            this.friendListUpdate(_loc2_[_loc4_],MainData.getInstance().friendData.blackList,false);
            _loc4_++;
         }
         sendNotification(NoticeConst.SC_ADD_FRIENDBYRECOMMEND);
      }
      
      public function getFriendInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_FRIENDLIST,this.getFriendInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_FRIENDLIST,new SocketCallback(NetConst.CS_GET_FRIENDLIST));
      }
      
      private function getFriendInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GET_FRIENDLIST,this.getFriendInfoHandler);
         if(param1.error == "ok")
         {
            _loc2_ = [];
            _loc3_ = [];
            MainData.getInstance().friendData.friendList = _loc2_;
            MainData.getInstance().friendData.blackList = _loc3_;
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
            sendNotification(NoticeConst.SC_GETFRIENDINFO);
         }
      }
   }
}

