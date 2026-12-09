package game.modules.world.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.modules.SailBoatCabinTabLib;
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import game.modules.world.view.CampShipInfoWindow;
   import game.modules.world.view.ChangeMessageWindow;
   import game.modules.world.view.PortShipScene;
   import game.modules.world.view.tips.MobilityTipsWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   
   public class CampShipInfoWindowMediator extends Mediator
   {
      
      public static const NAME:String = "CampShipInfoWindowMediator";
      
      public var _view:CampShipInfoWindow;
      
      public function CampShipInfoWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = this.viewComponent as CampShipInfoWindow;
         this._view.btnMail.addEventListener(MouseEvent.CLICK,this.clickBtnMail);
         this._view.btnConquer.addEventListener(MouseEvent.CLICK,this.clickBtnConquer);
         this._view.btnOrder.addEventListener(MouseEvent.CLICK,this.clickbtnOrder);
         this._view.btnAttack.addEventListener(MouseEvent.CLICK,this.clickbtnAttack);
         this._view.btnGoShip.addEventListener(MouseEvent.CLICK,this.clickbtnGoShip);
         this._view.btnChild.addEventListener(MouseEvent.CLICK,this.clickbtnChild);
         this._view.btnChange.addEventListener(MouseEvent.CLICK,this.clickbtnChangeMsg);
         this._view.timers.addEventListener(CountTimer.EVENT_TIMER,this.timerEvent);
         this._view.timers.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.timerComplete);
      }
      
      private function timerCompleteEvent(param1:Event) : void
      {
         this._view.lblSaveState.contentText = Globalization.getString("Globalization.220");
         this._view.isSaveTime = false;
      }
      
      private function timerEvent(param1:Event) : void
      {
         this._view.lblSaveState.contentText = this._view.timers.nextTimeFormat;
      }
      
      private function timerComplete(param1:Event) : void
      {
         this._view.isSaveTime = false;
         this._view.lblSaveState.contentText = Globalization.getString("Globalization.254");
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_USER_UPDATEMSG];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_USER_UPDATEMSG:
               this._view.updateMsg(param1.getBody().toString());
         }
      }
      
      private function clickBtnMail(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SEND_MAIL,this._view.data.user.uname);
         this._view.data.user.uid;
      }
      
      private function clickBtnConquer(param1:Event) : void
      {
         var uid:int = 0;
         var event:Event = param1;
         uid = this._view.getCurUid();
         var msg:String = null;
         if(MainData.getInstance().userData.curSeaPort != PortShipScene.portId)
         {
            msg = Globalization.getString("Globalization.222");
         }
         if(msg)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
         }
         else
         {
            PopUpCenter.confirmWin(Globalization.getString("Gl.89"),function():void
            {
               sendNotification(NoticeConst.CS_VASSAL_CONQUER,uid);
            },null,0,true);
         }
      }
      
      private function clickBtnLearn(param1:Event) : void
      {
      }
      
      private function clickbtnOrder(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_OrderWindow,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = {
            "name":this._view.data.user.uname,
            "uid":this._view.getCurUid()
         };
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function clickbtnAttack(param1:Event) : void
      {
         var result:Number;
         var msg:String = null;
         var event:Event = param1;
         var startAttack:Function = function():void
         {
            PopUpCenter.confirmWin(Globalization.getString("Gl.91"),function():void
            {
               sendNotification(NoticeConst.CS_PORT_ATTACK,_view.getCurUid());
               _view.close();
            },null,0,true);
         };
         var proxy:ConquerVassalProxy = ConquerVassalProxy(facade.retrieveProxy(ConquerVassalProxy.NAME));
         if(MainData.getInstance().userData.cur_execution < Environment.conquerNeedMovement && !MainData.getInstance().userData.attack_execution)
         {
            PopUpCenter.addPopUp(Guid.getUID(),new MobilityTipsWindow(),true,true);
            this._view.close();
            return;
         }
         if(!proxy.formationHeroHasEnoughBloodPackage())
         {
            msg = Globalization.getString("Globalization.225");
            sendNotification(NoticeConst.BLOOD_OVER);
         }
         else if(this._view.isSaveTime)
         {
            msg = Globalization.getString("Globalization.226");
         }
         else if(!MainData.getInstance().ownFormationsData.curFormationHasHero())
         {
            msg = Globalization.getString("Globalization.227");
         }
         if(msg)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
            return;
         }
         result = (20 + int(this._view.data["user"].akt_value / 5) + this._view.data["user"].level - MainData.getInstance().groupData.roleModle.level) * (1 - 0.5);
         if(result <= 0)
         {
            PopUpCenter.confirmWin(Globalization.getString("Gl.90"),function():void
            {
               startAttack();
            },null,0,true);
         }
         else
         {
            startAttack();
         }
      }
      
      private function clickbtnGoShip(param1:Event) : void
      {
         GameScene.enterScene(GameScene.SAILBOAT);
      }
      
      private function clickbtnChild(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open);
         _loc2_.data = SailBoatCabinTabLib.TAB_VASSAL;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function clickbtnChangeMsg(param1:MouseEvent) : void
      {
         var _loc2_:ChangeMessageWindow = new ChangeMessageWindow();
         PopUpCenter.addPopUp(Guid.getUID(),_loc2_,true,true,this._view.getMsg());
      }
   }
}

