package pet.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.pet.PetData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetListCommand;
   import pet.mvc.proxy.PetDataProxy;
   import pet.mvc.view.PetDepotWin;
   import pet.mvc.view.depot.DepotPetInfoPane;
   import pet.mvc.view.depot.PetListPane;
   import pet.mvc.view.depot.PetQualityInfoPane;
   import util.Globalization;
   
   public class PetDepotWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "PetTrainingWinMediator";
      
      private var selectedPetId:int;
      
      public function PetDepotWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         PetDepotWin(param1).showHander = this.showHandler;
         PetDepotWin(param1).closeHander = this.closeHandler;
         DepotPetInfoPane(param1.petInfo).addEventListener(DepotPetInfoPane.SELL_PET,this.sellPet_Handler);
         DepotPetInfoPane(param1.petInfo).addEventListener(DepotPetInfoPane.GETOUT_PET,this.getOutPet_Handler);
         DepotPetInfoPane(param1.petInfo).addEventListener(DepotPetInfoPane.CHANGEEGG_PET,this.changeEgg_Handler);
         PetListPane(param1.petList).addEventListener(PetListPane.SELECTED_PET,this.selectedPet_Handler);
         PetListPane(param1.petList).addEventListener(PetListPane.OPEN_DEPOT_SLOT,this.openPetDepotSlot_Handler);
      }
      
      private function changeEgg_Handler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_PET_CHANGEEGG,this.selectedPetId);
      }
      
      private function getOutPet_Handler(param1:Event) : void
      {
         if(this.selectedPetId == 0)
         {
            return;
         }
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         if(_loc2_.getCurSlots() <= _loc2_.getTakePetList().length)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_PET_GETOUTDEPOT,this.selectedPetId);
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
            sendNotification(NoticeConst.CS_PET_OPENWAREHOUSESLOT);
         };
         var proxy:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         if(proxy.getMaxDepotSlots() <= proxy.getCurDepotSlots())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("petSys.61"),proxy.getMaxDepotSlots()),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         openNum = MainData.getInstance().petGroupData.warehouse_slots + 1;
         needGold = proxy.getOpenDepotSlotNeedGold();
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_OPENDEPOTSLOT_PET))
         {
            okHandler();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("petSys.62"),openNum,needGold),okHandler,null,0,true);
      }
      
      private function selectedPet_Handler(param1:DataEvent) : void
      {
         this.selectedPetId = int(param1.data);
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         DepotPetInfoPane(viewComponent.petInfo).setData(_loc2_);
         PetQualityInfoPane(viewComponent.petQualityInfo).setData(_loc2_);
      }
      
      private function sellPet_Handler(param1:Event) : void
      {
         if(this.selectedPetId == 0)
         {
            return;
         }
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.53"),_loc2_.name,_loc2_.base_sellValue),this.confirmSellPet_Handler,null,0,true);
      }
      
      private function confirmSellPet_Handler() : void
      {
         sendNotification(NoticeConst.CS_PET_SELLPET,this.selectedPetId);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.showPetDepotData);
      }
      
      private function showPetDepotData() : void
      {
         var _loc1_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         PetListPane(viewComponent.petList).setData(_loc1_.getDepotPetList(),_loc1_.getCurDepotSlots());
      }
      
      private function delPet_Handler(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         PetListPane(viewComponent.petList).selectedPet = "0";
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         PetListPane(viewComponent.petList).freshCurrentPage(_loc2_.getMaxSlots(),_loc2_.getCurSlots());
         DepotPetInfoPane(viewComponent.petInfo).clearInfo();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().petGroupData,MainData.getInstance().userData,MainData.getInstance().shipData,MainData.getInstance().bagData];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_PET_SELLPET,PetListCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PET_GETOUTDEPOT,PetListCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PET_OPENWAREHOUSESLOT,PetListCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CS_PET_SELLPET);
         AppFacade.instance.removeCommand(NoticeConst.CS_PET_OPENWAREHOUSESLOT);
         AppFacade.instance.removeCommand(NoticeConst.CS_PET_GETOUTDEPOT);
      }
      
      private function closeHandler() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_ADDTO_TRAININGLIST,NoticeConst.SC_PET_OPENWAREHOUSESLOT,NoticeConst.SC_PET_PUTINDEPOT,NoticeConst.SC_PET_GETOUTDEPOT,NoticeConst.SC_PET_SELLPET];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:PetDataProxy = null;
         var _loc4_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_PET_GETOUTDEPOT:
            case NoticeConst.SC_PET_SELLPET:
               _loc2_ = param1.getBody() as PetData;
               if(this.selectedPetId == int(_loc2_.id))
               {
                  this.selectedPetId = 0;
                  PetListPane(viewComponent.petList).selectedPet = "0";
               }
               DepotPetInfoPane(viewComponent.petInfo).clearInfo();
               PetQualityInfoPane(viewComponent.petQualityInfo).clearInfo();
               _loc3_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               _loc4_ = _loc3_.getDepotPetList();
               PetListPane(viewComponent.petList).setData(_loc4_,_loc3_.getCurDepotSlots());
               break;
            case NoticeConst.SC_PET_PUTINDEPOT:
            case NoticeConst.SC_PET_OPENWAREHOUSESLOT:
               _loc3_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               _loc4_ = _loc3_.getDepotPetList();
               PetListPane(viewComponent.petList).freshCurrentPage(_loc3_.getCurDepotSlots(),_loc4_.length,_loc4_);
         }
      }
   }
}

