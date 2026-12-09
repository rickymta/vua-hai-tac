package allBlue.proxy
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class FriendListProxy extends Proxy
   {
      
      public static const NAME:String = "AllBlueFriendListProxy";
      
      private var _friendOrderArr:Array = [];
      
      private var _surWillTimes:int;
      
      private var _surStealTimes:int;
      
      private var _willedTimes:int;
      
      private var _isSubord:Boolean;
      
      private var _subordinateList:Array = [];
      
      public function FriendListProxy(param1:Object = null)
      {
         var _loc3_:OrderData = null;
         super(NAME,param1);
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = new OrderData();
            this._friendOrderArr.push(_loc3_);
            _loc2_++;
         }
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_GET_STEAL_FISH,this.onGetStealFishBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_WILL_FRIEND_FISH,this.onWillFriendFishBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_FRIENDLIST,this.getFriendListBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_FRIEND_FISH,this.getEnterFriendBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_FRIEND_STEAL,this.getStealFriendBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_FRIEND_WILL,this.getWillFriendBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_SUBORDINATE_LIST,this.getSubordinateListBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_GETPORT,this.onGetPortBack);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_GET_STEAL_FISH,this.onGetStealFishBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_WILL_FRIEND_FISH,this.onWillFriendFishBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_FRIENDLIST,this.getFriendListBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_FRIEND_FISH,this.getEnterFriendBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_FRIEND_STEAL,this.getStealFriendBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_FRIEND_WILL,this.getWillFriendBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_SUBORDINATE_LIST,this.getSubordinateListBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PORT_GETPORT,this.onGetPortBack);
      }
      
      private function setFriendOrderData(param1:Array) : void
      {
         var _loc3_:OrderData = null;
         var _loc4_:Object = null;
         var _loc5_:Date = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = this._friendOrderArr[_loc2_];
            _loc4_ = param1[_loc2_];
            _loc3_.fishId = _loc4_.fishid;
            if(_loc4_.qstatus == 0)
            {
               _loc3_.isOpen = false;
            }
            else
            {
               _loc3_.isOpen = true;
               _loc3_.status = _loc4_.fstatus;
               _loc3_.multiple = 1;
               if(_loc4_.hasOwnProperty("times"))
               {
                  _loc3_.multiple = _loc4_.times;
               }
               _loc3_.isSteal = _loc4_.thief == 0 ? false : true;
               _loc3_.isWilled = _loc4_.wisher == 0 ? false : true;
               _loc3_.isProtected = _loc4_.isboot == 0 ? false : true;
               _loc3_.stealTotalTimes = AllBlueManager.instance.getStealTimesOrder();
               _loc3_.surStealedTimes = _loc3_.stealTotalTimes - _loc4_.tfcount;
               if(_loc4_.fstatus == MyFishProxy.ORDER_BREEDING)
               {
                  _loc5_ = TimeManager.setTimezoneOffset(_loc4_.etime * 1000);
                  _loc3_.endTime = _loc5_.time / 1000;
                  _loc6_ = TimeManager.getInstance().getTime() / 1000;
                  _loc3_.cdTime = _loc3_.endTime - _loc6_;
                  _loc3_.wishTotalTimes = AllBlueManager.instance.getWillTimesOrder();
                  _loc7_ = _loc3_.wishTotalTimes - _loc4_.wfcount;
                  _loc3_.surWishedTimes = _loc7_;
               }
            }
            _loc2_++;
         }
      }
      
      public function get surStealTimes() : int
      {
         return this._surStealTimes;
      }
      
      public function get surWillTimes() : int
      {
         return this._surWillTimes;
      }
      
      public function get willedTimes() : int
      {
         return this._willedTimes;
      }
      
      public function get isSubord() : Boolean
      {
         return this._isSubord;
      }
      
      public function get friendOrderData() : Array
      {
         return this._friendOrderArr;
      }
      
      public function get friendOrderFishIds() : Array
      {
         var _loc2_:OrderData = null;
         var _loc3_:Object = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._friendOrderArr)
         {
            _loc3_ = {};
            if(_loc2_.fishId != 0)
            {
               _loc3_.fishId = _loc2_.fishId;
               _loc3_.multiple = _loc2_.multiple;
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public function get totalPage() : int
      {
         return data.pagenum;
      }
      
      public function get friendList() : Array
      {
         var _loc2_:* = undefined;
         var _loc1_:Array = [];
         for(_loc2_ in data.userinfo)
         {
            _loc1_.push(data.userinfo[_loc2_]);
         }
         return _loc1_;
      }
      
      public function get subordinateList() : Array
      {
         return this._subordinateList;
      }
      
      public function handleNotice(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_GET_FRIEND_LIST:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_FRIENDLIST_ALLBLUE,new SocketCallback(NetConst.RE_GET_FRIENDLIST),param2.curPage,param2.num);
               break;
            case NoticeConst.CS_ENTER_FRIEND_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_FRIEND_FISH,new SocketCallback(NetConst.RE_ENTER_FRIEND_FISH,[param2]),param2);
               break;
            case NoticeConst.CS_ENTER_FRIEND_STEAL:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_FRIEND_STEAL,new SocketCallback(NetConst.RE_ENTER_FRIEND_STEAL,[param2.orderId,param2.fId]),param2.fId,param2.orderId);
               break;
            case NoticeConst.CS_ENTER_FRIEND_WILL:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_FRIEND_WILL,new SocketCallback(NetConst.RE_ENTER_FRIEND_WILL,[param2.orderId,param2.fId]),param2.fId,param2.orderId);
               break;
            case NoticeConst.CS_GET_SUBORDINATE_LIST:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SUBORDINATE_LIST,new SocketCallback(NetConst.RE_GET_SUBORDINATE_LIST));
               break;
            case NoticeConst.CS_GIVEUP_VASSAL_ALLBLUE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_VASSAL_RELIEVE,new SocketCallback(NetConst.RE_VASSAL_RELIEVE),int(param2));
               break;
            case NoticeConst.CS_GET_PORT_ALLBLUE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_GETPORT,new SocketCallback(NetConst.RE_PORT_GETPORT));
         }
      }
      
      private function getFriendListBack(param1:SocketDataEvent) : void
      {
         setData(param1.data);
         sendNotification(NoticeConst.SC_GET_FRIENDLIST);
      }
      
      private function getEnterFriendBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.data.ret == "ok")
         {
            this.setFriendOrderData(param1.data.myfrend);
            _loc2_ = param1.data.myself;
            this._willedTimes = _loc2_.wdftimes;
            this._surStealTimes = _loc2_.tftimes;
            this._surWillTimes = _loc2_.wftimes;
            this._isSubord = param1.data.issubord;
            sendNotification(NoticeConst.SC_ENTER_FRIEND_FISH,param1.callbackParames[0]);
         }
      }
      
      private function getStealFriendBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(param1.data.ret == "ok")
         {
            return;
         }
         var _loc4_:Object = param1.data;
         this.setFriendOrderData(_loc4_.queueInfo);
         var _loc5_:Boolean = false;
         sendNotification(NoticeConst.SC_GET_STEAL_FISH,[_loc2_,_loc3_,_loc5_]);
         if(param1.data.ret == "noBag")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.15"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noRipe")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.16"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noTfTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.17"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "qStolen")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.18"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "booting")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.19"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "fNoTfTime")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.11"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.20"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
      
      private function getWillFriendBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(param1.data.ret == "ok")
         {
            return;
         }
         var _loc4_:Object = param1.data;
         this.setFriendOrderData(_loc4_.queueInfo);
         var _loc5_:Boolean = false;
         sendNotification(NoticeConst.SC_ENTER_FRIEND_WILL,[_loc2_,_loc3_,_loc5_]);
         if(param1.data.ret == "nowfTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.21"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "fNoWfTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.22"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noFish")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.23"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "qWished")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.69"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "ripe")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.69"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.24"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
      
      private function onGetStealFishBack(param1:SocketDataEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:OrderData = null;
         var _loc2_:Object = param1.data.res;
         this.setFriendOrderData(_loc2_.queueInfo);
         var _loc3_:int = int(_loc2_.queueId);
         if(param1.data.ret == "ok")
         {
            _loc4_ = true;
            --this._surStealTimes;
            _loc5_ = this._friendOrderArr[_loc3_];
            _loc5_.isSteal = true;
            sendNotification(NoticeConst.SC_GET_STEAL_FISH,[_loc3_,_loc2_.uid,_loc4_,_loc2_]);
            return;
         }
         _loc4_ = false;
         if(param1.data.ret == "noBag")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.15"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noRipe")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.16"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noTfTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.17"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "qStolen")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.18"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "booting")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.19"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.20"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         sendNotification(NoticeConst.SC_GET_STEAL_FISH,[_loc3_,_loc2_.uid,_loc4_]);
      }
      
      private function onWillFriendFishBack(param1:SocketDataEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:OrderData = null;
         var _loc2_:Object = param1.data.res;
         this.setFriendOrderData(_loc2_.queueInfo);
         var _loc3_:int = int(_loc2_.queueId);
         if(param1.data.ret == "ok")
         {
            _loc4_ = true;
            --this._surWillTimes;
            _loc5_ = this._friendOrderArr[_loc3_];
            _loc5_.isWilled = true;
            sendNotification(NoticeConst.SC_ENTER_FRIEND_WILL,[_loc3_,_loc2_.uid,_loc4_]);
            return;
         }
         _loc4_ = false;
         if(param1.data.ret == "nowfTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.21"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "fNoWfTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.22"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noFish")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.23"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "qWished")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.23"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.24"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         sendNotification(NoticeConst.SC_ENTER_FRIEND_WILL,[_loc3_,_loc2_.uid,_loc4_]);
      }
      
      private function getSubordinateListBack(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         this._subordinateList.length = 0;
         if(param1.data != "err")
         {
            for(_loc2_ in param1.data)
            {
               this._subordinateList.push(param1.data[_loc2_]);
            }
         }
         sendNotification(NoticeConst.SC_GET_SUBORDINATE_LIST);
      }
      
      private function onGetPortBack(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.ENTER_SEAPORT,int(param1.data));
      }
   }
}

