package sailBoat.mvc.ui
{
   import flash.display.Sprite;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import sailBoat.mvc.mc.BoatInfoBoxMC;
   import sailBoat.mvc.mediator.SailBoatWinMediator;
   
   public class SailBoatWindow extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var disposeHandler:Function;
      
      public var mapUI:Sprite;
      
      public var boatInfoBoxMC:BoatInfoBoxMC;
      
      public var backTown:Button;
      
      public var btn_transform:Button;
      
      public function SailBoatWindow()
      {
         super();
         isLive = false;
         this.mapUI = new Sprite();
         addChild(this.mapUI);
         this.boatInfoBoxMC = new BoatInfoBoxMC();
         this.boatInfoBoxMC.y = 3;
         addChild(this.boatInfoBoxMC);
         this.backTown = new Button("",null,66,UIManager.getMultiUISkin("btn_back"));
         this.backTown.y = 3;
         addChild(this.backTown);
         this.btn_transform = new Button("",null,66,UIManager.getMultiUISkin("transform"));
         this.btn_transform.y = 3;
         addChild(this.btn_transform);
         this.initMediator();
         addEventListener(Event.ADDED_TO_STAGE,this.addStageHandler);
      }
      
      private function addStageHandler(param1:Event) : void
      {
         this.backTown.x = stage.stageWidth - 200;
         this.btn_transform.x = stage.stageWidth - 270;
         this.boatInfoBoxMC.x = stage.stageWidth - 164;
         stage.addEventListener(Event.RESIZE,this.resizeHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
      }
      
      private function removedHandler(param1:Event) : void
      {
         stage.removeEventListener(Event.RESIZE,this.resizeHandler);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
      }
      
      public function setData(param1:String, param2:int) : *
      {
         this.boatInfoBoxMC.lv_task.parent && this.boatInfoBoxMC.removeChild(this.boatInfoBoxMC.lv_task);
         this.boatInfoBoxMC.txt_boat.text = param1;
         this.boatInfoBoxMC.lv_task = UIManager.getUISkin("Lv" + param2);
         this.boatInfoBoxMC.lv_task.x = 80;
         this.boatInfoBoxMC.lv_task.y = 88;
         this.boatInfoBoxMC.addChild(this.boatInfoBoxMC.lv_task);
         this.boatInfoBoxMC.ship.loadShip(param2);
         this.boatInfoBoxMC.ship.play();
      }
      
      private function resizeHandler(param1:Event) : void
      {
         this.backTown.x = stage.stageWidth - 200;
         this.btn_transform.x = stage.stageWidth - 270;
         this.boatInfoBoxMC.x = stage.stageWidth - 164;
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new SailBoatWinMediator(this));
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler();
      }
      
      override public function dispose() : void
      {
         this.disposeHandler && this.disposeHandler();
         this.boatInfoBoxMC.ship.stop();
         AppFacade.instance.removeMediator(SailBoatWinMediator.NAME);
         super.dispose();
      }
   }
}

