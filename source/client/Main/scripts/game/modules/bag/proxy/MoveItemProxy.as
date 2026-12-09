package game.modules.bag.proxy
{
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.TypeIsEqual;
   
   public class MoveItemProxy extends Proxy
   {
      
      public static const NAME:String = "MoveItemProxy";
      
      public function MoveItemProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function moveItem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_MOVEITEM,this.moveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_MOVEITEM,new SocketCallback(NetConst.RE_BAG_MOVEITEM,[param1]),param1.srcgid,param1.desgid);
      }
      
      private function moveHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:game.items.framework.items.Item = null;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_MOVEITEM,this.moveHandler);
         if(param1.data)
         {
            _loc2_ = (param1.callbackParames as Array)[0];
            _loc3_ = MainData.getInstance().bagData.getGridItem(_loc2_.srcgid);
            _loc4_ = MainData.getInstance().bagData.getGridItem(_loc2_.desgid);
            if(Boolean(_loc3_) && Boolean(_loc4_) && TypeIsEqual.isEqual(_loc3_.template,_loc4_.template))
            {
               if(_loc3_.itemTemplateID == _loc4_.itemTemplateID && _loc4_.item_num < _loc4_.maxStacking)
               {
                  _loc5_ = _loc4_.maxStacking - _loc4_.item_num;
                  _loc6_ = 0;
                  _loc7_ = _loc3_.item_num + _loc4_.item_num;
                  if(_loc5_ < _loc3_.item_num)
                  {
                     _loc6_ = _loc3_.item_num - _loc5_;
                  }
                  _loc3_.updateItemNum(_loc6_);
                  if(_loc6_ == 0)
                  {
                     _loc4_.updateItemNum(_loc7_);
                     MainData.getInstance().bagData.setGridItem(_loc2_.srcgid,null);
                  }
                  else
                  {
                     _loc4_.updateItemNum(_loc4_.maxStacking);
                  }
                  sendNotification(NoticeConst.SC_MOVEITEM,_loc2_);
                  return;
               }
            }
            MainData.getInstance().bagData.swapGrids(_loc2_.srcgid,_loc2_.desgid);
         }
      }
      
      public function swapBagDepot(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_SWAPBAGDEPOT,this.swapBagDepotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_SWAPBAGDEPOT,new SocketCallback(NetConst.RE_BAG_SWAPBAGDEPOT,[param1]),param1);
      }
      
      private function swapBagDepotHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Vector.<GridItem> = null;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_SWAPBAGDEPOT,this.swapBagDepotHandler);
         if(param1.data)
         {
            _loc2_ = new Vector.<GridItem>();
            for(_loc3_ in param1.data)
            {
               _loc2_.push(new GridItem(int(_loc3_),ItemFactory.creatItem(param1.data[_loc3_])));
            }
            MainData.getInstance().bagData.setGridItems(_loc2_);
            _loc2_ = null;
         }
      }
   }
}

