package game.modules.store.mediators
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.framework.items.Item;
   import game.modules.store.RepurchaseItem;
   import game.modules.store.commands.BuyCommand;
   import game.modules.store.commands.RepurchaseCommand;
   import game.modules.store.configDatas.CurrencyType;
   import game.modules.store.configDatas.StoreItemInfo;
   import game.modules.store.configDatas.StoreManager;
   import game.modules.store.events.StoreEvent;
   import game.modules.store.proxys.StoreProxy;
   import game.modules.store.view.ShopPanelWindow;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.SlotItem;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class StoreMediator extends PirateMediator
   {
      
      public static const NAME:String = "StoreMediator";
      
      public function StoreMediator(param1:Object)
      {
         super(NAME,param1);
         this.initViewComponent();
      }
      
      override public function setViewComponent(param1:Object) : void
      {
         throw new Error("不能set为别的对象");
      }
      
      private function initViewComponent() : void
      {
         ShopPanelWindow(viewComponent).isLive = true;
         ShopPanelWindow(viewComponent).addEventListener(StoreEvent.STORE_BUY,this.buyHandler);
         ShopPanelWindow(viewComponent).addEventListener(StoreEvent.REPURCHASE_INFO,this.onRepurchaseInfo);
         ShopPanelWindow(viewComponent).addEventListener(StoreEvent.REPURCHASE,this.onRepurchase);
         ShopPanelWindow(viewComponent).addEventListener(DataEvent.DATA,this.sellItem_Handler);
         this.showHandler();
      }
      
      private function showHandler() : void
      {
         checkDataAvialable(this.checkHandler);
      }
      
      private function checkHandler() : void
      {
      }
      
      private function sellItem_Handler(param1:DataEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:Object = new Object();
         var _loc3_:Array = param1.data.split(",");
         for each(_loc4_ in _loc3_)
         {
            _loc2_[_loc4_.split(":")[0]] = _loc4_.split(":")[1];
         }
         sendNotification(NoticeConst.CS_SELLITEM,_loc2_);
      }
      
      private function onRepurchase(param1:StoreEvent) : void
      {
         var _loc2_:game.items.framework.items.Item = SlotItem(param1.slotItem).item;
         if(_loc2_.sellNum * _loc2_.item_num > MainData.getInstance().userData.belly_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.46"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_REPURCHASE,SlotItem(param1.slotItem).item.item_id);
      }
      
      private function onRepurchaseInfo(param1:StoreEvent) : void
      {
         var _loc5_:* = undefined;
         if(ShopPanelWindow(getViewComponent()).currentState == ShopPanelWindow.SHOP_STORE)
         {
            ShopPanelWindow(getViewComponent()).tabBar.selectedIndex = 1;
            return;
         }
         var _loc2_:StoreProxy = facade.retrieveProxy(StoreProxy.NAME) as StoreProxy;
         var _loc3_:Array = [];
         var _loc4_:Vector.<RepurchaseItem> = _loc2_.getRepurchaseList();
         for(_loc5_ in _loc4_)
         {
            _loc3_[_loc5_] = _loc4_[_loc5_];
         }
         ShopPanelWindow(viewComponent).setInfos(_loc3_);
      }
      
      private function buyHandler(param1:StoreEvent) : void
      {
         var _loc6_:Number = NaN;
         var _loc7_:String = null;
         var _loc2_:StoreProxy = facade.retrieveProxy(StoreProxy.NAME) as StoreProxy;
         var _loc3_:int = _loc2_.getSellerInfo().id;
         var _loc4_:StoreItemInfo = StoreManager.getStoreItemInfoByStorePlace(param1.slotItem.gid,_loc3_);
         var _loc5_:int = _loc4_.cost * param1.number;
         switch(_loc4_.currencyType)
         {
            case CurrencyType.BELLY:
               _loc6_ = MainData.getInstance().userData.belly_num;
               _loc7_ = Globalization.getString("bag.52");
               break;
            case CurrencyType.GOLD:
               _loc6_ = MainData.getInstance().userData.gold_num;
               _loc7_ = Globalization.getString("bag.53");
               break;
            case CurrencyType.experience:
               _loc6_ = MainData.getInstance().userData.experience_num;
               _loc7_ = Globalization.getString("bag.59");
         }
         if(_loc6_ < _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc7_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.41"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < param1.number)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.40"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_STORE_BUY,[StoreProxy(facade.retrieveProxy(StoreProxy.NAME)).getSellerInfo().id,param1.slotItem.gid,param1.number]);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_STORE_BUY,BuyCommand);
         facade.registerCommand(NoticeConst.CS_REPURCHASE,RepurchaseCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(StoreProxy.NAME);
         facade.removeCommand(NoticeConst.POPUP_STORE);
         facade.removeCommand(NoticeConst.CS_STORE_BUY);
         facade.removeCommand(NoticeConst.CS_REPURCHASE);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_REPURCHASE,NoticeConst.ADD_REPURCHASE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_REPURCHASE:
               this.onRepurchaseInfo(null);
               break;
            case NoticeConst.ADD_REPURCHASE:
               if(ShopPanelWindow(getViewComponent()))
               {
                  this.onRepurchaseInfo(null);
               }
               break;
            default:
               throw new Error("请检查listNotificationInterests()方法是否提供错误的notification名称");
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
   }
}

