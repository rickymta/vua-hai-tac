package game.modules.bag.proxy
{
   import game.data.MainData;
   import game.data.bag.BagData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class OpenGrideProxy extends Proxy
   {
      
      public static const NAME:String = "OpenGrideProxy";
      
      public function OpenGrideProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function openGrid(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_OPENGRID,this.openHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_OPENGRID,new SocketCallback(NetConst.RE_BAG_OPENGRID,[param1]),param1.grid);
      }
      
      private function openHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_OPENGRID,this.openHandler);
         if(param1.data)
         {
            _loc2_ = (param1.callbackParames as Array)[0];
            this.openGrids(MainData.getInstance().bagData.userBag,_loc2_.grid);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.needGold;
         }
      }
      
      public function openDepotGrid(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_OPENDEPOTGRID,this.openDepotGridHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_OPENDEPOTGRID,new SocketCallback(NetConst.RE_BAG_OPENDEPOTGRID,[param1]),param1.grid);
      }
      
      private function openDepotGridHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_OPENDEPOTGRID,this.openDepotGridHandler);
         if(param1.data)
         {
            _loc2_ = (param1.callbackParames as Array)[0];
            this.openGrids(MainData.getInstance().bagData.depotBag,_loc2_.grid,false);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.needGold;
            sendNotification(NoticeConst.SC_OPENDEPOTGRID);
         }
      }
      
      public function openGridByItem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_OPENGRID_BYITEM,this.openByItemHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_OPENGRID_BYITEM,new SocketCallback(NetConst.RE_BAG_OPENGRID_BYITEM,[param1]),param1);
      }
      
      private function openByItemHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         if(param1.data.open_success)
         {
            _loc4_ = int((param1.callbackParames as Array)[0]);
            this.openGrids(MainData.getInstance().bagData.userBag,_loc4_);
         }
         var _loc2_:Object = param1.data.bag_modify;
         for(_loc3_ in _loc2_)
         {
            MainData.getInstance().bagData.setGridItem(int(_loc3_),ItemFactory.creatItem(_loc2_[_loc3_]));
         }
      }
      
      public function openDepotGridByItem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_OPENDEPOTGRID_BYITEM,this.openDepotByItemHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_OPENDEPOTGRID_BYITEM,new SocketCallback(NetConst.RE_BAG_OPENDEPOTGRID_BYITEM,[param1]),param1);
      }
      
      private function openDepotByItemHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         if(param1.data.open_success)
         {
            _loc4_ = int((param1.callbackParames as Array)[0]);
            this.openGrids(MainData.getInstance().bagData.depotBag,_loc4_,false);
         }
         var _loc2_:Object = param1.data.bag_modify;
         for(_loc3_ in _loc2_)
         {
            MainData.getInstance().bagData.setGridItem(int(_loc3_),ItemFactory.creatItem(_loc2_[_loc3_]));
         }
      }
      
      private function openGrids(param1:BagData, param2:int, param3:Boolean = true) : void
      {
         var _loc4_:int = param1.currentGrids + param2 + param1.firstGridIndex - 1;
         var _loc5_:int = param1.currentGrids + (param1.firstGridIndex - 1) + 1;
         while(_loc5_ <= _loc4_)
         {
            MainData.getInstance().bagData.openGrid(_loc5_,null,param3 ? "user" : "depot");
            _loc5_++;
         }
      }
   }
}

