package gildEquip.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.BaseEvent;
   import game.items.framework.interfaces.*;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import gildEquip.command.EquipGildCommand;
   import gildEquip.command.EquipGildProxy;
   import gildEquip.view.EquipGildInfoPane;
   import gildEquip.view.EquipPanel;
   import gildEquip.view.GildEquipWin;
   import gildEquip.view.HeroPanel;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GildEquipMediator extends PirateMediator
   {
      
      public static const NAME:String = "gildEquip.mediator.GildEquipMediator";
      
      public var selectHero:int;
      
      private var selectedEquip:Equipment;
      
      private var cost:XML;
      
      public function GildEquipMediator(param1:Object = null)
      {
         super(NAME,param1);
         GildEquipWin(param1).showHander = this.showHandler;
         HeroPanel(param1.heroPanel).addEventListener(DataEvent.DATA,this.selectHero_Handler);
         EquipPanel(param1.equipPanel).addEventListener("selectWeapon",this.selectWeapon_Handler);
         EquipPanel(param1.equipPanel).addEventListener(EquipPanel.OPENBAGDATA,this.showBagData);
         EquipGildInfoPane(param1.gildPanel).addEventListener("equipGild",this.gildHandler);
      }
      
      private function gildHandler(param1:BaseEvent) : void
      {
         var _loc2_:Equipment = param1.data as Equipment;
         var _loc3_:int = int(IEquipmentInterface(_loc2_.template).gildingId);
         var _loc4_:Array = String(this.cost.@needItem).split("|");
         var _loc5_:Array = String(this.cost.attribute("lv_num_" + int(_loc2_.gildlevel + 1))).split("|");
         var _loc6_:int = int(this.cost.attribute("lv_belly_" + int(_loc2_.gildlevel + 1)));
         if(MainData.getInstance().userData.belly_num < _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gild.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(_loc5_[_loc7_] > 0)
            {
               if(MainData.getInstance().bagData.userBag.numItems(_loc4_[_loc7_]) < _loc5_[_loc7_])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("gild.5"),MessageReceive.getItemColorName(_loc4_[_loc7_])),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
            _loc7_++;
         }
         sendNotification(NoticeConst.CS_EQUIPGILD,_loc2_.item_id);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_EQUIPGILD,EquipGildCommand);
         facade.registerProxy(new EquipGildProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_EQUIPGILD);
         facade.removeProxy(EquipGildProxy.NAME);
         this.selectedEquip = null;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_EQUIPGILD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_EQUIPGILD:
               EquipGildInfoPane(viewComponent.gildPanel).clearInfo();
               if(this.selectedEquip.gildlevel >= IEquipmentInterface(this.selectedEquip.template).maxGildingLv)
               {
                  return;
               }
               this.selectedEquip.gildlevel += 1;
               this.selectHero != 0 && sendNotification(NoticeConst.SC_STRENGTH_REFRESH_POWER,this.selectHero);
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - this.cost.attribute("lv_belly_" + this.selectedEquip.gildlevel);
               EquipPanel(viewComponent.equipPanel).freshEquipInfo(this.selectedEquip);
               EquipGildInfoPane(viewComponent.gildPanel).setData(this.selectedEquip as Equipment,this.cost);
         }
      }
      
      private function selectWeapon_Handler(param1:BaseEvent) : void
      {
         var event:BaseEvent = param1;
         var equip:Equipment = event.data as Equipment;
         if(equip.gildlevel >= IEquipmentInterface(equip.template).maxGildingLv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gild.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         this.selectedEquip = equip;
         this.cost = XmlManager.getXml("equipGildCost").children().(@id == IEquipmentInterface(equip.template).gildingId)[0];
         EquipGildInfoPane(viewComponent.gildPanel).setData(this.selectedEquip as Equipment,this.cost);
      }
      
      private function selectHero_Handler(param1:DataEvent) : void
      {
         this.selectHero = int(param1.data);
         this.selectedEquip = null;
         EquipGildInfoPane(viewComponent.gildPanel).clearInfo();
         EquipPanel(viewComponent.equipPanel).setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.data)));
      }
      
      private function showBagData(param1:Event) : void
      {
         var event:Event = param1;
         this.selectHero = 0;
         this.selectedEquip = null;
         HeroPanel(viewComponent.heroPanel).clearSelectHero();
         EquipGildInfoPane(viewComponent.gildPanel).clearInfo();
         EquipPanel(viewComponent.equipPanel).setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
         {
            return param1.template is IEquipmentInterface && Boolean(IEquipmentInterface(param1.template).canGilding);
         }));
      }
      
      private function showHandler(param1:Object) : void
      {
         HeroPanel(viewComponent.heroPanel).setData(MainData.getInstance().groupData.list);
      }
   }
}

