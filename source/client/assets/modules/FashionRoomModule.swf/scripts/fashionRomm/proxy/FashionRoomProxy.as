package fashionRomm.proxy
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
   
   public class FashionRoomProxy extends Proxy
   {
      
      public static const NAME:String = "FashionRoomProxy";
      
      public function FashionRoomProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function updataFashionRoom() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UPDATA_FASHION_ROOM,this.updataRoomHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UPDATA_FASHION_ROOM,new SocketCallback(NetConst.RE_UPDATA_FASHION_ROOM));
      }
      
      private function updataRoomHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UPDATA_FASHION_ROOM,this.updataRoomHandler);
         if(param1.error == "ok")
         {
            _loc2_ = new Object();
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_UPDATA_FASHION_ROOM,_loc2_);
         }
      }
      
      public function changeShowFashion(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROOM_CHANGEFASHIONSHOW,this.reChangeShowFashion);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROOM_CHANGEFASHIONSHOW,new SocketCallback(NetConst.RE_ROOM_CHANGEFASHIONSHOW,[param1]),param1);
      }
      
      private function reChangeShowFashion(param1:SocketDataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ROOM_CHANGEFASHIONSHOW,this.reChangeShowFashion);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fashionRoomSuc.1"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc3_ = [];
            _loc3_.push(_loc2_);
            MainData.getInstance().userData.imageDress = _loc3_;
            sendNotification(NoticeConst.CHANGE_USER_FASHION_SHOW);
            sendNotification(NoticeConst.SC_CHANGE_SHOWFASHION,{"fId":_loc2_});
         }
      }
      
      public function compositionFashion(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FASHION_COMPOSITION,this.reCompositionFashion);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FASHION_COMPOSITION,new SocketCallback(NetConst.RE_FASHION_COMPOSITION,[param1]),param1);
      }
      
      private function reCompositionFashion(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FASHION_COMPOSITION,this.reCompositionFashion);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - 100;
         if(param1.error == "ok")
         {
            _loc3_ = param1.data.baginfo;
            for(_loc4_ in _loc3_)
            {
               if(_loc3_[_loc4_].item_template_id)
               {
                  _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakKingFight.22"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_FASHION_COMPOSITION,{"fId":_loc2_});
         }
      }
   }
}

