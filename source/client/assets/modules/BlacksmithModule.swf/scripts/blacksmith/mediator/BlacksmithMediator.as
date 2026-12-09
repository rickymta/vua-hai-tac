package blacksmith.mediator
{
   import blacksmith.command.PotentialShiftCommand;
   import blacksmith.command.RefreshFixCommand;
   import blacksmith.command.RefreshFixReFreshAffirmCommand;
   import blacksmith.command.RefreshRandReFreshAffirmCommand;
   import blacksmith.command.RefreshRandomCommand;
   import blacksmith.events.ComposeEvent;
   import blacksmith.events.RefreshEvent;
   import blacksmith.events.ShiftEvent;
   import blacksmith.mc.EquipPotentialityUI;
   import blacksmith.proxy.BlackSmithNetProxy;
   import blacksmith.proxy.BlacksmithProxy;
   import blacksmith.ui.BlacksmithWindow;
   import blacksmith.ui.HeroListPanel;
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.consumeGuild.ConsumeGuildBelly;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BlacksmithMediator extends PirateMediator
   {
      
      public static const NAME:String = "BlacksmithMediator";
      
      private var _vc:BlacksmithWindow;
      
      public var selectHero:int;
      
      public function BlacksmithMediator(param1:Object)
      {
         super(NAME,param1);
         this._vc = param1 as BlacksmithWindow;
         this._vc.showHander = this.showWindow;
         this._vc.addEventListener(ComposeEvent.COMPOSE,this.onCompose);
         this._vc.addEventListener(RefreshEvent.FIX,this.onFix);
         this._vc.addEventListener(RefreshEvent.RANDOM,this.onRandom);
         this._vc.addEventListener(RefreshEvent.FIX_AFFIRM,this.onFixAffirm);
         this._vc.addEventListener(RefreshEvent.RANDOM_AFFIRM,this.onRandomAffirm);
         this._vc.addEventListener(HeroListPanel.SELECTHERO,this.selectHeroHandler);
         this._vc.addEventListener(ShiftEvent.SHIFT_POTENTIALITY,this.shiftHandler);
         this._vc.addEventListener("selectBag",this.selectBagHandler);
      }
      
      private function selectBagHandler(param1:Event) : void
      {
         this.selectHero = 0;
      }
      
      private function shiftHandler(param1:ShiftEvent) : void
      {
         var confirmShiftPotentiality:Function = null;
         var event:ShiftEvent = param1;
         confirmShiftPotentiality = function():void
         {
            var _loc2_:Array = null;
            var _loc3_:int = 0;
            var _loc4_:IBasicInterface = null;
            var _loc5_:String = null;
            var _loc1_:int = int(MainData.getInstance().userData.vip);
            _loc2_ = VIPManager.instance.getVIPDataByVIP(_loc1_).getPotentialyTransferInfo();
            switch(event.shiftType)
            {
               case EquipPotentialityUI.SHIFT_GOLD:
                  if(_loc2_[1] > MainData.getInstance().userData.gold_num)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("blackSmith.33"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  break;
               case EquipPotentialityUI.SHIFT_ITEM:
                  _loc3_ = int(MainData.getInstance().bagData.userBag.getItemGridByTempID(_loc2_[2]));
                  if(_loc3_ == -1)
                  {
                     _loc4_ = ItemManager.getInstance().getItemTemplate(_loc2_[2]);
                     _loc5_ = StringUtil.substitute(Globalization.getString("blackSmith.34"),MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc4_.quality)),_loc4_.name);
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc5_,
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
            }
            sendNotification(NoticeConst.CS_SHIFT_POTENTIALITYTRANSFER,{
               "srcItemID":event.srcItemID,
               "targetItemID":event.targetItemID,
               "type":event.shiftType
            });
         };
         var srcItem:Item = ItemManager.getInstance().getItemInstanceByID(event.srcItemID);
         var targetItem:Item = ItemManager.getInstance().getItemInstanceByID(event.targetItemID);
         var tips:String = StringUtil.substitute(Globalization.getString("blackSmith.35"),MessageReceive.parseColor(ItemQualityInfo.getQualityColor(srcItem.quality)),srcItem.name,MessageReceive.parseColor(ItemQualityInfo.getQualityColor(targetItem.quality)),targetItem.name);
         PopUpCenter.confirmWin(tips,confirmShiftPotentiality,null,0,true);
      }
      
      private function selectHeroHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         this.selectHero = int(param1.data);
         this.setHeroEquipmentsInfo(int(param1.data));
      }
      
      private function onRandomAffirm(param1:RefreshEvent) : void
      {
         sendNotification(NoticeConst.CS_REFRESH_RANDOM_AFFIRM,{
            "equipmentID":param1.equipmentID,
            "hid":this.selectHero
         });
      }
      
      private function onFixAffirm(param1:RefreshEvent) : void
      {
         sendNotification(NoticeConst.CS_REFRESH_FIX_AFFIRM,{
            "equipmentID":param1.equipmentID,
            "hid":this.selectHero
         });
      }
      
      private function onRandom(param1:RefreshEvent) : void
      {
         var _loc4_:ConsumeGuildBelly = null;
         var _loc2_:int = param1.useType;
         var _loc3_:Equipment = ItemManager.getInstance().getItemInstanceByID(param1.equipmentID) as Equipment;
         if(_loc2_ == 1)
         {
            if(MainData.getInstance().userData.gold_num < Environment.RANDOM_FRESH_COSTGOLD)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("blackSmith.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         else if(MainData.getInstance().userData.belly_num < _loc3_.random_fresh_costbelly)
         {
            _loc4_ = new ConsumeGuildBelly(Globalization.getString("fresh.3"));
            PopUpCenter.addPopUp(Guid.getUID(),_loc4_,true,true);
            return;
         }
         sendNotification(NoticeConst.CS_REFRESH_RANDOM,{
            "equipmentID":param1.equipmentID,
            "useGold":param1.useType
         });
      }
      
      private function onFix(param1:RefreshEvent) : void
      {
         var _loc3_:ConsumeGuildBelly = null;
         var _loc4_:int = 0;
         var _loc2_:Equipment = ItemManager.getInstance().getItemInstanceByID(int(param1.equipmentID)) as Equipment;
         if(param1.useType == 1)
         {
            if(_loc2_.fix_fresh_costbelly > MainData.getInstance().userData.belly_num)
            {
               _loc3_ = new ConsumeGuildBelly(Globalization.getString("fresh.3"));
               PopUpCenter.addPopUp(Guid.getUID(),_loc3_,true,true);
               return;
            }
         }
         else
         {
            _loc4_ = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getEquipFresh_CostByType(param1.useType));
            if(MainData.getInstance().userData.gold_num < _loc4_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("blackSmith.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(!this.checkHasPotent(_loc2_.potentiality))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.28"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_REFRESH_FIX,{
            "equipmentID":param1.equipmentID,
            "useGold":param1.useType
         });
      }
      
      private function checkHasPotent(param1:Object) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1;
         for(_loc2_ in _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function onCompose(param1:ComposeEvent) : void
      {
         sendNotification(NoticeConst.CS_GEM_COMPOSE,param1.composeID);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(BlackSmithNetProxy.NAME))
         {
            facade.registerProxy(new BlackSmithNetProxy());
         }
         facade.registerCommand(NoticeConst.CS_REFRESH_RANDOM_AFFIRM,RefreshRandReFreshAffirmCommand);
         facade.registerCommand(NoticeConst.CS_REFRESH_RANDOM,RefreshRandomCommand);
         facade.registerCommand(NoticeConst.CS_REFRESH_FIX,RefreshFixCommand);
         facade.registerCommand(NoticeConst.CS_REFRESH_FIX_AFFIRM,RefreshFixReFreshAffirmCommand);
         AppFacade.instance.registerMultiCommand(PotentialShiftCommand,NoticeConst.CS_SHIFT_GETPOTENTIALITYTRANSFER,NoticeConst.CS_SHIFT_POTENTIALITYTRANSFER);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_REFRESH_RANDOM_AFFIRM);
         facade.removeCommand(NoticeConst.CS_REFRESH_RANDOM);
         facade.removeCommand(NoticeConst.CS_REFRESH_FIX);
         facade.removeCommand(NoticeConst.CS_REFRESH_FIX_AFFIRM);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_SHIFT_GETPOTENTIALITYTRANSFER,NoticeConst.CS_SHIFT_POTENTIALITYTRANSFER);
      }
      
      private function showWindow(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_SHIFT_GETPOTENTIALITYTRANSFER);
         checkDataAvialable(this.checkOver);
         this._vc.ui.refresh.resetShiftPane();
         var _loc2_:int = int(MainData.getInstance().userData.vip);
         var _loc3_:Array = VIPManager.instance.getVIPDataByVIP(_loc2_).getPotentialyTransferInfo();
         this._vc.ui.refresh.setShiftInfo(0,_loc3_[1],ItemManager.getInstance().getItemTemplate(_loc3_[2]).name,0,_loc3_[0] != 0);
      }
      
      private function checkOver() : void
      {
         this.refreshUI();
         this.setHeroList();
         this._vc.ui.equipmentList.itemID = 0;
         this._vc.ui.refresh.clear();
         this._vc.ui.heroList.clickRoleHero();
         this._vc.ui.equipmentList.clickDefaultEquip();
      }
      
      private function refreshUI() : void
      {
         this.revertUI();
         this.setUnuseEquipmentInfo();
      }
      
      private function setHeroList() : void
      {
         var _loc1_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         this._vc.refreshHeroList(_loc1_.getHeroList());
      }
      
      private function revertUI() : void
      {
         this._vc.revertUI();
      }
      
      private function setGemInfo() : void
      {
         var _loc1_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
      }
      
      private function setUnuseEquipmentInfo() : void
      {
         var _loc1_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         this._vc.refreshUnuseEquipmentsList(_loc1_.getEquipmentsFromUserBag());
      }
      
      private function setHeroEquipmentsInfo(param1:int) : void
      {
         var _loc2_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         this._vc.refreshUsedEquipmentsList(_loc2_.getHeroInfoByHeroID(param1));
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SPLIT,NoticeConst.SC_REFRESH,NoticeConst.SC_REFRESH_AFFIRM,NoticeConst.SC_SHIFT_GETPOTENTIALITYTRANSFER,NoticeConst.SC_SHIFT_POTENTIALITYTRANSFER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_SPLIT:
               break;
            case NoticeConst.SC_REFRESH:
               this._vc.ui.refresh.setEquipment(Equipment(param1.getBody()),this._vc.getEquipFreshCost());
               this.refreshUI();
               break;
            case NoticeConst.SC_REFRESH_AFFIRM:
               this._vc.ui.refresh.setEquipment(Equipment(param1.getBody().equip),this._vc.getEquipFreshCost());
               this.refreshUI();
               this._vc.ui.refresh.freshShiftInfoByEquip(Equipment(param1.getBody().equip));
               break;
            case NoticeConst.SC_SHIFT_GETPOTENTIALITYTRANSFER:
               _loc2_ = int(MainData.getInstance().userData.vip);
               _loc3_ = VIPManager.instance.getVIPDataByVIP(_loc2_).getPotentialyTransferInfo();
               _loc4_ = _loc3_[0] - int(param1.getBody());
               _loc5_ = this.getNeedItemNum(_loc3_[2]);
               this._vc.ui.refresh.setShiftInfo(_loc4_,_loc3_[1],ItemManager.getInstance().getItemTemplate(_loc3_[2]).name,_loc5_,_loc3_[0] != 0);
               break;
            case NoticeConst.SC_SHIFT_POTENTIALITYTRANSFER:
               this._vc.ui.refresh.showEffect();
               this._vc.ui.refresh.freshShiftInfo();
               break;
            default:
               throw new Error("错误的消息名称");
         }
      }
      
      private function getNeedItemNum(param1:int) : int
      {
         var conditionFun:Function = null;
         var tempID:int = param1;
         conditionFun = function(param1:Item):Boolean
         {
            return param1.itemTemplateID == tempID;
         };
         var items:Array = MainData.getInstance().bagData.userBag.getItemsByCondition(conditionFun);
         var len:int = int(items.length);
         var num:int = 0;
         var i:uint = 0;
         while(i < len)
         {
            num += Item(items[i]).item_num;
            i++;
         }
         return num;
      }
   }
}

