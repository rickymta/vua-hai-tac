package spirit.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritModuleRewardLookWin;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import spirit.command.SpiritRoomCommand;
   import spirit.proxy.SpiritRoomProxy;
   import spirit.view.SpiritDepotPetInfoPane;
   import spirit.view.SpiritPetListPane;
   import spirit.view.SpiritRoomWin;
   import util.Globalization;
   
   public class SpiritRoomMediator extends PirateMediator
   {
      
      public static const NAME:String = "SpiritRoomMediator";
      
      private var selectedPetId:int;
      
      private var curPageNum:int = 1;
      
      public function SpiritRoomMediator(param1:Object = null)
      {
         super(NAME,param1);
         SpiritRoomWin(param1).showHander = this.showHandler;
         SpiritRoomWin(param1).closeHander = this.closeHandler;
         SpiritDepotPetInfoPane(param1.petInfo).addEventListener(SpiritDepotPetInfoPane.SELL_PET,this.sellPet_Handler);
         SpiritDepotPetInfoPane(param1.petInfo).addEventListener(SpiritDepotPetInfoPane.GETOUT_PET,this.getOutPet_Handler);
         SpiritDepotPetInfoPane(param1.petInfo).addEventListener(SpiritDepotPetInfoPane.LOOKAWARD,this.lookAwardHandler);
         SpiritPetListPane(param1.petList).addEventListener(SpiritPetListPane.SELECTED_PET,this.selectedPet_Handler);
         SpiritPetListPane(param1.petList).addEventListener(SpiritPetListPane.OPEN_DEPOT_SLOT,this.openPetDepotSlot_Handler);
      }
      
      private function lookAwardHandler(param1:Event) : void
      {
         var _loc2_:SpiritDepotPetInfoPane = param1.currentTarget as SpiritDepotPetInfoPane;
         var _loc3_:String = _loc2_.paneMC.curSpiritTid;
         var _loc4_:SpiritModuleRewardLookWin = new SpiritModuleRewardLookWin(_loc3_);
         PopUpCenter.addPopUp(SpiritModuleRewardLookWin.NAME,_loc4_,true,true);
      }
      
      private function getOutPet_Handler(param1:Event) : void
      {
         if(this.selectedPetId == 0)
         {
            return;
         }
         var _loc2_:SpiritRoomProxy = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         if(_loc2_.getCurSlots() <= _loc2_.getTakePetList().length)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_SPIRITE_TOINFOREST,this.selectedPetId);
      }
      
      private function openPetDepotSlot_Handler(param1:Event) : void
      {
         var openNum:int;
         var needGold:int = 0;
         var okHandler:Function = null;
         var event:Event = param1;
         okHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("petSys.64"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_OPENSPIRIT_CAVES_HOLES);
         };
         var proxy:SpiritRoomProxy = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         if(proxy.getMaxDepotSlots() <= proxy.getCurDepotSlots())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("petSys.61"),proxy.getMaxDepotSlots()),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         openNum = MainData.getInstance().spiritGroupData.cave_slots + 1;
         needGold = proxy.getOpenDepotSlotNeedGold();
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_OPENDEPOTSLOT_PET))
         {
            okHandler();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.18"),openNum,needGold),okHandler,null,0,true);
      }
      
      private function selectedPet_Handler(param1:DataEvent) : void
      {
         this.selectedPetId = int(param1.data);
         var _loc2_:SpiritData = MainData.getInstance().spiritGroupData.getPetDataByPetID(this.selectedPetId.toString());
         SpiritDepotPetInfoPane(viewComponent.petInfo).setData(_loc2_);
      }
      
      private function sellPet_Handler(param1:Event) : void
      {
         var petTid:String;
         var awardItemArr:Array;
         var petDt:SpiritData = null;
         var tipsArr:Array = null;
         var t:int = 0;
         var str:String = null;
         var m:int = 0;
         var lastStr:String = null;
         var curItemId:int = 0;
         var curItemNum:int = 0;
         var itema:IBasicInterface = null;
         var itemName:String = null;
         var itemColor:Number = NaN;
         var curColor:String = null;
         var event:Event = param1;
         if(this.selectedPetId == 0)
         {
            return;
         }
         petDt = MainData.getInstance().spiritGroupData.getPetDataByPetID(this.selectedPetId.toString());
         petTid = petDt.tid;
         awardItemArr = String(XmlManager.geniusXml.children().(@id == petTid).attribute("release_Value")).split(",");
         tipsArr = [];
         t = 0;
         while(t < awardItemArr.length)
         {
            tipsArr.push(String(awardItemArr[t]).split("|"));
            t++;
         }
         str = "";
         m = 0;
         while(m < tipsArr.length)
         {
            curItemId = int(tipsArr[m][0]);
            curItemNum = int(tipsArr[m][1]);
            itema = ItemManager.getInstance().getItemTemplate(String(curItemId));
            itemName = itema.name;
            itemColor = Number(ItemQualityInfo.getQualityColor(itema.quality));
            curColor = MessageReceive.parseColor(itemColor);
            if(m == 0)
            {
               str += StringUtil.substitute(Globalization.getString("spirit.4"),curColor,itemName,curItemNum);
            }
            else
            {
               str += "," + StringUtil.substitute(Globalization.getString("spirit.4"),curColor,itemName,curItemNum);
            }
            m++;
         }
         if(tipsArr.length > MainData.getInstance().bagData.userBag.getLastGridsNum())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         lastStr = StringUtil.substitute(Globalization.getString("spirit.5"),petDt.name,str);
         PopUpCenter.confirmWin(lastStr,this.confirmSellPet_Handler,null,0,true);
      }
      
      private function confirmSellPet_Handler() : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_FREE,this.selectedPetId);
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_REFRESH_INFO_SPIRIT);
      }
      
      private function showPetDepotData() : void
      {
         var _loc1_:SpiritRoomProxy = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         SpiritPetListPane(viewComponent.petList).setData(_loc1_.getDepotPetList(),_loc1_.getCurDepotSlots());
      }
      
      private function delPet_Handler(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         SpiritPetListPane(viewComponent.petList).selectedPet = "0";
         var _loc2_:SpiritRoomProxy = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         SpiritPetListPane(viewComponent.petList).freshCurrentPage(_loc2_.getMaxSlots(),_loc2_.getCurSlots());
         SpiritDepotPetInfoPane(viewComponent.petInfo).clearInfo();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().petGroupData,MainData.getInstance().userData,MainData.getInstance().shipData,MainData.getInstance().bagData];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_REFRESH_INFO_SPIRIT,SpiritRoomCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_SPIRIT_FREE,SpiritRoomCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_SPIRITE_TOINFOREST,SpiritRoomCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_OPENSPIRIT_CAVES_HOLES,SpiritRoomCommand);
         AppFacade.instance.registerProxy(new SpiritRoomProxy());
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeProxy(SpiritRoomProxy.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_SPIRITE_TOINFOREST);
         AppFacade.instance.removeCommand(NoticeConst.CS_OPENSPIRIT_CAVES_HOLES);
         AppFacade.instance.removeCommand(NoticeConst.CS_SPIRIT_FREE);
         AppFacade.instance.removeCommand(NoticeConst.CS_REFRESH_INFO_SPIRIT);
      }
      
      private function closeHandler() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_OPENSPIRIT_CAVES_HOLES,NoticeConst.SC_SPIRIT_FREE,NoticeConst.SC_SPIRITE_TOINFOREST,NoticeConst.SC_REFRESH_INFO_SPIRIT,NoticeConst.TO_STAY_THISPAGE_SPIRIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SpiritRoomProxy = null;
         var _loc3_:int = 0;
         var _loc4_:SpiritData = null;
         var _loc5_:Array = null;
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc8_:SpiritData = null;
         var _loc9_:Array = null;
         _loc2_ = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_OPENSPIRIT_CAVES_HOLES:
               SpiritPetListPane(viewComponent.petList).setData(_loc2_.getDepotPetList(),_loc2_.getCurDepotSlots(),this.curPageNum);
               break;
            case NoticeConst.SC_SPIRIT_FREE:
               _loc3_ = int(param1.getBody());
               _loc4_ = MainData.getInstance().spiritGroupData.getPetDataByPetID(String(_loc3_));
               MainData.getInstance().spiritGroupData.removeSpirit(_loc4_);
               if(this.selectedPetId == int(_loc3_))
               {
                  this.selectedPetId = 0;
                  SpiritPetListPane(viewComponent.petList).selectedPet = "0";
               }
               SpiritDepotPetInfoPane(viewComponent.petInfo).clearInfo();
               _loc5_ = _loc2_.getDepotPetList();
               SpiritPetListPane(viewComponent.petList).setData(_loc5_,_loc2_.getCurDepotSlots());
               break;
            case NoticeConst.SC_SPIRITE_TOINFOREST:
               _loc6_ = param1.getBody();
               _loc7_ = String(_loc6_.uid);
               _loc8_ = MainData.getInstance().spiritGroupData.getPetDataByPetID(String(_loc7_));
               if(this.selectedPetId == int(_loc7_))
               {
                  this.selectedPetId = 0;
                  SpiritPetListPane(viewComponent.petList).selectedPet = "0";
               }
               SpiritDepotPetInfoPane(viewComponent.petInfo).clearInfo();
               _loc9_ = _loc2_.getDepotPetList();
               SpiritPetListPane(viewComponent.petList).setData(_loc9_,_loc2_.getCurDepotSlots());
               break;
            case NoticeConst.SC_REFRESH_INFO_SPIRIT:
               this.showPetDepotData();
               break;
            case NoticeConst.TO_STAY_THISPAGE_SPIRIT:
               this.curPageNum = int(param1.getBody());
         }
      }
   }
}

