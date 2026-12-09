package game.modules.store.commands
{
   import game.items.framework.items.ItemFactory;
   import game.modules.store.proxys.StoreProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PopUpStoreCommand extends SimpleCommand
   {
      
      public function PopUpStoreCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRADE_SELLERINFO,this.bagInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRADE_SELLERINFO,new SocketCallback(NetConst.RE_TRADE_SELLERINFO,[_loc2_]),_loc2_);
      }
      
      private function bagInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRADE_SELLERINFO,this.bagInfoHandler);
         var _loc2_:StoreProxy = facade.retrieveProxy(StoreProxy.NAME) as StoreProxy;
         _loc2_.setSellerInfo({
            "id":param1.callbackParames[0],
            "data":param1.data
         });
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRADE_REPURCHASEINFO,this.handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRADE_REPURCHASEINFO,new SocketCallback(NetConst.RE_TRADE_REPURCHASEINFO));
      }
      
      private function handler(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:ModuleParams = null;
         var _loc5_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRADE_REPURCHASEINFO,this.handler);
         var _loc2_:StoreProxy = facade.retrieveProxy(StoreProxy.NAME) as StoreProxy;
         _loc2_.clearRepurchaseList();
         for(_loc3_ in param1.data)
         {
            _loc5_ = param1.data[_loc3_];
            _loc2_.addRepurchaseItem(ItemFactory.creatItem(_loc5_.item_info,true,false),_loc5_.sell_time,false);
         }
         _loc4_ = new ModuleParams(ModuleName.Store_ShopPanelWindow,ModuleParams.act_Open);
         _loc4_.isCenter = false;
         _loc4_.isModel = false;
         _loc4_.data = _loc2_.getSellerInfo();
         sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,false));
      }
   }
}

