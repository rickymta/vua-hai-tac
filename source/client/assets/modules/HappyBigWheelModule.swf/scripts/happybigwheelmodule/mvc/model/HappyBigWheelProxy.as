package happybigwheelmodule.mvc.model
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
   
   public class HappyBigWheelProxy extends Proxy
   {
      
      public static var NAME:String = "HappyBigWheelProxy";
      
      public function HappyBigWheelProxy(param1:String = null, param2:Object = null)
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
            _loc2_.rewardList1 = param1.data.va_rewardlist[1];
            _loc2_.rewardList2 = param1.data.va_rewardlist[2];
            _loc2_.gold_roll_num = param1.data.gold_roll_times;
            _loc2_.gold_refreash_num = param1.data.gold_refreash_times;
            _loc2_.index1 = param1.data.last_prior_rewardid;
            _loc2_.index2 = param1.data.last_minor_rewardid;
            sendNotification(NoticeConst.R_HAPPYBIGWHEELINFO,_loc2_);
         }
      }
      
      public function updateList(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TURNTABLE_REFLESH,this.updateListHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TURNTABLE_REFLESH,new SocketCallback(NetConst.RE_TURNTABLE_REFLESH,[param1]),param1);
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
            sendNotification(NoticeConst.R_HAPPYBIGWHEELREFLESH,_loc2_);
         }
      }
      
      public function roll(param1:int, param2:int = 1, param3:Boolean = true) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TURNTABLE_ROLL,this.rollHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TURNTABLE_ROLL,new SocketCallback(NetConst.RE_TURNTABLE_ROLL,[param1,param2,param3]),param1,param2);
      }
      
      private function rollHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:* = undefined;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TURNTABLE_ROLL,this.updateListHandler);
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
            _loc3_ = [];
            for(_loc4_ in param1.data.rewardList)
            {
               _loc3_.push(_loc4_);
            }
            _loc2_.arr = _loc3_;
            _loc5_ = param1.data.baginfo;
            for(_loc6_ in _loc5_)
            {
               _loc7_ = ItemFactory.creatItem(_loc5_[_loc6_]);
               MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
            }
            sendNotification(NoticeConst.R_HAPPYBIGWHEELROLL,_loc2_);
         }
      }
   }
}

