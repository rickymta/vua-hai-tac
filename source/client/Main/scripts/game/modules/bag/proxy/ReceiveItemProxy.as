package game.modules.bag.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.slot.SlotItem;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ReceiveItemProxy extends Proxy
   {
      
      public static const NAME:String = "ReceiveItemProxy";
      
      public function ReceiveItemProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function receiveItem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_RECEIVEITEM,this.receiveItemHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_RECEIVEITEM,new SocketCallback(NetConst.RE_BAG_RECEIVEITEM,[param1]),param1.gid,param1.itemID);
      }
      
      private function receiveItemHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:game.items.framework.items.Item = null;
         var _loc4_:BagData = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Dictionary = null;
         var _loc8_:Dictionary = null;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:Vector.<game.items.framework.items.Item> = null;
         var _loc12_:IBasicInterface = null;
         var _loc13_:SlotItem = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_RECEIVEITEM,this.receiveItemHandler);
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            if(param1.data.receive_success)
            {
               _loc6_ = param1.data.bag_modify;
               _loc7_ = new Dictionary();
               _loc8_ = new Dictionary();
               for(_loc9_ in _loc6_)
               {
                  if(_loc6_[_loc9_] is Array && _loc6_[_loc9_].length == 0)
                  {
                     _loc3_ = null;
                     _loc7_[_loc9_] = _loc3_;
                  }
                  else
                  {
                     _loc8_[_loc9_] = _loc6_[_loc9_];
                  }
               }
               for(_loc10_ in _loc7_)
               {
                  MainData.getInstance().bagData.setGridItem(int(_loc10_),_loc7_[_loc10_]);
               }
               for(_loc10_ in _loc8_)
               {
                  _loc3_ = ItemFactory.creatItem(_loc8_[_loc10_]);
                  MainData.getInstance().bagData.setGridItem(int(_loc10_),_loc3_);
               }
            }
            else
            {
               if(param1.data.hasOwnProperty("receive_success"))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.beibaoman,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.47"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            _loc4_ = MainData.getInstance().bagData.temBag;
            _loc5_ = int(_loc4_.listUsedGrids().length);
            if(_loc2_.type == 2)
            {
               if(MainData.getInstance().bagData.temBag.listUsedGrids().length > 0)
               {
                  _loc11_ = _loc4_.sortOn("item_time",0);
                  _loc12_ = _loc11_[0].template as IBasicInterface;
                  _loc13_ = this.getSlotItem(_loc11_[0],_loc12_,_loc4_.getItemGid(_loc11_[0]));
                  sendNotification(NoticeConst.CS_RECEIVEITEM,{
                     "itemID":_loc13_.item.item_id,
                     "gid":_loc13_.gid,
                     "type":2
                  });
               }
            }
         }
      }
      
      private function getSlotItem(param1:game.items.framework.items.Item, param2:IBasicInterface, param3:uint) : SlotItem
      {
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.gid = param3;
         _loc4_.dragSourceType = DragSourceTypeLib.BAG_SLOT;
         if(param1 == null)
         {
            return _loc4_;
         }
         _loc4_.num = param1.item_num;
         _loc4_.item = param1;
         return _loc4_;
      }
   }
}

