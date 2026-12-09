package mvc.proxys
{
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.resources.ResourceManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class HolidayProxy extends Proxy
   {
      
      public static const NAME:String = "HolidayProxys";
      
      public function HolidayProxy()
      {
         super(NAME);
      }
      
      public function info() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HOLIDAY_INFO,this.infoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HOLIDAY_INFO,new SocketCallback(NetConst.CS_HOLIDAY_INFO));
      }
      
      private function infoResult(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_HOLIDAY_INFO,param1.data);
      }
      
      public function flopCards(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HILIDAY_FLOPCARDS,this.flopCardsResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HILIDAY_FLOPCARDS,new SocketCallback(NetConst.CS_HILIDAY_FLOPCARDS),param1);
      }
      
      private function flopCardsResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Vector.<GridItem> = null;
         var _loc3_:Object = null;
         var _loc4_:Item = null;
         var _loc5_:* = undefined;
         this.info();
         if(param1.data.ret == "ok")
         {
            this.sendNotification(NoticeConst.SC_HOLIDAY_FLOPCARDS,param1.data);
            if(MainData.getInstance().bagData.available)
            {
               for(_loc5_ in param1.data.bag)
               {
                  _loc2_ = new Vector.<GridItem>();
                  _loc3_ = param1.data.bag[_loc5_];
                  _loc4_ = ItemFactory.creatItem(_loc3_);
                  _loc2_.push(new GridItem(int(_loc5_),_loc4_));
                  if(Boolean(_loc2_.length) && Boolean(MainData.getInstance().bagData.available))
                  {
                     MainData.getInstance().bagData.setGridItems(_loc2_);
                  }
               }
            }
         }
         else if(param1.data.ret == "noTimes")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","Holiday.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "noFestival")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","Holiday.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

