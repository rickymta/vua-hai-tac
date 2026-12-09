package game.modules.mainUI.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import game.manager.AssetManager;
   import game.modules.mainUI.mediator.TopCapabilityMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class TopCapabilityModule extends UISprite implements IModulePart
   {
      
      public var worldBtn:DisplayObject;
      
      public var portBtn:DisplayObject;
      
      public var resourceBtn:DisplayObject;
      
      public var setUpBtn:DisplayObject;
      
      public var mailBtn:DisplayObject;
      
      public var hideBtn:DisplayObject;
      
      public var showBtn:DisplayObject;
      
      public var shipBtn:DisplayObject;
      
      public var showHandler:Function;
      
      public var txtTitle:TextField;
      
      public var mcShowShip:MovieClip;
      
      public var mcNewMail:MovieClip;
      
      public function TopCapabilityModule()
      {
         super();
         this.isLive = false;
         this.init();
         this.initMediator();
      }
      
      public function updatePos() : void
      {
         this.x = Core.stgW - 140;
         this.y = 16;
      }
      
      public function init() : void
      {
         var _loc1_:MovieClip = AssetManager.getMc("MC_MainTitleInfo");
         addChild(_loc1_);
         this.txtTitle = _loc1_["txtTitle"];
         this.worldBtn = _loc1_["btnWorld"];
         this.portBtn = _loc1_["btnPort"];
         this.resourceBtn = _loc1_["btnRes"];
         this.showBtn = _loc1_["btnShow"];
         this.hideBtn = _loc1_["btnHide"];
         this.setUpBtn = _loc1_["btnHelp"];
         this.mailBtn = _loc1_["btnMail"];
         this.shipBtn = _loc1_["btnShip"];
         this.mcShowShip = _loc1_["shipShow"];
         this.mcShowShip.visible = false;
         this.mcShowShip.stop();
         this.mcNewMail = _loc1_["newMail"];
         this.mcNewMail.visible = false;
         this.mcNewMail.stop();
         this.mcNewMail.mouseChildren = false;
         this.mcNewMail.mouseEnabled = false;
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new TopCapabilityMediator(TopCapabilityMediator.NAME,this));
      }
      
      private function removeMediator() : void
      {
         AppFacade.instance.removeMediator(TopCapabilityMediator.NAME);
      }
      
      override public function dispose() : void
      {
         CountList.ins.hide();
         this.removeMediator();
         super.dispose();
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
      }
   }
}

