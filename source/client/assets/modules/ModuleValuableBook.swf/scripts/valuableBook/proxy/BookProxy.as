package valuableBook.proxy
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
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class BookProxy extends Proxy
   {
      
      public static const NAME:String = "BookProxy";
      
      public function BookProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function get openNodeRewardInfo() : Array
      {
         return data as Array;
      }
      
      public function handlerCommand(param1:String, param2:Object) : void
      {
         var _loc3_:int = int(param2);
         switch(param1)
         {
            case NoticeConst.CS_GET_BOOK_PRIZE_INFO:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_BOOK_PRIZE_INFO,this.onGetPrizeInfo);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BOOK_PRIZE_INFO,new SocketCallback(NetConst.RE_GET_BOOK_PRIZE_INFO));
               break;
            case NoticeConst.CS_GET_BOOK_PRIZE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_BOOK_PRIZE,this.onGetPrize);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BOOK_PRIZE,new SocketCallback(NetConst.RE_GET_BOOK_PRIZE,[_loc3_]),_loc3_);
         }
      }
      
      private function onGetPrizeInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_BOOK_PRIZE_INFO,this.onGetPrizeInfo);
         setData(param1.data);
         sendNotification(NoticeConst.SC_GET_BOOK_PRIZE_INFO);
      }
      
      private function onGetPrize(param1:SocketDataEvent) : void
      {
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         var _loc8_:uint = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_BOOK_PRIZE,this.onGetPrize);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:String = Globalization.getString("Globalization.162");
         var _loc4_:String = "";
         if(param1.data.ret == "ok")
         {
            _loc5_ = param1.data.res;
            if(_loc5_.belly != 0)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(_loc5_.belly);
               _loc3_ += _loc5_.belly + Globalization.getString("copyPrize.4");
            }
            if(_loc5_.experience != 0)
            {
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(_loc5_.experience);
               _loc3_ += _loc5_.experience + Globalization.getString("valueBook.3");
            }
            for(_loc6_ in _loc5_.grid)
            {
               _loc7_ = ItemFactory.creatItem(_loc5_.grid);
               MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
               _loc8_ = uint(ItemQualityInfo.getQualityColor(_loc7_.quality));
               _loc3_ += "[<font color=\'" + MessageReceive.parseColor(_loc8_) + "\'>" + _loc7_.name + "</font>]";
            }
            data.push(_loc2_);
            sendNotification(NoticeConst.SC_GET_BOOK_PRIZE);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

