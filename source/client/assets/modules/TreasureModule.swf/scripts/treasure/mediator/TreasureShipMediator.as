package treasure.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.elves.manager.ElvesManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import treasure.command.TreasureShipCommand;
   import treasure.proxy.TreasureProxy;
   import treasure.ui.ExplainTreasure;
   import treasure.ui.TreasureShip;
   import util.Globalization;
   
   public class TreasureShipMediator extends PirateMediator
   {
      
      public static const NAME:String = "TreasureShipMediator";
      
      public function TreasureShipMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().hurtShip.addEventListener(MouseEvent.CLICK,this.onHurtShip);
         this.getView().explain.addEventListener(MouseEvent.CLICK,this.onExplain);
         this.getView().stopShip.addEventListener(MouseEvent.CLICK,this.onStopShip);
      }
      
      private function onStopShip(param1:MouseEvent) : void
      {
         this.getView().hurtShip.visible = true;
         this.getView().findCap.enabled = true;
         this.getView().findCloak.enabled = true;
         this.getView().stopShip.visible = false;
         sendNotification(NoticeConst.CS_TREASURESTOPSHIP);
      }
      
      private function onExplain(param1:MouseEvent) : void
      {
         var _loc2_:ExplainTreasure = new ExplainTreasure();
         PopUpCenter.addPopUp(ExplainTreasure.NAME,_loc2_,true,true);
      }
      
      private function onHurtShip(param1:MouseEvent) : void
      {
         var _loc2_:Number = 1;
         _loc2_ = this.getView().findCap.isCheck ? 1 : 2;
         var _loc3_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc4_:int = _loc3_.myTreasureModel.residueHuntTimes;
         if(ElvesManager.getInstance().isOpenTreasure())
         {
            if(_loc3_.myTreasureModel.isReturn)
            {
               if(_loc4_ > 0)
               {
                  this.getView().hurtShip.visible = false;
                  this.getView().stopShip.visible = true;
                  sendNotification(NoticeConst.CS_TREASURESHIP,{
                     "id":_loc2_,
                     "uid":MainData.getInstance().userData.uid
                  });
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TreasureShip,ModuleParams.act_Close,null,true,true));
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("treasureShip.1")});
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TreasureShip,ModuleParams.act_Close,null,true,true));
               }
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("treasureShip.3")});
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TreasureShip,ModuleParams.act_Close,null,true,true));
               sendNotification(NoticeConst.CS_TREASURESHIP,{
                  "uid":MainData.getInstance().userData.uid,
                  "id":_loc2_
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("treasureShip.2")});
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade(this.facade).registerMultiCommand(TreasureShipCommand,NoticeConst.CS_TREASURESHIP,NoticeConst.CS_TREASURESTOPSHIP);
      }
      
      override public function onRemove() : void
      {
         AppFacade(this.facade).removeMultiCommand(TreasureShipCommand,NoticeConst.CS_TREASURESHIP,NoticeConst.CS_TREASURESTOPSHIP);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TREASURE_SHIP_INFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_TREASURE_SHIP_INFO:
               if(_loc2_.status == "stop")
               {
                  this.getView().hurtShip.visible = true;
                  this.getView().findCap.enabled = true;
                  this.getView().findCloak.enabled = true;
                  this.getView().stopShip.visible = false;
               }
               else
               {
                  this.getView().hurtShip.visible = false;
                  this.getView().findCap.enabled = false;
                  this.getView().findCloak.enabled = false;
                  this.getView().stopShip.visible = true;
               }
               if(_loc2_.canChange == 1)
               {
                  if(_loc2_.trea_type == 1)
                  {
                     this.getView().findCap.isCheck = true;
                     this.getView().findCloak.isCheck = false;
                  }
                  else
                  {
                     this.getView().findCap.isCheck = false;
                     this.getView().findCloak.isCheck = true;
                  }
               }
               else if(_loc2_.trea_type == 1)
               {
                  this.getView().findCap.isCheck = true;
                  this.getView().findCloak.isCheck = false;
                  this.getView().findCloak.enabled = false;
               }
               else
               {
                  this.getView().findCap.isCheck = false;
                  this.getView().findCloak.isCheck = true;
                  this.getView().findCap.enabled = false;
               }
         }
      }
      
      private function getView() : TreasureShip
      {
         return this.viewComponent as TreasureShip;
      }
   }
}

