package newHappybigwheelmodule.mvc.model
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class NewHappyBigWheelProxy extends Proxy
   {
      
      public static var NAME:String = "Newhappybigwheelmodule.mvc.view.NewHappyBigWheelProxy";
      
      public function NewHappyBigWheelProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TURNTABLE_GETINFO,this.getInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TURNTABLE_GETINFO,new SocketCallback(NetConst.RE_TURNTABLE_GETINFO));
      }
      
      private function getInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TURNTABLE_GETINFO,this.getInfoHandler);
         if(param1.data)
         {
            _loc2_ = {};
            _loc2_.free_refreash_times = param1.data.free_refreash_times;
            _loc2_.free_roll_times = param1.data.free_roll_times;
            _loc2_.rewardList1 = param1.data.va_rewardlist[3];
            _loc2_.rewardList2 = param1.data.va_rewardlist[4];
            _loc2_.gold_roll_num = param1.data.gold_roll_times;
            _loc2_.gold_refreash_num = param1.data.gold_refreash_times;
            _loc2_.index1 = param1.data.last_prior_rewardid;
            _loc2_.index2 = param1.data.last_minor_rewardid;
            _loc2_.high_roll_times = param1.data.high_roll_times;
            _loc2_.low_roll_times = param1.data.low_roll_times;
            _loc2_.spirit_opened = param1.data.spirit_opened;
            sendNotification(NoticeConst.R_HAPPYBIGWHEELINFO + "new",_loc2_);
         }
      }
      
      public function updateList(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TURNTABLE_REFLESH,this.updateListHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TURNTABLE_REFLESH,new SocketCallback(NetConst.RE_TURNTABLE_REFLESH,[param1]),param1 + 2);
      }
      
      private function updateListHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TURNTABLE_REFLESH,this.updateListHandler);
         if(param1.data)
         {
            if(param1.data.gold != undefined)
            {
               MainData.getInstance().userData.gold_num = param1.data.gold;
            }
            _loc2_ = {};
            _loc2_.type = param1.callbackParames[0];
            _loc2_.rewardList = param1.data.rewardList;
            sendNotification(NoticeConst.R_HAPPYBIGWHEELREFLESH + "new",_loc2_);
         }
      }
      
      public function refreshGold() : void
      {
      }
      
      private function onRefreshCallback(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_NEWHAPPYWHEEL_REFRESHGOLD + "new");
      }
      
      public function getAwardList() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HAPPYWHEEL_GETBELLYPOND,this.onAwardListCallback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HAPPYWHEEL_GETBELLYPOND,new SocketCallback(NetConst.RE_HAPPYWHEEL_GETBELLYPOND));
      }
      
      private function onAwardListCallback(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HAPPYWHEEL_GETBELLYPOND,this.onAwardListCallback);
         if(param1.data)
         {
            _loc2_ = new Object();
            _loc2_.belly = param1.data.value_1;
            _loc2_.rewardList = param1.data.va_rewardList;
            sendNotification(NoticeConst.SC_NEWHAPPYWHEEL_GETAWARDLIST + "new",_loc2_);
         }
      }
      
      public function roll(param1:int, param2:int = 1, param3:Boolean = true) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TURNTABLE_ROLL,this.rollHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TURNTABLE_ROLL,new SocketCallback(NetConst.RE_TURNTABLE_ROLL,[param1,param2,param3]),param1 + 2,param2);
      }
      
      private function rollHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:* = undefined;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TURNTABLE_ROLL,this.rollHandler);
         if(param1.data)
         {
            if(param1.data.gold != undefined)
            {
               MainData.getInstance().userData.gold_num = param1.data.gold;
            }
            _loc2_ = {};
            _loc2_.itemList = param1.data.item;
            _loc2_.num = param1.callbackParames[1];
            _loc2_.isOne = param1.callbackParames[2];
            _loc2_.belly = -1;
            _loc3_ = [];
            for(_loc4_ in param1.data.rewardList)
            {
               _loc3_.push(_loc4_);
               if(_loc4_ == 1)
               {
                  _loc2_.itemList.unshift({
                     "item_template_id":1,
                     "item_num":param1.data.rewardList[_loc4_]
                  });
               }
            }
            _loc2_.arr = _loc3_;
            _loc5_ = param1.data.baginfo;
            for(_loc6_ in _loc5_)
            {
               _loc7_ = ItemFactory.creatItem(_loc5_[_loc6_]);
               MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
            }
            _loc2_.info = param1.data.info;
            sendNotification(NoticeConst.R_HAPPYBIGWHEELROLL + "new",_loc2_);
         }
      }
   }
}

