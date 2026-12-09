package blacksmith.mediator
{
   import blacksmith.command.TreasureSmithCommand;
   import blacksmith.events.ShiftEvent;
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.proxy.BlacksmithProxy;
   import blacksmith.proxy.TreasureSmithProxy;
   import blacksmith.ui.HeroListPanel;
   import blacksmith.ui.TreasureSealTransferWin;
   import blacksmith.ui.treasureRefresh.TreasureTransferPanel;
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class TreasureSealTransferMediator extends PirateMediator
   {
      
      public static const NAME:String = "TreasureSealTransferMediator";
      
      private var _treasureTransferWin:TreasureSealTransferWin;
      
      private var _selectHeroId:int;
      
      public function TreasureSealTransferMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._treasureTransferWin = param1 as TreasureSealTransferWin;
         this._treasureTransferWin.showHander = this.showHandler;
         this._treasureTransferWin.heroList.addEventListener(HeroListPanel.SELECTHERO,this.selectHeroHandler);
         this._treasureTransferWin.treasureTransferPanel.addEventListener(ShiftEvent.SHIFT_POTENTIALITY,this.onTransferHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         this._treasureTransferWin.heroList.setHerosInfo(_loc1_.getHeroList());
         this._treasureTransferWin.unuseEquipment.setInfo(_loc1_.getTreasureFromUserBag());
         this._treasureTransferWin.heroList.clickRoleHero();
         this._treasureTransferWin.treasureEquipmentList.clickDefaultTreasure();
         var _loc2_:int = int(MainData.getInstance().userData.vip);
         this._treasureTransferWin.treasureTransferPanel.setTransferCost(_loc2_);
         sendNotification(NoticeConst.CS_TREASURE_SMITH_INFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function selectHeroHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         var _loc3_:HeroData = _loc2_.getHeroInfoByHeroID(int(param1.data));
         this._treasureTransferWin.treasureEquipmentList.setTreasureEquipmentsInfo(_loc3_);
         this._selectHeroId = int(param1.data);
         this._treasureTransferWin.unuseEquipment.clearSelect();
      }
      
      private function onTransferHandler(param1:ShiftEvent) : void
      {
         var hasPerprotyArr:Array;
         var vip:int;
         var costInfo:Array;
         var key:* = undefined;
         var needEnergy:int = 0;
         var needBelly:int = 0;
         var hasEnergy:int = 0;
         var hasBeely:Number = NaN;
         var hasGold:Number = 0;
         var needGold:int = 0;
         var needItemTempId:int = 0;
         var hasItem:int = 0;
         var needItemTemp:IBasicInterface = null;
         var event:ShiftEvent = param1;
         var proxy:TreasureSmithProxy = facade.retrieveProxy(TreasureSmithProxy.NAME) as TreasureSmithProxy;
         var srcItem:TreasureItem = ItemManager.getInstance().getItemInstanceByID(event.srcItemID) as TreasureItem;
         var targetItem:TreasureItem = ItemManager.getInstance().getItemInstanceByID(event.targetItemID) as TreasureItem;
         var transferType:int = event.shiftType;
         var temp:Template_Treasure = srcItem.template as Template_Treasure;
         var tips:String = "";
         if(srcItem.sealNum <= 0)
         {
            tips = Globalization.getString("treasureSmith.56");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tips,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         hasPerprotyArr = [];
         for(key in srcItem.seal)
         {
            hasPerprotyArr.push(key);
         }
         needEnergy = int(TreasureSmithManager.getSmithCostByGold(srcItem,hasPerprotyArr,1)[0]);
         needBelly = int(TreasureSmithManager.getSmithCostByGold(srcItem,hasPerprotyArr,1)[1]);
         hasEnergy = proxy.energyNum;
         hasBeely = Number(MainData.getInstance().userData.belly_num);
         if(needEnergy > hasEnergy)
         {
            tips = Globalization.getString("treasureSmith.50");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tips,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(needBelly > hasBeely)
         {
            tips = Globalization.getString("treasureSmith.51");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tips,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         vip = int(MainData.getInstance().userData.vip);
         costInfo = VIPManager.instance.getVIPDataByVIP(vip).getTreasureSealTransferCost();
         if(transferType == TreasureTransferPanel.SHIFT_GOLD)
         {
            hasGold = Number(MainData.getInstance().userData.gold_num);
            needGold = int(costInfo[1]);
            if(needGold > hasGold)
            {
               tips = Globalization.getString("blackSmith.33");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":tips,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(transferType == TreasureTransferPanel.SHIFT_ITEM)
         {
            needItemTempId = int(costInfo[2]);
            hasItem = int(MainData.getInstance().bagData.userBag.numItems(needItemTempId));
            if(hasItem < 1)
            {
               needItemTemp = ItemManager.getInstance().getItemTemplate(String(needItemTempId));
               tips = StringUtil.substitute(Globalization.getString("blackSmith.34"),MessageReceive.parseColor(ItemQualityInfo.getQualityColor(needItemTemp.quality)),needItemTemp.name);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":tips,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         tips = StringUtil.substitute(Globalization.getString("treasureSmith.52"),MessageReceive.parseColor(ItemQualityInfo.getQualityColor(srcItem.quality)),srcItem.name,MessageReceive.parseColor(ItemQualityInfo.getQualityColor(targetItem.quality)),targetItem.name);
         PopUpCenter.confirmWin(tips,function():void
         {
            sendNotification(NoticeConst.CS_TREASURE_SEAL_TRANSFER,{
               "srcItemID":event.srcItemID,
               "targetItemID":event.targetItemID,
               "type":event.shiftType
            });
         },null,0,true);
      }
      
      override public function onRegister() : void
      {
         if(!facade.retrieveProxy(BlacksmithProxy.NAME))
         {
            facade.registerProxy(new BlacksmithProxy());
         }
         facade.registerProxy(new TreasureSmithProxy());
         facade.registerCommand(NoticeConst.CS_TREASURE_SMITH_INFO,TreasureSmithCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_SMITH,TreasureSmithCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_SMITH_REPLACE,TreasureSmithCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_SEAL_TRANSFER,TreasureSmithCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(TreasureSmithProxy.NAME);
         facade.removeCommand(NoticeConst.CS_TREASURE_SMITH_INFO);
         facade.removeCommand(NoticeConst.CS_TREASURE_SMITH);
         facade.removeCommand(NoticeConst.CS_TREASURE_SMITH_REPLACE);
         facade.removeCommand(NoticeConst.CS_TREASURE_SEAL_TRANSFER);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TreasureSmithProxy = facade.retrieveProxy(TreasureSmithProxy.NAME) as TreasureSmithProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_TREASURE_SEAL_TRANSFER:
               this._treasureTransferWin.treasureTransferPanel.updateTransferInfo();
               this._treasureTransferWin.treasureTransferPanel.showEffect();
               if(int(param1.getBody()) == 0)
               {
                  this._treasureTransferWin.treasureTransferPanel.setFreeCost(_loc2_.freeNum);
               }
               else if(int(param1.getBody()) == 2)
               {
                  _loc3_ = int(MainData.getInstance().userData.vip);
                  this._treasureTransferWin.treasureTransferPanel.setTransferCost(_loc3_);
               }
               break;
            case NoticeConst.SC_TREASURE_SMITH_INFO:
               this._treasureTransferWin.treasureTransferPanel.setFreeCost(_loc2_.freeNum);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TREASURE_SMITH_INFO,NoticeConst.SC_TREASURE_SEAL_TRANSFER];
      }
   }
}

