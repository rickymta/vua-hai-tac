package modules.activeStatistics.proxy
{
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ActiveStatisticsProxy extends Proxy
   {
      
      public static var lastPrizeID:int;
      
      public static var lastPrizePos:int;
      
      public static var NAME:String = "ActiveStatisticsProxy__";
      
      public function ActiveStatisticsProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACTIVE_GETACTIVEINFO,this.returnGetActiveInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACTIVE_FETCHPRIZE,this.returnActiveFetchPrize);
      }
      
      public function returnActiveFetchPrize(param1:SocketDataEvent) : void
      {
         var PrizeID:int;
         var xml:XML = null;
         var level:int = 0;
         var msg:String = null;
         var items:Object = null;
         var itemsXml:Array = null;
         var gridItems:Vector.<GridItem> = null;
         var key:Object = null;
         var item:Object = null;
         var tmp:Item = null;
         var itemXml:String = null;
         var itemXmlData:Array = null;
         var item_num:int = 0;
         var t:TextFormat = null;
         var event:SocketDataEvent = param1;
         if(event.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.185")});
            return;
         }
         PrizeID = int(event.callbackParames[0]);
         xml = XmlManager.activePrize.elements().(@ID == PrizeID)[0];
         level = int(MainData.getInstance().groupData.roleModle.level);
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + level * int(xml.@belly);
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + level * int(xml.@exp);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(xml.@gold);
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(xml.@prestige);
         if(level * int(xml.@belly))
         {
            msg = StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font>{0}" + Globalization.getString("Gl.44") + "</font>",level * int(xml.@belly));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
         }
         if(level * int(xml.@exp))
         {
            msg = StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font>{0}" + Globalization.getString("Gl.49") + "</font>",level * int(xml.@exp));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
         }
         if(int(xml.@gold))
         {
            msg = StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font color=\'#fffd44\'>{0}" + Globalization.getString("Gl.43") + "</font>",int(xml.@gold));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
         }
         if(int(xml.@prestige))
         {
            msg = StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font>{0}" + Globalization.getString("Globalization.14") + "</font>",int(xml.@prestige));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
         }
         items = event.data;
         itemsXml = String(xml.@itemid).split(",");
         gridItems = new Vector.<GridItem>();
         for(key in items)
         {
            item = items[key];
            tmp = ItemFactory.creatItem(item);
            itemXml = this.findXmlItem(itemsXml,tmp.itemTemplateID);
            itemXmlData = itemXml.split("|");
            item_num = itemXmlData.length > 1 ? int(itemXmlData[1]) : 1;
            gridItems.push(new GridItem(int(key),tmp));
            t = new TextFormat("Verdana",12,ItemQualityInfo.getQualityColor(tmp.quality));
            msg = StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font color=\'#" + ItemQualityInfo.getQualityColor(tmp.quality).toString(16) + "\'>{0}</font><font> * {1}</font>",tmp.name,item_num);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
         }
         if(Boolean(gridItems.length) && Boolean(MainData.getInstance().bagData.available))
         {
            MainData.getInstance().bagData.setGridItems(gridItems);
         }
         sendNotification(NoticeConst.SC_ACTIVE_FETCHPRIZE,lastPrizePos);
      }
      
      private function findXmlItem(param1:Array, param2:int) : String
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1[_loc3_];
            if(-1 != _loc4_.indexOf(param2.toString()))
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return "";
      }
      
      public function returnGetActiveInfo(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_ACTIVE_GETACTIVEINFO,param1.data);
      }
      
      public function getActiveInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACTIVE_GETACTIVEINFO,new SocketCallback(NetConst.RE_ACTIVE_GETACTIVEINFO));
      }
      
      public function fetchPrize() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACTIVE_FETCHPRIZE,new SocketCallback(NetConst.RE_ACTIVE_FETCHPRIZE,[lastPrizeID,lastPrizePos]),lastPrizePos);
      }
   }
}

