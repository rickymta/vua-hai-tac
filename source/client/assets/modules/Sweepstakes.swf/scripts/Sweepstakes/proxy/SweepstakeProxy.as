package Sweepstakes.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SweepstakeProxy extends Proxy
   {
      
      public static const NAME:String = "SweepstakeProxy";
      
      public function SweepstakeProxy(param1:String = null)
      {
         super(NAME);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LOTTERY_GETINFO,this.sweepGetInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LOTTERY_GETINFO,new SocketCallback(NetConst.RE_LOTTERY_GETINFO));
      }
      
      public function sweepGetInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LOTTERY_GETINFO,this.sweepGetInfo);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_SWEEPSTAKESGETINFO,param1.data);
         }
      }
      
      public function sweepWorp(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LOTTERY_DOLOTTERYONCE,this.sweepWorpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LOTTERY_DOLOTTERYONCE,new SocketCallback(NetConst.RE_LOTTERY_DOLOTTERYONCE),param1[0],param1[1]);
      }
      
      public function sweepWorpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LOTTERY_DOLOTTERYONCE,this.sweepWorpHandler);
         if(param1.error == "ok")
         {
            _loc2_ = false;
            if(Boolean(param1.data.hasOwnProperty("bagInfo")) && param1.data.bagInfo.length != 0)
            {
               _loc3_ = param1.data.bagInfo;
               _loc4_ = Globalization.getString("sweepStakes.18");
               for(_loc5_ in _loc3_)
               {
                  _loc6_ = int(MainData.getInstance().bagData.userBag.numItem(param1.data.bagInfo[_loc5_].item_id));
                  _loc7_ = ItemFactory.creatItem(_loc3_[_loc5_]);
                  MainData.getInstance().bagData.setGridItem(_loc5_,_loc7_);
                  _loc4_ += _loc7_.name + "*" + (_loc7_.item_num - _loc6_) + "\n";
               }
               _loc2_ = true;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc4_,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            sendNotification(NoticeConst.SC_WRAP_SWEEPSTAKE,{
               "cur":param1.data,
               "pMc":_loc2_
            });
         }
      }
      
      public function allSweep() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LOTTERY_DOLOTTERYALL,this.sweepAllWorpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LOTTERY_DOLOTTERYALL,new SocketCallback(NetConst.RE_LOTTERY_DOLOTTERYALL));
      }
      
      public function sweepAllWorpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LOTTERY_DOLOTTERYALL,this.sweepAllWorpHandler);
         if(param1.error == "ok")
         {
            if(Boolean(param1.data.hasOwnProperty("bagInfo")) && param1.data.bagInfo.length != 0)
            {
               _loc2_ = param1.data.bagInfo;
               _loc3_ = Globalization.getString("sweepStakes.18");
               for(_loc4_ in _loc2_)
               {
                  _loc5_ = int(MainData.getInstance().bagData.userBag.numItem(param1.data.bagInfo[_loc4_].item_id));
                  _loc6_ = ItemFactory.creatItem(_loc2_[_loc4_]);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc6_);
                  _loc3_ += _loc6_.name + "*" + (_loc6_.item_num - _loc5_) + "\n";
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc3_,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            sendNotification(NoticeConst.SC_WRAP_SWEEPSTAKE,param1.data);
         }
      }
      
      public function antherSweep(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LOTTERY_RESET,this.sweepAnthorWorpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LOTTERY_RESET,new SocketCallback(NetConst.RE_LOTTERY_RESET,[param1]));
      }
      
      public function sweepAnthorWorpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LOTTERY_RESET,this.sweepAnthorWorpHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_SWEEPSTAKESGETINFO,param1.data);
         }
      }
      
      public function benchSweep(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LOTTERY_DOLOTTERYTIMES,this.sweepBenchWorpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LOTTERY_DOLOTTERYTIMES,new SocketCallback(NetConst.RE_LOTTERY_DOLOTTERYTIMES,[param1[1]]),param1[0].num);
      }
      
      public function sweepBenchWorpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LOTTERY_DOLOTTERYTIMES,this.sweepBenchWorpHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            if(param1.data.hasOwnProperty("bagInfo"))
            {
               _loc3_ = param1.data.bagInfo;
               for(_loc4_ in _loc3_)
               {
                  _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
               }
            }
            sendNotification(NoticeConst.SC_WRAP_SWEEPSTAKEBENCH,param1.data);
         }
      }
   }
}

