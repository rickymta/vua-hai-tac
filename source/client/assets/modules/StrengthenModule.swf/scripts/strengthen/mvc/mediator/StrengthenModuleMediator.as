package strengthen.mvc.mediator
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.Environment;
   import game.compose.ItemComposeManager;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.state.StrengthenState;
   import game.data.strengthen.StrengthenData;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IDevilFruitInterface;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.IPartnerDress;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.ShipEquipment;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_PartnerDress;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.AssetManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.xmlParsers.strengthen.BoatStrengthenManager;
   import game.xmlParsers.strengthen.StrengthenManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.consumeGuild.ConsumeGuildBelly;
   import mmo.ui.control.window.VIPPopWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import strengthen.events.SelectWeaponEvent;
   import strengthen.mvc.command.StrenghFruitCommand;
   import strengthen.mvc.command.StrenghFruitHeritCommand;
   import strengthen.mvc.command.StrengthCommand;
   import strengthen.mvc.command.StrengthFashionCommand;
   import strengthen.mvc.command.StrengthMaxRateCommand;
   import strengthen.mvc.command.StrengthenPartnerDressCommand;
   import strengthen.mvc.command.TransferCommand;
   import strengthen.mvc.command.TreasureStrengCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   import strengthen.mvc.view.DevilFruitComposition;
   import strengthen.mvc.view.DevilFruitFusion;
   import strengthen.mvc.view.DevilFruitFusionRecipe;
   import strengthen.mvc.view.DevilFruitSplitPanel;
   import strengthen.mvc.view.EquipPanel;
   import strengthen.mvc.view.HeritagePanel;
   import strengthen.mvc.view.HeroPanel;
   import strengthen.mvc.view.SailBoatEquip;
   import strengthen.mvc.view.SailBoatStrengthenPanel;
   import strengthen.mvc.view.StrengthTreasureInfoPanel;
   import strengthen.mvc.view.StrengthenDevilFruitPanel;
   import strengthen.mvc.view.StrengthenFashionPanel;
   import strengthen.mvc.view.StrengthenFruitPanel;
   import strengthen.mvc.view.StrengthenPartnerDressPanel;
   import strengthen.mvc.view.StrengthenShowInfoPanel;
   import strengthen.mvc.view.StrengthenTreasureBornPanel;
   import strengthen.mvc.view.StrengthenWindow;
   import strengthen.mvc.view.mc.FruitCompsitionWin;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class StrengthenModuleMediator extends PirateMediator
   {
      
      public static var NAME:String = "StrengthenModuleMediator";
      
      private var selectedEquip:Item;
      
      public var selectHero:int;
      
      private var heritFruitTimes:int;
      
      private var selectShipEquip:ShipEquipment;
      
      private var treeId:int = 1;
      
      public function StrengthenModuleMediator(param1:Object = null)
      {
         super(NAME,param1);
         StrengthenWindow(param1).showHander = this.showHandler;
         StrengthenWindow(param1).closeHander = this.closeHandler;
         StrengthenShowInfoPanel(param1.strengthenInfo).addEventListener(StrengthenShowInfoPanel.EQUIP_STRENGTHEN,this.strengthen_Handler);
         StrengthenShowInfoPanel(param1.strengthenInfo).addEventListener(StrengthenShowInfoPanel.EQUIP_SPEED,this.speedCD_Handler);
         StrengthenShowInfoPanel(param1.strengthenInfo).addEventListener(StrengthenShowInfoPanel.MAX_STRENGTHENRATE,this.onMaxStrengthenRate);
         StrengthenShowInfoPanel(param1.strengthenInfo).addEventListener(StrengthenShowInfoPanel.UNFREEZE,this.unFreezeHandler);
         HeritagePanel(param1.equipHeritage).addEventListener(HeritagePanel.EQUIP_CHUANCHENG,this.chuanchengHandler);
         StrengthenDevilFruitPanel(param1.devilStrengthFruitPanel).addEventListener(StrengthenDevilFruitPanel.FRUIT_CHUANCHENG,this.fruitChuanchengHandler);
         HeroPanel(param1.heroPanel).addEventListener(DataEvent.DATA,this.selectHero_Handler);
         EquipPanel(param1.equipPanel).addEventListener(SelectWeaponEvent.SELECT_WEAPON,this.selectWeapon_Handler);
         EquipPanel(param1.equipPanel).addEventListener(EquipPanel.OPENBAGDATA,this.showBagData);
         StrengthenFashionPanel(param1.fashionStrengthenPane).addEventListener(StrengthenFashionPanel.EVENT_FASHION_STR,this.fashionStrHandler);
         DevilFruitFusionRecipe(param1.devilFruitFusionRecipe).addEventListener(DevilFruitFusionRecipe.DEVILFRUITFUSIONRECIPE,this.onTreeClickHandler);
         StrengthenPartnerDressPanel(param1.partnerDressPanel).addEventListener(StrengthenPartnerDressPanel.EVENT_PARTNERDRESS_STR,this.partnerDressHandler);
      }
      
      private function onTreeClickHandler(param1:BaseEvent) : void
      {
         this.treeId = int(param1.data);
         DevilFruitFusion(viewComponent.devilFruitFusionPanel).devilFruitFusionPanel.setData(int(param1.data));
      }
      
      private function fruitChuanchengHandler(param1:BaseEvent) : void
      {
         var _loc2_:Array = param1.data as Array;
         if(_loc2_[2] > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.66"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_DEVILFRUITHERIT,_loc2_);
      }
      
      private function partnerDressHandler(param1:Event) : void
      {
         if(this.selectedEquip == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.weizhuangbeiqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!(this.selectedEquip is PartnerDress))
         {
            return;
         }
         var _loc2_:int = StrengthenPartnerDressPanel(viewComponent.partnerDressPanel).maxLvl;
         if(PartnerDress(this.selectedEquip).reinforce_level >= _loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.182"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc3_:int = StrengthenPartnerDressPanel(viewComponent.partnerDressPanel).stoneNum;
         var _loc4_:int = StrengthenPartnerDressPanel(viewComponent.partnerDressPanel).onceStoneNum;
         if(_loc4_ > _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.183"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc5_:int = StrengthenPartnerDressPanel(viewComponent.partnerDressPanel).onceBellyNum;
         if(_loc5_ > MainData.getInstance().userData.belly_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.21"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_STRENGTHEN_PARTNERDRESS,{
            "itemId":this.selectedEquip.item_id,
            "maxLevel":_loc2_
         });
      }
      
      private function fashionStrHandler(param1:Event) : void
      {
         if(this.selectedEquip == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.weizhuangbeiqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!(this.selectedEquip is FashionDress))
         {
            return;
         }
         var _loc2_:int = StrengthenFashionPanel(viewComponent.fashionStrengthenPane).maxLvl;
         if(FashionDress(this.selectedEquip).reinforce_level >= _loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.112"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc3_:int = StrengthenFashionPanel(viewComponent.fashionStrengthenPane).stoneNum;
         var _loc4_:int = StrengthenFashionPanel(viewComponent.fashionStrengthenPane).onceStoneNum;
         if(_loc4_ > _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.113"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc5_:int = StrengthenFashionPanel(viewComponent.fashionStrengthenPane).onceBellyNum;
         if(_loc5_ > MainData.getInstance().userData.belly_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.21"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_STRENGTHEN_FASHION,{
            "itemId":this.selectedEquip.item_id,
            "maxLevel":_loc2_
         });
      }
      
      private function chuanchengHandler(param1:DataEvent) : void
      {
         var data:Array = null;
         var confirmmake:Function = null;
         var event:DataEvent = param1;
         confirmmake = function():void
         {
            var _loc1_:int = int(MainData.getInstance().forgeTransferInfo.transfer_time);
            var _loc2_:int = int(MainData.getInstance().forgeTransferInfo.transfer_inc_gold);
            var _loc3_:int = int(MainData.getInstance().forgeTransferInfo.transfer_max_gold);
            var _loc4_:int = _loc1_ * _loc2_;
            _loc4_ = _loc3_ > _loc4_ ? _loc4_ : _loc3_;
            if(MainData.getInstance().userData.gold_num < _loc4_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.66"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            sendNotification(NoticeConst.CS_TRANFER_EQUIPMENT,{
               "srcID":data[0],
               "targetID":data[1],
               "useOre":data[2] != 0
            });
         };
         data = event.data.split("_");
         var item:Equipment = ItemManager.getInstance().getItemInstanceByID(data[0]) as Equipment;
         if(Equipment(item).gildlevel > 0)
         {
            PopUpCenter.confirmWin(Globalization.getString("equipUpgrade.33"),confirmmake,null,0,true);
         }
         else
         {
            sendNotification(NoticeConst.CS_TRANFER_EQUIPMENT,{
               "srcID":data[0],
               "targetID":data[1],
               "useOre":data[2] != 0
            });
         }
      }
      
      private function showBagData(param1:Event) : void
      {
         var event:Event = param1;
         this.selectHero = 0;
         this.selectedEquip = null;
         HeroPanel(viewComponent.heroPanel).clearSelectHero();
         StrengthenShowInfoPanel(viewComponent.strengthenInfo).clearInfo();
         StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).clearStrengTreasureInfo();
         StrengthenTreasureBornPanel(viewComponent.treasureBornPane).clearStrengTreasureInfo();
         StrengthenFashionPanel(viewComponent.fashionStrengthenPane).clearInfo();
         if(StrengthenWindow(viewComponent).tab.selectedIndex == 1)
         {
            EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is ITreasureInterface;
            }),StrengthenWindow(viewComponent).tab.selectedIndex);
         }
         else if(StrengthenWindow(viewComponent).tab.selectedIndex == 2)
         {
            EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IDressInterface;
            }),StrengthenWindow(viewComponent).tab.selectedIndex);
         }
         else if(StrengthenWindow(viewComponent).tab.selectedIndex == 5 || StrengthenWindow(viewComponent).tab.selectedIndex == 7)
         {
            EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IDevilFruitInterface;
            }),StrengthenWindow(viewComponent).tab.selectedIndex);
         }
         else if(StrengthenWindow(viewComponent).tab.selectedIndex == 10)
         {
            EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IPartnerDress;
            }),StrengthenWindow(viewComponent).tab.selectedIndex);
         }
         else if(StrengthenWindow(viewComponent).tab.selectedIndex == 11)
         {
            EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is ITreasureInterface;
            }),StrengthenWindow(viewComponent).tab.selectedIndex);
         }
         else
         {
            EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IEquipmentInterface;
            }),StrengthenWindow(viewComponent).tab.selectedIndex);
         }
      }
      
      private function unFreezeHandler(param1:Event) : void
      {
         MainData.getInstance().strengthenCD.reinforce_freeze = 0;
      }
      
      private function onMaxStrengthenRate(param1:Event) : void
      {
         var gold:int = 0;
         var win:VIPPopWindow = null;
         var event:Event = param1;
         gold = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getOpenMaxStrengthenRateNeedGold());
         if(gold == 0)
         {
            win = new VIPPopWindow(Globalization.getString("Strengthen.67"),null);
            PopUpCenter.addPopUp(Guid.getUID(),win,true,true);
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.huafeisuoding,gold),function confirmOpen():void
         {
            if(MainData.getInstance().userData.gold_num < gold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.50"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            sendNotification(NoticeConst.CS_STRENGTHEN_OPENMAXPROBABILITY);
         },null,0,true);
      }
      
      private function boatStrengthenHandler(param1:DataEvent) : void
      {
         if(this.selectShipEquip == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.weizhuangbeiqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().userData.belly_num < BoatStrengthenManager.getStrengthenParams(this.selectShipEquip).needBely)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beilibuzuqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:Array = [];
         sendNotification(NoticeConst.CS_GEM_COMPOSE,param1.data);
      }
      
      private function selectBoatEquip_Handler(param1:SelectWeaponEvent) : void
      {
         var _loc2_:ShipEquipment = param1.item as ShipEquipment;
         SailBoatStrengthenPanel(viewComponent.boatStrengthenPane).setStrengthenEquip(_loc2_,ItemComposeManager.getGemComposeInfo(_loc2_.itemTemplateID));
      }
      
      private function selectWeapon_Handler(param1:SelectWeaponEvent) : void
      {
         this.selectedEquip = param1.item;
         if(param1.item.template is Template_Treasure)
         {
            if(StrengthenWindow(viewComponent).tab.selectedIndex == 11)
            {
               StrengthenTreasureBornPanel(viewComponent.treasureBornPane).setTreasureStrengthData(this.selectedEquip as TreasureItem);
            }
            else
            {
               StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).setTreasureStrengthData(this.selectedEquip as TreasureItem);
            }
         }
         else if(param1.item.template is Template_Dress)
         {
            StrengthenFashionPanel(viewComponent.fashionStrengthenPane).setData(this.selectedEquip as FashionDress);
         }
         else if(param1.item.template is Template_DevilFruit)
         {
            if(StrengthenWindow(viewComponent).tab.selectedIndex == 7)
            {
               StrengthenFruitPanel(viewComponent.fruitStrengthPane).setData(this.selectedEquip as DevilFruit,this.selectHero);
            }
            else
            {
               StrengthenDevilFruitPanel(viewComponent.devilStrengthFruitPanel).setData(this.heritFruitTimes);
            }
         }
         else if(param1.item.template is Template_PartnerDress)
         {
            StrengthenPartnerDressPanel(viewComponent.partnerDressPanel).setData(this.selectedEquip as PartnerDress);
         }
         else
         {
            StrengthenShowInfoPanel(viewComponent.strengthenInfo).setData(this.selectedEquip as Equipment);
         }
         GuideManager.getInstance().nextStep(Step.STRENGTHEN);
      }
      
      private function selectHero_Handler(param1:DataEvent) : void
      {
         this.selectHero = int(param1.data);
         EquipPanel(viewComponent.equipPanel).slectHero = this.selectHero;
         this.selectedEquip = null;
         StrengthenShowInfoPanel(viewComponent.strengthenInfo).clearInfo();
         StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).clearStrengTreasureInfo();
         StrengthenFashionPanel(viewComponent.fashionStrengthenPane).clearInfo();
         EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.data)),StrengthenWindow(viewComponent).tab.selectedIndex);
         StrengthenFruitPanel(viewComponent.fruitStrengthPane).clearData();
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(StrengthenProxy.NAME))
         {
            facade.registerProxy(new StrengthenProxy());
         }
         facade.registerCommand(NoticeConst.CS_STRENGTHEN,StrengthCommand);
         facade.registerCommand(NoticeConst.CS_TRANFER_EQUIPMENT,TransferCommand);
         facade.registerCommand(NoticeConst.CS_STRENGTHEN_OPENMAXPROBABILITY,StrengthMaxRateCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_STRENGTH,TreasureStrengCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_REBORN,TreasureStrengCommand);
         facade.registerCommand(NoticeConst.CS_TREASURE_STRENGTH_INFO,TreasureStrengCommand);
         facade.registerCommand(NoticeConst.CS_STRENGTHEN_FASHION,StrengthFashionCommand);
         facade.registerCommand(NoticeConst.CS_STRENGTHEN_PARTNERDRESS,StrengthenPartnerDressCommand);
         AppFacade.instance.registerMultiCommand(StrenghFruitCommand,NoticeConst.CS_FRUIT_MERGE,NoticeConst.CS_FRUIT_MERGEALL,NoticeConst.CS_APPLELEVELUPBYEXP,NoticeConst.CS_COMPOSITIONFRUIT,NoticeConst.CS_FUSIONDEVILFRUIT,NoticeConst.CS_FUSIONDEVILFRUITSPLIT);
         AppFacade.instance.registerMultiCommand(StrenghFruitHeritCommand,NoticeConst.CS_GETFRUITHERITTIMES,NoticeConst.CS_DEVILFRUITHERIT,NoticeConst.CS_APPLEFRUITFACTORY_GETINFO,NoticeConst.CS_GET_FRUIT_STRENTHNUM,NoticeConst.CS_STRENGTH_FRUIT);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_STRENGTHEN);
         facade.removeCommand(NoticeConst.CS_TRANFER_EQUIPMENT);
         facade.removeCommand(NoticeConst.CS_STRENGTHEN_OPENMAXPROBABILITY);
         facade.removeCommand(NoticeConst.CS_TREASURE_STRENGTH);
         facade.removeCommand(NoticeConst.CS_TREASURE_REBORN);
         facade.removeCommand(NoticeConst.CS_TREASURE_STRENGTH_INFO);
         facade.removeCommand(NoticeConst.CS_STRENGTHEN_FASHION);
         facade.removeCommand(NoticeConst.CS_STRENGTHEN_PARTNERDRESS);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_FRUIT_MERGE,NoticeConst.CS_FRUIT_MERGEALL,NoticeConst.CS_APPLELEVELUPBYEXP,NoticeConst.CS_COMPOSITIONFRUIT,NoticeConst.CS_FUSIONDEVILFRUIT,NoticeConst.CS_FUSIONDEVILFRUITSPLIT);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_GETFRUITHERITTIMES,NoticeConst.CS_DEVILFRUITHERIT,NoticeConst.CS_APPLEFRUITFACTORY_GETINFO,NoticeConst.CS_GET_FRUIT_STRENTHNUM,NoticeConst.CS_STRENGTH_FRUIT);
         MainData.getInstance().strengthenCD.unBindSetter("reinforce_time",this.changeCDHandler);
         MainData.getInstance().strengthenCD.unBindSetter("reinforce_freeze",this.changeCDHandler);
         MainData.getInstance().strengthenData.unBindSetter("reinforce_probability",this.refreshStrengthenState);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_STRENGTHEN,NoticeConst.SC_DROP_GRADE,NoticeConst.SC_GETREINFORCE_PROBABILITY,NoticeConst.SC_GEM_COMPOSE,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6),NoticeConst.SC_TRANFER_EQUIPMENT,NoticeConst.SC_STRENGTHEN_CD,NoticeConst.SC_TREASURE_STRENGTH,NoticeConst.SC_TREASURE_STRENGTH_INFO,NoticeConst.SC_STRENGTHEN_FASHION,NoticeConst.SC_FRUIT_MERGE,NoticeConst.SC_FRUIT_OPERATE,NoticeConst.SC_GETFRUITHERITTIMES,NoticeConst.SC_DEVILFRUITHERIT,NoticeConst.SC_OPENDAIMONAPPLEBYITEM,NoticeConst.SC_ALL_FRUIT_MERGE,NoticeConst.SC_APPLEFRUITFACTORY_GETINFO,NoticeConst.SC_APPLELEVELUPBYEXP,NoticeConst.SC_COMPOSITIONFRUIT,NoticeConst.SC_GET_FRUIT_STRENTHNUM,NoticeConst.SC_STRENGTH_FRUIT,NoticeConst.SC_FUSIONDEVILFRUIT,NoticeConst.SC_FUSIONDEVILFRUITSPLIT,NoticeConst.SC_STRENGTHEN_PARTNERDRESS,NoticeConst.SC_TREASURE_REBORN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var ids:Array = null;
         var mc:MovieClip = null;
         var equip:Equipment = null;
         var id:int = 0;
         var arr:Array = null;
         var data:Object = null;
         var win:FruitCompsitionWin = null;
         var i:uint = 0;
         var fruit:DevilFruit = null;
         var notification:INotification = param1;
         var proxy:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         switch(notification.getName())
         {
            case NoticeConst.SC_STRENGTHEN:
               StrengthenShowInfoPanel(viewComponent.strengthenInfo).setData(notification.getBody() as Equipment);
               HeritagePanel(viewComponent.equipHeritage).updateItemHandler(notification.getBody() as Equipment);
               if(this.selectHero != 0)
               {
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               }
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(notification.getBody() as Equipment);
               break;
            case NoticeConst.SC_DROP_GRADE:
               StrengthenShowInfoPanel(viewComponent.strengthenInfo).setData(notification.getBody() as Equipment);
               break;
            case NoticeConst.SC_GETREINFORCE_PROBABILITY:
               this.refreshStrengthenState();
               break;
            case NoticeConst.SC_GEM_COMPOSE:
               SailBoatStrengthenPanel(viewComponent.boatStrengthenPane).clearStrengthenEquip();
               this.freshSailBoatPanel();
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6):
               break;
            case NoticeConst.SC_TRANFER_EQUIPMENT:
               ids = notification.getBody() as Array;
               i = 0;
               while(i < ids.length)
               {
                  equip = ItemManager.getInstance().getItemInstanceByID(ids[i]) as Equipment;
                  EquipPanel(viewComponent.equipPanel).freshEquipInfo(equip);
                  i++;
               }
               mc = AssetManager.getMc("EquipTransferMC");
               mc.addEventListener("over",function overHandler(param1:Event):void
               {
                  mc.stop();
                  mc.parent && mc.parent.removeChild(mc);
               });
               mc.addEventListener("overEffect",function overEffect(param1:Event):void
               {
                  HeritagePanel(viewComponent.equipHeritage).clearTransfer();
               });
               mc.x = 104;
               mc.y = 152;
               HeritagePanel(viewComponent.equipHeritage).addChild(mc);
               mc.play();
               this.freshTransferCost();
               break;
            case NoticeConst.SC_STRENGTHEN_CD:
               equip = ItemManager.getInstance().getItemInstanceByID(notification.getBody().itemID) as Equipment;
               if(!this.checkNotice(equip,notification.getBody().isGold))
               {
                  return;
               }
               GuideManager.getInstance().nextStep(Step.STRENGTHEN);
               sendNotification(NoticeConst.CS_STRENGTHEN,notification.getBody());
               break;
            case NoticeConst.SC_TREASURE_STRENGTH:
               StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).setTreasureStrengthData(notification.getBody() as TreasureItem);
               if(this.selectHero != 0)
               {
                  sendNotification(NoticeConst.SC_ENCHASE);
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               }
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(notification.getBody() as Item,1);
               StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).updateElementNum(proxy.elementNum);
               break;
            case NoticeConst.SC_TREASURE_STRENGTH_INFO:
               StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).updateElementNum(proxy.elementNum);
               break;
            case NoticeConst.SC_STRENGTHEN_FASHION:
               StrengthenFashionPanel(viewComponent.fashionStrengthenPane).setData(notification.getBody().it as FashionDress);
               if(this.selectHero != 0)
               {
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               }
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(notification.getBody().it as FashionDress,2);
               break;
            case NoticeConst.SC_STRENGTHEN_PARTNERDRESS:
               StrengthenPartnerDressPanel(viewComponent.partnerDressPanel).setData(notification.getBody().it as PartnerDress);
               if(this.selectHero != 0)
               {
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               }
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(notification.getBody().it as PartnerDress,10);
               break;
            case NoticeConst.SC_FRUIT_MERGE:
               id = EquipPanel(viewComponent.equipPanel).slectHero;
               arr = notification.getBody() as Array;
               EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(id),StrengthenWindow(viewComponent).tab.selectedIndex,1,1);
               if(arr[2])
               {
                  EquipPanel(viewComponent.equipPanel).fruitBagMC.setBagData(null,0,arr[1]);
               }
               else
               {
                  EquipPanel(viewComponent.equipPanel).fruitBagMC.setBagData(null,1,arr[1]);
               }
               break;
            case NoticeConst.SC_ALL_FRUIT_MERGE:
               id = EquipPanel(viewComponent.equipPanel).slectHero;
               arr = notification.getBody() as Array;
               if(int(arr[0]) == 1)
               {
                  EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(id),StrengthenWindow(viewComponent).tab.selectedIndex,1);
                  if(arr[1])
                  {
                     EquipPanel(viewComponent.equipPanel).fruitBagMC.setBagData(MainData.getInstance().bagData.userBag,0,0,1);
                  }
                  else
                  {
                     EquipPanel(viewComponent.equipPanel).fruitBagMC.setBagData(MainData.getInstance().bagData.userBag,1,0,1);
                  }
               }
               else
               {
                  EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(id),StrengthenWindow(viewComponent).tab.selectedIndex);
                  EquipPanel(viewComponent.equipPanel).fruitBagMC.setBagData(MainData.getInstance().bagData.userBag);
               }
               break;
            case NoticeConst.SC_FRUIT_OPERATE:
               id = EquipPanel(viewComponent.equipPanel).slectHero;
               EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(id),StrengthenWindow(viewComponent).tab.selectedIndex);
               EquipPanel(viewComponent.equipPanel).fruitBagMC.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitSplitPanel(viewComponent.devilFruitSplitPanel).devilFruitSplitBagWin.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).devilFruitFusionPanel.setData(this.treeId);
               break;
            case NoticeConst.SC_GETFRUITHERITTIMES:
               this.heritFruitTimes = int(notification.getBody().count);
               StrengthenDevilFruitPanel(viewComponent.devilStrengthFruitPanel).setData(this.heritFruitTimes);
               break;
            case NoticeConst.SC_DEVILFRUITHERIT:
               ids = notification.getBody() as Array;
               i = 0;
               while(i < ids.length)
               {
                  fruit = ItemManager.getInstance().getItemInstanceByID(ids[i]) as DevilFruit;
                  EquipPanel(viewComponent.equipPanel).freshEquipInfo(fruit,5);
                  i++;
               }
               ++this.heritFruitTimes;
               StrengthenDevilFruitPanel(viewComponent.devilStrengthFruitPanel).setData(this.heritFruitTimes);
               mc = AssetManager.getMc("EquipTransferMC");
               mc.addEventListener("over",function overHandler(param1:Event):void
               {
                  mc.stop();
                  mc.parent && mc.parent.removeChild(mc);
               });
               mc.addEventListener("overEffect",function overEffect(param1:Event):void
               {
                  StrengthenDevilFruitPanel(viewComponent.devilStrengthFruitPanel).clearTransfer();
               });
               mc.x = 104;
               mc.y = 152;
               StrengthenDevilFruitPanel(viewComponent.devilStrengthFruitPanel).addChild(mc);
               mc.play();
               break;
            case NoticeConst.SC_OPENDAIMONAPPLEBYITEM:
               id = EquipPanel(viewComponent.equipPanel).slectHero;
               EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(id),StrengthenWindow(viewComponent).tab.selectedIndex);
               break;
            case NoticeConst.SC_APPLEFRUITFACTORY_GETINFO:
               id = int(notification.getBody());
               EquipPanel(viewComponent.equipPanel).fruitBagMC.setFruitNum(id);
               break;
            case NoticeConst.SC_APPLELEVELUPBYEXP:
               data = notification.getBody();
               id = EquipPanel(viewComponent.equipPanel).slectHero;
               EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(id),StrengthenWindow(viewComponent).tab.selectedIndex,0,0);
               EquipPanel(viewComponent.equipPanel).fruitBagMC.uodateFruitNum(data.cost_exp);
               EquipPanel(viewComponent.equipPanel).setSelectFruit();
               break;
            case NoticeConst.SC_COMPOSITIONFRUIT:
               DevilFruitComposition(viewComponent.devilFruitCompositionPanel).compositionUpWin.updateData();
               DevilFruitComposition(viewComponent.devilFruitCompositionPanel).compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
               win = new FruitCompsitionWin();
               PopUpCenter.addPopUp(FruitCompsitionWin.NAME,win,true,true,[notification.getBody()]);
               break;
            case NoticeConst.SC_GET_FRUIT_STRENTHNUM:
               StrengthenFruitPanel(viewComponent.fruitStrengthPane).setNum(notification.getBody());
               break;
            case NoticeConst.SC_STRENGTH_FRUIT:
               StrengthenFruitPanel(viewComponent.fruitStrengthPane).setNum(notification.getBody().num);
               StrengthenFruitPanel(viewComponent.fruitStrengthPane).setData(this.selectedEquip as DevilFruit,this.selectHero);
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(notification.getBody().obj as DevilFruit,7);
               break;
            case NoticeConst.SC_FUSIONDEVILFRUIT:
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitSplitPanel(viewComponent.devilFruitSplitPanel).devilFruitSplitBagWin.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).devilFruitFusionPanel.setData(int(notification.getBody()));
               DevilFruitSplitPanel(viewComponent.devilFruitSplitPanel).devilFruitReftUpSplitWin.showGetItemMC();
               break;
            case NoticeConst.SC_FUSIONDEVILFRUITSPLIT:
               DevilFruitSplitPanel(viewComponent.devilFruitSplitPanel).devilFruitSplitBagWin.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
               DevilFruitFusion(viewComponent.devilFruitFusionPanel).devilFruitFusionPanel.setData(this.treeId);
               DevilFruitSplitPanel(viewComponent.devilFruitSplitPanel).devilFruitReftUpSplitWin.clearInfo();
               DevilFruitSplitPanel(viewComponent.devilFruitSplitPanel).devilFruitReftUpSplitWin.showGetItemMC();
               break;
            case NoticeConst.SC_TREASURE_REBORN:
               StrengthenTreasureBornPanel(viewComponent.treasureBornPane).setTreasureStrengthData(notification.getBody() as TreasureItem);
               if(this.selectHero != 0)
               {
                  sendNotification(NoticeConst.SC_ENCHASE);
                  sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               }
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(notification.getBody() as Item,11);
               StrengthenTreasureBornPanel(viewComponent.treasureBornPane).updateElementNum((notification.getBody() as TreasureItem).rebornElementNum);
               break;
            default:
               throw new Error("not found [" + notification.getName() + "] option!");
         }
      }
      
      private function openSailBoatTab() : void
      {
         SailBoatEquip(viewComponent.boatEquipPane).addEventListener(SelectWeaponEvent.SELECT_WEAPON,this.selectBoatEquip_Handler);
         SailBoatStrengthenPanel(viewComponent.boatStrengthenPane).addEventListener(SelectWeaponEvent.SELECT_WEAPON,this.selectBoatEquip_Handler);
         SailBoatStrengthenPanel(viewComponent.boatStrengthenPane).addEventListener(SailBoatStrengthenPanel.BOAT_STRENGTHEN,this.boatStrengthenHandler);
      }
      
      private function refreshStrengthenState(param1:Object = null) : void
      {
         var _loc4_:int = 0;
         var _loc2_:StrengthenData = MainData.getInstance().strengthenData;
         var _loc3_:int = int(MainData.getInstance().userData.vip);
         if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step11))
         {
            _loc4_ = 100;
         }
         else
         {
            _loc4_ = int(_loc2_.reinforce_probability);
         }
         StrengthenShowInfoPanel(viewComponent.strengthenInfo).refreshStrengthenRate(_loc4_,_loc2_.is_max_probability,true,_loc2_.reinforce_direction);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         checkDataAvialable(this.showInfo);
      }
      
      private function closeHandler() : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         HeroPanel(viewComponent.heroPanel).clearSelectHero();
      }
      
      private function showInfo() : void
      {
         HeroPanel(viewComponent.heroPanel).setData(MainData.getInstance().groupData.list);
         EquipPanel(viewComponent.equipPanel).showRapidWayBtn(ModuleName.BLACKSMITH);
         this.freshTransferCost();
         this.freshSailBoatPanel();
         this.refreshStrengthenState();
         MainData.getInstance().strengthenCD.bindSetter("reinforce_time",this.changeCDHandler);
         MainData.getInstance().strengthenCD.bindSetter("reinforce_freeze",this.changeCDHandler);
         MainData.getInstance().strengthenData.bindSetter("reinforce_probability",this.refreshStrengthenState);
         GuideManager.getInstance().getRunningGuide(Step.STRENGTHEN,viewComponent);
         var _loc1_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step46));
         if(_loc1_)
         {
            StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).addEventListener(StrengthTreasureInfoPanel.TREASURE_STRENGTH,this.onTreasureStrengthHandler);
            StrengthTreasureInfoPanel(viewComponent.treasureStrenInfo).addEventListener(StrengthTreasureInfoPanel.TREASURE_STRENGTH_MORE,this.onTreasureStrengthHandler);
            sendNotification(NoticeConst.CS_TREASURE_STRENGTH_INFO);
            StrengthenTreasureBornPanel(viewComponent.treasureBornPane).addEventListener(StrengthenTreasureBornPanel.TREASURE_BORN,this.treasureBornHandler);
         }
         StrengthenWindow(viewComponent).updateTabPane(_loc1_);
         sendNotification(NoticeConst.CS_GETFRUITHERITTIMES);
      }
      
      private function freshTransferCost() : void
      {
         var _loc1_:int = int(MainData.getInstance().forgeTransferInfo.transfer_time);
         var _loc2_:int = int(MainData.getInstance().forgeTransferInfo.transfer_inc_gold);
         var _loc3_:int = int(MainData.getInstance().forgeTransferInfo.transfer_max_gold);
         var _loc4_:int = _loc1_ * _loc2_;
         HeritagePanel(viewComponent.equipHeritage).setData(_loc4_ > _loc3_ ? _loc3_ : _loc4_);
      }
      
      private function changeCDHandler(param1:Object) : void
      {
         var _loc2_:StrengthenState = MainData.getInstance().strengthenCD;
         var _loc3_:int = _loc2_.reinforce_time - TimeManager.getInstance().getTime() / 1000;
         if(_loc3_ <= 0 && Boolean(_loc2_.reinforce_freeze))
         {
            _loc2_.reinforce_freeze = 0;
            return;
         }
         StrengthenShowInfoPanel(viewComponent.strengthenInfo).refreshStrengthenCD(_loc2_.reinforce_time,_loc2_.reinforce_freeze);
      }
      
      private function freshSailBoatPanel() : void
      {
      }
      
      private function speedCD_Handler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_STRENGTHEN_CD);
      }
      
      private function strengthen_Handler(param1:DataEvent) : void
      {
         if(!this.checkNotice(this.selectedEquip as Equipment,int(param1.data)))
         {
            return;
         }
         if(MainData.getInstance().strengthenCD.reinforce_freeze)
         {
            sendNotification(NoticeConst.CS_STRENGTHEN_CD,{
               "itemID":this.selectedEquip.item_id,
               "isGold":param1.data
            });
            return;
         }
         GuideManager.getInstance().nextStep(Step.STRENGTHEN);
         sendNotification(NoticeConst.CS_STRENGTHEN,{
            "itemID":this.selectedEquip.item_id,
            "isGold":param1.data
         });
      }
      
      private function checkNotice(param1:Equipment, param2:int) : Boolean
      {
         var _loc3_:ConsumeGuildBelly = null;
         if(param1 == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.weizhuangbeiqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(param1.reinforce_level == Environment.max_reinforce_Lv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.64"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(MainData.getInstance().userData.belly_num < StrengthenManager.getStrengthenParams(param1).needBely)
         {
            _loc3_ = new ConsumeGuildBelly(Globalization.getString("Strengthen.60"));
            PopUpCenter.addPopUp(Guid.getUID(),_loc3_,true,true);
            return false;
         }
         if(MainData.getInstance().groupData.roleModle.level <= param1.reinforce_level)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.63"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(MainData.getInstance().userData.gold_num < param2)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.48"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         return true;
      }
      
      override protected function dataSource() : Array
      {
         var _loc1_:Array = [MainData.getInstance().groupData,MainData.getInstance().bagData,MainData.getInstance().userData,MainData.getInstance().strengthenData,MainData.getInstance().strengthenCD,MainData.getInstance().forgeTransferInfo];
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
         {
            _loc1_.push(MainData.getInstance().shipData);
         }
         return _loc1_;
      }
      
      private function treasureBornHandler(param1:Event) : void
      {
         if(this.selectedEquip == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.weizhuangbeiqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!(this.selectedEquip is TreasureItem))
         {
            return;
         }
         if(TreasureItem(this.selectedEquip).reinforce_level == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureReborn.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_TREASURE_REBORN,{"itemId":this.selectedEquip.item_id});
      }
      
      private function onTreasureStrengthHandler(param1:Event) : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         if(this.selectedEquip == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.weizhuangbeiqianghua,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!(this.selectedEquip is TreasureItem))
         {
            return;
         }
         var _loc2_:int = int(TreasureItem(this.selectedEquip).strengthLevelMax);
         if(TreasureItem(this.selectedEquip).reinforce_level >= _loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.97"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc3_:Array = TreasureItem(this.selectedEquip).strengthInfo;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         var _loc6_:int = _loc4_.elementNum;
         var _loc7_:int = 1;
         if(param1.type == StrengthTreasureInfoPanel.TREASURE_STRENGTH)
         {
            _loc5_ = int(_loc3_[1]);
         }
         else if(param1.type == StrengthTreasureInfoPanel.TREASURE_STRENGTH_MORE)
         {
            _loc8_ = int(TreasureItem(this.selectedEquip).reinforce_level);
            _loc7_ = _loc2_ - _loc8_ >= 10 ? 10 : int(_loc2_ - _loc8_);
            _loc9_ = (TreasureItem(this.selectedEquip).template as Template_Treasure).strengthProperty;
            _loc10_ = 1;
            while(_loc10_ <= _loc7_)
            {
               for each(_loc11_ in _loc9_)
               {
                  if(_loc8_ + _loc10_ <= int(_loc11_.split("|")[0]))
                  {
                     _loc5_ += int(_loc11_.split("|")[1]);
                     break;
                  }
               }
               _loc10_++;
            }
         }
         if(_loc5_ > _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.95"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_TREASURE_STRENGTH,{
            "itemId":this.selectedEquip.item_id,
            "num":_loc7_
         });
      }
   }
}

