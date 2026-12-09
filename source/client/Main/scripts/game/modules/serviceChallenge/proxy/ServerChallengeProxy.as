package game.modules.serviceChallenge.proxy
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ServerChallengeProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.serviceChallenge.proxy.ServerChallengeProxy";
      
      public function ServerChallengeProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getWorshipPrizeInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_STRIDE_WORSHIP_PERDAY,this.onGetWorshipPrizeInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_STRIDE_WORSHIP_PERDAY,new SocketCallback(NetConst.RE_GET_STRIDE_WORSHIP_PERDAY,[param1]),param1);
      }
      
      private function onGetWorshipPrizeInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_STRIDE_WORSHIP_PERDAY,this.onGetWorshipPrizeInfo);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:Boolean = Boolean(param1.data);
         sendNotification(NoticeConst.SC_GET_STRIDE_WORSHIP_PERDAY,{
            "type":_loc2_,
            "isGet":!_loc3_
         });
      }
      
      public function getWorshipPerday(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_STRIDE_WORSHIP_PERDAY,this.onGetPrizePerDay);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_STRIDE_WORSHIP_PERDAY,new SocketCallback(NetConst.RE_STRIDE_WORSHIP_PERDAY,[param1]),param1);
      }
      
      private function onGetPrizePerDay(param1:SocketDataEvent) : void
      {
         var type:int;
         var bagInfo:Object = null;
         var key:* = undefined;
         var xml:XML = null;
         var itemBag:game.items.framework.items.Item = null;
         var lv:int = 0;
         var prizeStr:String = null;
         var str:String = null;
         var itemArr:Array = null;
         var itemInfo:String = null;
         var itemInfoArr:Array = null;
         var itemTemp:IBasicInterface = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_STRIDE_WORSHIP_PERDAY,this.onGetPrizePerDay);
         type = int(event.callbackParames[0]);
         if(event.data != "err")
         {
            bagInfo = event.data;
            for(key in bagInfo)
            {
               itemBag = ItemFactory.creatItem(bagInfo[key]);
               MainData.getInstance().bagData.setGridItem(key,itemBag);
            }
            xml = XmlManager.getXml("dayWorship").children().(@type == type)[0];
            if(xml)
            {
               lv = MainData.getInstance().groupData.roleModle.level;
               prizeStr = "";
               if(int(xml.@belly) > 0)
               {
                  prizeStr += StringUtil.substitute(Globalization.getString("sail.37"),int(xml.@belly) * lv) + "\n";
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(xml.@belly) * lv;
               }
               if(int(xml.@experience) > 0)
               {
                  prizeStr += StringUtil.substitute(Globalization.getString("sign.6"),int(xml.@experience) * lv) + "\n";
                  MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(xml.@experience) * lv;
               }
               if(int(xml.@gold) > 0)
               {
                  prizeStr += StringUtil.substitute(Globalization.getString("sign.7"),int(xml.@gold)) + "\n";
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(xml.@gold);
               }
               if(int(xml.@prestige) > 0)
               {
                  prizeStr += StringUtil.substitute(Globalization.getString("sign.11"),int(xml.@prestige)) + "\n";
                  MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(xml.@prestige);
               }
               if(int(xml.@excusion) > 0)
               {
                  prizeStr += StringUtil.substitute(Globalization.getString("sign.8"),int(xml.@excusion)) + "\n";
                  MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(xml.@excusion);
               }
               if(String(xml.@item) != "")
               {
                  itemArr = String(xml.@item).split(",");
                  for each(itemInfo in itemArr)
                  {
                     itemInfoArr = itemInfo.split("|");
                     itemTemp = ItemManager.getInstance().getItemTemplate(itemInfoArr[0]);
                     prizeStr += StringUtil.substitute("{0} * {1}",itemTemp.name,itemInfoArr[1]) + "\n";
                  }
               }
               str = StringUtil.substitute(Globalization.getString("ServiceChallenge.90"),prizeStr);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":str,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            sendNotification(NoticeConst.SC_STRIDE_WORSHIP_PERDAY,{
               "type":type,
               "isGet":true
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

