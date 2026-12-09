package allBlue.mediator
{
   import allBlue.command.FishCommand;
   import allBlue.dataManager.AllBlueManager;
   import allBlue.event.FishOrderEvent;
   import allBlue.proxy.FriendListProxy;
   import allBlue.proxy.MaterialProxy;
   import allBlue.proxy.MyFishProxy;
   import allBlue.util.AllBlueUtil;
   import allBlue.view.mainUI.MyFishMainUI;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Fish;
   import game.modules.elves.manager.ElvesManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class MyFishMediator extends PirateMediator
   {
      
      public static const NAME:String = "AllBlueFishMediator";
      
      private var _myFishMainUI:MyFishMainUI;
      
      private var _curOrderId:int;
      
      public function MyFishMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._myFishMainUI = param1 as MyFishMainUI;
         this._myFishMainUI.fishOrderUI.addEventListener(FishOrderEvent.BREED_FISH,this.onOrderBreedHandler);
         this._myFishMainUI.fishOrderUI.addEventListener(FishOrderEvent.PROTECTED_FISH,this.onProtectedHandler);
         this._myFishMainUI.fishOrderUI.addEventListener(FishOrderEvent.GET_FISH,this.onGetFishHandler);
         this._myFishMainUI.fishOrderUI.addEventListener(FishOrderEvent.OPEN_ORDER,this.onOpenOrderHandler);
         this._myFishMainUI.catchFishUI.startCatchBtn.addEventListener(MouseEvent.CLICK,this.onStartCatchHandler);
         this._myFishMainUI.catchFishUI.clickCatchBtn.addEventListener(MouseEvent.CLICK,this.onClickCatchHandler);
         this._myFishMainUI.catchInfoUI.changeKrillBtn.addEventListener(MouseEvent.CLICK,this.onChangeKrillHandler);
         this._myFishMainUI.catchInfoUI.breedBtn.addEventListener(MouseEvent.CLICK,this.onBreedHandler);
         this._myFishMainUI.catchInfoUI.doubleBreedBtn.addEventListener(MouseEvent.CLICK,this.onBreedHandler);
      }
      
      private function onOpenOrderHandler(param1:FishOrderEvent) : void
      {
         var needGold:int = 0;
         var userGold:Number = 0;
         var tips:String = null;
         var check:Function = null;
         var event:FishOrderEvent = param1;
         check = function():void
         {
            if(userGold >= needGold)
            {
               sendNotification(NoticeConst.CS_OPEN_ORDER_FISH,event.orderId);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("allBlueFish.2"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         };
         var proxy:MyFishProxy = facade.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         if(ElvesManager.getInstance().isOpenFish())
         {
            sendNotification(NoticeConst.CS_OPEN_ORDER_FISH,event.orderId);
            return;
         }
         if(event.orderId == 1)
         {
            needGold = proxy.getOrderOpenCostById(1);
         }
         else if(event.orderId == 2)
         {
            needGold = AllBlueManager.instance.getOpenOrderGold2();
         }
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_OPEN_BREED_ORDER))
         {
            check();
         }
         else
         {
            if(needGold <= 0)
            {
               tips = StringUtil.substitute(Globalization.getString("allBlueFish.74"),1);
            }
            else
            {
               tips = StringUtil.substitute(Globalization.getString("allBlueFish.1"),needGold);
            }
            PopUpCenter.confirmWin(tips,check,null,0,true);
         }
      }
      
      private function onOrderBreedHandler(param1:FishOrderEvent) : void
      {
         this._curOrderId = param1.orderId;
         sendNotification(NoticeConst.CS_ENTER_FISH_TANK,param1.orderId);
      }
      
      private function onProtectedHandler(param1:FishOrderEvent) : void
      {
         var needGold:int = 0;
         var userGold:Number = 0;
         var check:Function = null;
         var event:FishOrderEvent = param1;
         check = function():void
         {
            if(userGold >= needGold)
            {
               sendNotification(NoticeConst.CS_OPEN_PROTECTED_FISH,event.orderId);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("allBlueFish.2"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         };
         needGold = AllBlueManager.instance.getOpenProtectedGold();
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_OPEN_PROTECTED_ORDER))
         {
            check();
         }
         else
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("allBlueFish.3"),needGold),check,null,0,true);
         }
      }
      
      private function onGetFishHandler(param1:FishOrderEvent) : void
      {
         sendNotification(NoticeConst.CS_GET_MATURE_FISH,[param1.orderId,param1.fishId]);
      }
      
      private function onStartCatchHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_START_CATCH_FISH,this._curOrderId);
      }
      
      private function onClickCatchHandler(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var userGold:Number = 0;
         var preparedFishId:int = 0;
         var needGold:int = 0;
         var sendCatchFish:Function = null;
         var win:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         sendCatchFish = function():void
         {
            var fishTemp:Template_Fish;
            if(userGold < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("allBlueFish.5"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               return;
            }
            if(preparedFishId == 0)
            {
               sendNotification(NoticeConst.CS_CATCH_FISH,_curOrderId);
               return;
            }
            fishTemp = ItemManager.getInstance().getItemTemplate(String(preparedFishId)) as Template_Fish;
            if(fishTemp.quality >= 6)
            {
               PopUpCenter.confirmWin(Globalization.getString("allBlueFish.85"),function():void
               {
                  sendNotification(NoticeConst.CS_CATCH_FISH,_curOrderId);
               },null,0,true);
            }
            else
            {
               sendNotification(NoticeConst.CS_CATCH_FISH,_curOrderId);
            }
         };
         var proxy:MyFishProxy = facade.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         userGold = Number(MainData.getInstance().userData.gold_num);
         var fishList:Array = proxy.getOrderTankFish(this._curOrderId);
         preparedFishId = proxy.getOrderPrepareFishId(this._curOrderId);
         if(fishList.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.4"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         needGold = proxy.getCatchCostById(this._curOrderId);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CATCH_KRILL_ONCE))
         {
            sendCatchFish();
         }
         else if(needGold > 0)
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_CATCH_KRILL_ONCE,win.cbAlertAgain.isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            win = PopUpCenter.getWinByName(this._myFishMainUI.name + "confirmSwitchShowWindowCatchFish") as ConfirmSwitchShowWindow;
            win && (win.cbAlertAgain.isCheck = false);
            win = PopUpCenter.confirmSwitchShowWin(this._myFishMainUI,"CatchFish",StringUtil.substitute(Globalization.getString("allBlueFish.72"),needGold),sendCatchFish,clickCheckHandler,0,true);
            win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
         else
         {
            sendCatchFish();
         }
      }
      
      private function onChangeKrillHandler(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var fishList:Array = null;
         var needGold:int = 0;
         var userGold:Number = 0;
         var check:Function = null;
         var win:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         check = function():void
         {
            var hasHighQuality:Boolean;
            var i:int;
            var fishTemp:Template_Fish = null;
            if(userGold < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("allBlueFish.7"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            hasHighQuality = false;
            i = 0;
            while(i < fishList.length)
            {
               fishTemp = ItemManager.getInstance().getItemTemplate(String(fishList[i])) as Template_Fish;
               if(fishTemp.quality > 6)
               {
                  hasHighQuality = true;
                  break;
               }
               i++;
            }
            if(hasHighQuality)
            {
               PopUpCenter.confirmWin(Globalization.getString("allBlueFish.94"),function():void
               {
                  sendNotification(NoticeConst.CS_CHANGE_FISH,_curOrderId);
               },null,0,true);
            }
            else
            {
               sendNotification(NoticeConst.CS_CHANGE_FISH,_curOrderId);
            }
         };
         var proxy:MyFishProxy = facade.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         fishList = proxy.getOrderTankFish(this._curOrderId);
         needGold = AllBlueManager.instance.getResetKrillGold();
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CHANGE_FISH))
         {
            check();
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_CHANGE_FISH,win.cbAlertAgain.isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            win = PopUpCenter.getWinByName(this._myFishMainUI.name + "confirmSwitchShowWindowChangeFish") as ConfirmSwitchShowWindow;
            win && (win.cbAlertAgain.isCheck = false);
            win = PopUpCenter.confirmSwitchShowWin(this._myFishMainUI,"ChangeFish",StringUtil.substitute(Globalization.getString("allBlueFish.6"),needGold),check,clickCheckHandler,0,true);
            win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
      }
      
      private function onBreedHandler(param1:MouseEvent) : void
      {
         var proxy:MyFishProxy;
         var preparedFishId:int;
         var clickCheckHandler:Function;
         var multiple:int = 0;
         var doubleBreedFish:Function = null;
         var openLv:int = 0;
         var userLv:int = 0;
         var needGold:int = 0;
         var userGold:Number = 0;
         var win:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         doubleBreedFish = function():void
         {
            if(userGold < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("allBlueFish.96"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_BREED_FISH,[_curOrderId,multiple]);
         };
         var target:ImgButton = event.target as ImgButton;
         if(!target)
         {
            return;
         }
         multiple = 1;
         if(target == this._myFishMainUI.catchInfoUI.doubleBreedBtn)
         {
            multiple = 2;
         }
         proxy = facade.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         preparedFishId = proxy.getOrderPrepareFishId(this._curOrderId);
         if(proxy.surBreedTimes <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.8"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(preparedFishId == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.9"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(multiple == 2)
         {
            openLv = AllBlueManager.instance.getDoubleOpenLv();
            userLv = int(MainData.getInstance().groupData.roleModle.level);
            if(userLv < openLv)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("allBlueFish.99"),openLv),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            needGold = AllBlueManager.instance.getDoubleBreedCost();
            userGold = Number(MainData.getInstance().userData.gold_num);
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.DOUBLE_BREED_FISH))
            {
               doubleBreedFish();
            }
            else
            {
               clickCheckHandler = function(param1:Event = null):void
               {
                  var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.DOUBLE_BREED_FISH,win.cbAlertAgain.isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
               };
               win = PopUpCenter.getWinByName(this._myFishMainUI.name + "confirmSwitchShowWindowBreedFish") as ConfirmSwitchShowWindow;
               win && (win.cbAlertAgain.isCheck = false);
               win = PopUpCenter.confirmSwitchShowWin(this._myFishMainUI,"BreedFish",StringUtil.substitute(Globalization.getString("allBlueFish.95"),needGold),doubleBreedFish,clickCheckHandler,0,true);
               win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
            }
         }
         else
         {
            sendNotification(NoticeConst.CS_BREED_FISH,[this._curOrderId,multiple]);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new MyFishProxy());
         facade.registerCommand(NoticeConst.CS_GET_FISH_ORDER_INFO,FishCommand);
         facade.registerCommand(NoticeConst.CS_ENTER_FISH_TANK,FishCommand);
         facade.registerCommand(NoticeConst.CS_START_CATCH_FISH,FishCommand);
         facade.registerCommand(NoticeConst.CS_CATCH_FISH,FishCommand);
         facade.registerCommand(NoticeConst.CS_CHANGE_FISH,FishCommand);
         facade.registerCommand(NoticeConst.CS_BREED_FISH,FishCommand);
         facade.registerCommand(NoticeConst.CS_OPEN_PROTECTED_FISH,FishCommand);
         facade.registerCommand(NoticeConst.CS_GET_MATURE_FISH,FishCommand);
         facade.registerCommand(NoticeConst.CS_OPEN_ORDER_FISH,FishCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(MyFishProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_FISH_ORDER_INFO);
         facade.removeCommand(NoticeConst.CS_ENTER_FISH_TANK);
         facade.removeCommand(NoticeConst.CS_START_CATCH_FISH);
         facade.removeCommand(NoticeConst.CS_CATCH_FISH);
         facade.removeCommand(NoticeConst.CS_CHANGE_FISH);
         facade.removeCommand(NoticeConst.CS_BREED_FISH);
         facade.removeCommand(NoticeConst.CS_OPEN_PROTECTED_FISH);
         facade.removeCommand(NoticeConst.CS_GET_MATURE_FISH);
         facade.removeCommand(NoticeConst.CS_OPEN_ORDER_FISH);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:MaterialProxy = null;
         var _loc2_:MyFishProxy = facade.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         var _loc3_:FriendListProxy = facade.retrieveProxy(FriendListProxy.NAME) as FriendListProxy;
         var _loc6_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_FISH_ORDER_INFO:
               this._myFishMainUI.fishOrderUI.setOrderListData(_loc2_.orderListData,_loc2_.surBreedTimes,_loc2_.maxBreedTimes,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.surWilledTimes);
               this._myFishMainUI.showFishInSea(_loc2_.orderListData);
               sendNotification(NoticeConst.CS_GET_ALLBLUE_LEVELINFO);
               break;
            case NoticeConst.SC_GET_MATURE_FISH:
               this._myFishMainUI.fishOrderUI.getFishToBag(_loc6_.fishId,_loc6_.orderId,_loc6_.itemInfo);
               this._myFishMainUI.fishOrderUI.setOrderListData(_loc2_.orderListData,_loc2_.surBreedTimes,_loc2_.maxBreedTimes,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.surWilledTimes);
               this._myFishMainUI.showFishInSea(_loc2_.orderListData);
               break;
            case NoticeConst.SC_OPEN_ORDER_FISH:
               this._myFishMainUI.fishOrderUI.setOrderListData(_loc2_.orderListData,_loc2_.surBreedTimes,_loc2_.maxBreedTimes,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.surWilledTimes);
               break;
            case NoticeConst.SC_OPEN_PROTECTED_FISH:
               this._myFishMainUI.fishOrderUI.setOrderListData(_loc2_.orderListData,_loc2_.surBreedTimes,_loc2_.maxBreedTimes,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.surWilledTimes);
               break;
            case NoticeConst.SC_ENTER_START_CATCH:
            case NoticeConst.SC_START_CATCH_FISH:
            case NoticeConst.SC_CHANGE_FISH:
               _loc4_ = _loc2_.getOrderTankFish(this._curOrderId);
               _loc5_ = _loc2_.getOrderPrepareFishId(this._curOrderId);
               this._myFishMainUI.showCatchWin(_loc4_,_loc5_,_loc2_.getCatchTimesById(this._curOrderId),_loc2_.getCatchCostById(this._curOrderId));
               break;
            case NoticeConst.SC_CATCH_FISH:
               _loc4_ = _loc2_.getOrderTankFish(this._curOrderId);
               _loc5_ = _loc2_.getOrderPrepareFishId(this._curOrderId);
               this._myFishMainUI.catchInfoUI.getFishToBreed(_loc6_.fishId);
               this._myFishMainUI.showCatchWin(_loc4_,_loc5_,_loc2_.getCatchTimesById(this._curOrderId),_loc2_.getCatchCostById(this._curOrderId));
               this._myFishMainUI.showCatchEffect();
               break;
            case NoticeConst.SC_BREED_FISH:
               this._myFishMainUI.closeFishCatch();
               this._myFishMainUI.fishOrderUI.setOrderListData(_loc2_.orderListData,_loc2_.surBreedTimes,_loc2_.maxBreedTimes,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.surWilledTimes);
               this._myFishMainUI.showFishInSea(_loc2_.orderListData);
               break;
            case NoticeConst.SC_STEALED_FISH:
            case NoticeConst.SC_WILLED_FISH:
               this._myFishMainUI.fishOrderUI.setOrderListData(_loc2_.orderListData,_loc2_.surBreedTimes,_loc2_.maxBreedTimes,_loc2_.surStealTimes,_loc2_.surWillTimes,_loc2_.surWilledTimes);
               break;
            case AllBlueUtil.SC_HIT_MONSTERS:
               _loc7_ = facade.retrieveProxy(MaterialProxy.NAME) as MaterialProxy;
               this._myFishMainUI.fishOrderUI.showMonsterNum(_loc7_.monsterArr);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_FISH_ORDER_INFO,NoticeConst.SC_START_CATCH_FISH,NoticeConst.SC_ENTER_START_CATCH,NoticeConst.SC_CATCH_FISH,NoticeConst.SC_CHANGE_FISH,NoticeConst.SC_BREED_FISH,NoticeConst.SC_OPEN_PROTECTED_FISH,NoticeConst.SC_GET_MATURE_FISH,NoticeConst.SC_OPEN_ORDER_FISH,NoticeConst.SC_ENTER_FRIEND_FISH,NoticeConst.STAGE_RESIZE,NoticeConst.SC_STEALED_FISH,NoticeConst.SC_WILLED_FISH,AllBlueUtil.SC_HIT_MONSTERS];
      }
   }
}

