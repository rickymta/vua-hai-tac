package recharge.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SecondRechargeProxy extends Proxy
   {
      
      public static const NAME:String = "recharge.proxy.SecondRechargeProxy";
      
      public function SecondRechargeProxy()
      {
         super(NAME);
      }
      
      public function isPay() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SECREWARD_ISPAY,this.isPayHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SECREWARD_ISPAY,new SocketCallback(NetConst.RE_SECREWARD_ISPAY));
      }
      
      private function isPayHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SECREWARD_ISPAY,this.isPayHandler);
         sendNotification(NoticeConst.SC_IS_SECRECHARGE_PAY,param1.data);
      }
      
      public function receivePayReward() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SECREWARD_GETPAYREWARD,this.getPayRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SECREWARD_GETPAYREWARD,new SocketCallback(NetConst.RE_SECREWARD_GETPAYREWARD));
      }
      
      private function getPayRewardHandler(param1:SocketDataEvent) : void
      {
         var tips:String;
         var itemIdArr:Array;
         var itemNumArr:Array;
         var bagInfo:Object = null;
         var grid:* = undefined;
         var str:String = null;
         var strArr:Array = null;
         var lastArr:Array = null;
         var i:int = 0;
         var t:int = 0;
         var n:int = 0;
         var curNum:int = 0;
         var item:Item = null;
         var nowNum:int = 0;
         var nameStr:String = null;
         var num:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SECREWARD_GETPAYREWARD,this.getPayRewardHandler);
         tips = "";
         itemIdArr = [];
         itemNumArr = [];
         if(e.data.ret == "ok")
         {
            if(MainData.getInstance().bagData.available)
            {
               bagInfo = e.data.grid;
               for(grid in bagInfo)
               {
                  curNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(bagInfo[grid].item_template_id));
                  item = ItemFactory.creatItem(bagInfo[grid]);
                  nowNum = item.item_num - curNum;
                  MainData.getInstance().bagData.setGridItem(grid,item);
               }
               str = XmlManager.secondRechargeXML.children()[0].attribute("reward");
               strArr = str.split(",");
               lastArr = [];
               i = 0;
               while(i < strArr.length)
               {
                  lastArr[i] = strArr[i].split("|");
                  i++;
               }
               t = 0;
               while(t < lastArr.length)
               {
                  itemIdArr[t] = int(lastArr[t][0]);
                  itemNumArr[t] = int(lastArr[t][1]);
                  t++;
               }
               n = 0;
               while(n < itemIdArr.length)
               {
                  nameStr = XmlManager.itemsConf.children().item.(@id == itemIdArr[n]).attribute("name");
                  num = int(itemNumArr[n]);
                  tips += "\n" + nameStr + "*" + num;
                  n++;
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("secondRecharge.2") + tips,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_GET_RECHARGE_AWARD);
         }
         else if(e.data.ret == "over")
         {
            sendNotification(NoticeConst.SC_GET_RECHARGE_AWARD);
         }
      }
   }
}

