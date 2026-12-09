package underGround.proxy
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import underGround.view.ui.StartPriceEnterWin;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class UndergroundAuctionProxy extends Proxy
   {
      
      public static const NAME:String = "UndergroundAuctionProxy";
      
      private var dayStartTime:String;
      
      private var dayEndTime:String;
      
      public function UndergroundAuctionProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getUnderGroundInfo(param1:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNDERGROUND_GETINFO,this.getUnderGroundInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNDERGROUND_GETINFO,new SocketCallback(NetConst.RE_UNDERGROUND_GETINFO,[param1]));
      }
      
      private function getUnderGroundInfoBack(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNDERGROUND_GETINFO,this.getUnderGroundInfoBack);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_UNDER_GROUND_AUCTION_GETINFO,param1.data);
            if(_loc2_)
            {
               _loc3_ = Globalization.getString("underGroundShop.36");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc3_,
                  "textFormat":TextFormatLib.format_0x00FF00_12px,
                  "offsetX":100,
                  "offsetY":-90
               });
            }
         }
      }
      
      public function underGroudnAddPrice(param1:int, param2:int, param3:int) : void
      {
         if(this.canPriceB())
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNDERGROUND_ADDPRICE,this.reUnderGroudnAddPrice);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNDERGROUND_ADDPRICE,new SocketCallback(NetConst.RE_UNDERGROUND_ADDPRICE,[param3]),param1,param2,param3);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("underGroundShop.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "offsetX":100,
               "offsetY":-90
            });
         }
      }
      
      private function reUnderGroudnAddPrice(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNDERGROUND_ADDPRICE,this.reUnderGroudnAddPrice);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_UNDER_GROUND_ADD_PRICE,param1.data);
            _loc3_ = Globalization.getString("underGroundShop.35");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_12px,
               "offsetX":100,
               "offsetY":-90
            });
            this.getUnderGroundInfo();
         }
      }
      
      public function getUnderGroundHistoryInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNDERGROUND_HISTORYBID,this.reUnderGroundHistoryInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNDERGROUND_HISTORYBID,new SocketCallback(NetConst.RE_UNDERGROUND_HISTORYBID));
      }
      
      private function reUnderGroundHistoryInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:String = null;
         var _loc4_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNDERGROUND_HISTORYBID,this.reUnderGroundHistoryInfo);
         if(param1.error == "ok")
         {
            _loc2_ = false;
            if(param1.data.length > 0)
            {
               for(_loc3_ in param1.data)
               {
                  var _loc7_:int = 0;
                  var _loc8_:* = param1.data[_loc3_];
                  for(_loc4_ in _loc8_)
                  {
                     _loc2_ = true;
                  }
               }
            }
            sendNotification(NoticeConst.SC_UNDER_GROUND_HISTORY_BID,{
               "dobj":param1.data,
               "his":_loc2_
            });
         }
      }
      
      public function startSendPrice(param1:int, param2:int, param3:int) : void
      {
         if(this.canPriceB())
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNDERGROUND_AUCTION,this.reStartPrice);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNDERGROUND_AUCTION,new SocketCallback(NetConst.RE_UNDERGROUND_AUCTION,[param3]),param1,param2,param3);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("underGroundShop.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "offsetX":100,
               "offsetY":-90
            });
         }
      }
      
      private function reStartPrice(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNDERGROUND_AUCTION,this.reStartPrice);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_UNDERGROUND_FIRSTPRICE,param1.data);
            _loc3_ = Globalization.getString("underGroundShop.34");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_12px,
               "offsetX":100,
               "offsetY":-90
            });
            this.getUnderGroundInfo();
         }
         if(PopUpCenter.containsWin(StartPriceEnterWin.NAME))
         {
            PopUpCenter.removePopUp(StartPriceEnterWin.NAME);
         }
      }
      
      private function canPriceB() : Boolean
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         if(this.dayStartTime == null)
         {
            _loc5_ = UnderGroundBidXmlManager.instance.getXmlNameStr(UnderGroundBidXmlManager.instance.curIdIndex.toString(),"opentime");
            _loc6_ = _loc5_.split("|");
            this.dayStartTime = _loc6_[0];
            this.dayEndTime = _loc6_[1];
         }
         var _loc1_:Number = Number(StringToDate.praseTimeStrToNum(this.dayStartTime));
         var _loc2_:Number = Number(StringToDate.praseTimeStrToNum(this.dayEndTime));
         var _loc3_:Boolean = false;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ < _loc4_ && _loc4_ < _loc2_)
         {
            _loc3_ = true;
         }
         return _loc3_;
      }
   }
}

