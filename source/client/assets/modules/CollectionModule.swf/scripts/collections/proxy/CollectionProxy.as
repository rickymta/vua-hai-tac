package collections.proxy
{
   import game.data.MainData;
   import game.data.collections.CollectionModel;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CollectionProxy extends Proxy
   {
      
      public static const NAME:String = "CollectionProxy";
      
      public static var collectionModel:CollectionModel = MainData.getInstance().collectionsData.collectionModel;
      
      public function CollectionProxy(data:Object = null)
      {
         super(NAME,data);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PIRATE_COLLECTION_GET_INFO,this.onGetInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PIRATE_COLLECTION_UPGRADE,this.onUpgrade);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PIRATE_COLLECTION_ACTIVATE,this.onActivate);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PIRATE_COLLECTION_GET_INFO,this.onGetInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PIRATE_COLLECTION_UPGRADE,this.onUpgrade);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PIRATE_COLLECTION_ACTIVATE,this.onActivate);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PIRATE_COLLECTION_GET_INFO,new SocketCallback(NetConst.RE_PIRATE_COLLECTION_GET_INFO));
      }
      
      private function onGetInfo(event:SocketDataEvent) : void
      {
         collectionModel.parse(event.data);
         sendNotification(NoticeConst.SC_GET_PIRATE_COLLECTION_INFO,collectionModel);
      }
      
      public function upgrade(collectionId:int, type:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PIRATE_COLLECTION_UPGRADE,new SocketCallback(NetConst.RE_PIRATE_COLLECTION_UPGRADE,[collectionModel.currentType,collectionId]),collectionModel.currentType,collectionId,type);
      }
      
      private function onUpgrade(event:SocketDataEvent) : void
      {
         var type:* = undefined;
         var collectionId:* = undefined;
         var collectionData:Object = null;
         var _loc5_:* = undefined;
         if(event.data.err == "ok")
         {
            type = event.callbackParames[0];
            collectionId = event.callbackParames[1];
            collectionData = collectionModel.upgrade(type,collectionId,event.data);
            if(Boolean(event.data.bag_update))
            {
               for(_loc5_ in event.data.bag_update)
               {
                  MainData.getInstance().bagData.setGridItem(int(_loc5_),ItemFactory.creatItem(event.data.bag_update[_loc5_]));
               }
            }
            sendNotification(NoticeConst.SC_GET_PIRATE_REFRESH_UPGRADE_INFO,collectionData);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("collections.23"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            if(Boolean(collectionData.upgradedToNextLevel))
            {
               sendNotification(NoticeConst.CS_FRESH__PROPERTY);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("collections.24"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function activate(collectionId:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PIRATE_COLLECTION_ACTIVATE,new SocketCallback(NetConst.RE_PIRATE_COLLECTION_ACTIVATE,[collectionModel.currentType,collectionId]),collectionModel.currentType,collectionId);
      }
      
      private function onActivate(event:SocketDataEvent) : void
      {
         var type:int = 0;
         var collectionId:int = 0;
         if(event.data.err == "ok")
         {
            type = int(event.callbackParames[0]);
            collectionId = int(event.callbackParames[1]);
            collectionModel.activate(type,collectionId);
            sendNotification(NoticeConst.SC_ACTIVATE_PIRATE_COLLECTION,collectionId);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("collections.21"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.CS_FRESH__PROPERTY);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("collections.22"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

