package treasure.proxy
{
   import game.data.MainData;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.exchange.IntegralExchangeManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class IntegralExchangeProxy extends Proxy
   {
      
      public static const NAME:String = "treasure.proxy.IntegralExchangeProxy";
      
      public function IntegralExchangeProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function exchangeIntegral(param1:Object) : void
      {
         var _loc2_:Array = param1 as Array;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_EXCHANGEITEMWITHSCORE,this.exchangeItemScoreHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_EXCHANGEITEMWITHSCORE,new SocketCallback(NetConst.RE_TREASURE_EXCHANGEITEMWITHSCORE,[_loc2_[0],_loc2_[1],_loc2_[2]]),_loc2_[0],_loc2_[2]);
      }
      
      private function exchangeItemScoreHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:TreasureProxy = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:* = undefined;
         var _loc9_:Item = null;
         var _loc10_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_EXCHANGEITEMWITHSCORE,this.exchangeItemScoreHandler);
         if(param1.data.ret == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasure.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[2]);
            _loc4_ = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
            _loc5_ = IntegralExchangeManager.instance.getCostScoreByTempID(_loc2_,IntegralExchangeManager.TYPE_TREASURE);
            if(_loc5_[0] == IntegralExchangeManager.TYPE_RED)
            {
               _loc4_.myTreasureModel.red_score -= int(_loc5_[1]) * _loc3_;
            }
            else if(_loc5_[0] == IntegralExchangeManager.TYPE_PURPLE)
            {
               _loc4_.myTreasureModel.purple_score -= int(_loc5_[1]) * _loc3_;
            }
            _loc6_ = Globalization.getString("treasure.25");
            _loc7_ = "";
            for(_loc8_ in param1.data.grid)
            {
               _loc9_ = ItemFactory.creatItem(param1.data.grid[_loc8_]);
               _loc10_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc9_.quality));
               if(_loc7_ == "")
               {
                  _loc7_ += "[<font color=\'" + _loc10_ + "\'>" + _loc9_.name + "</font>]";
               }
               MainData.getInstance().bagData.setGridItem(_loc8_,_loc9_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(_loc6_,_loc3_,_loc7_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_TEASURE_EXCHANGEEQUIP,_loc2_);
         }
      }
   }
}

