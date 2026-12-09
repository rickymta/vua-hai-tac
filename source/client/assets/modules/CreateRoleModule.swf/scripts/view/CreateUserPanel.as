package view
{
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import game.Environment;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.ui.uiloader.UIloader;
   import mediator.CreateUserMediator;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class CreateUserPanel extends UISprite implements IModulePart
   {
      
      public static const ENTER_GAME:String = "enterGame";
      
      public static const GET_RANDOMNAME:String = "getRandomName";
      
      public static const CHANGE_ROLE:String = "changeRole";
      
      public var mc:CreateUserMC;
      
      public var bg:UISkin;
      
      public var showHandler:Function;
      
      private var selectRole:int;
      
      private var _uiLoader:UIloader;
      
      public function CreateUserPanel()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.bg = UIManager.getUISkin("createRole_bg");
         addChild(this.bg);
         this.mc = new CreateUserMC();
         addChild(this.mc);
         this.mc.btn_enterGame.addEventListener(MouseEvent.CLICK,this.enterGameHandler);
         this.mc.btn_random.addEventListener(MouseEvent.CLICK,this.getRandomNameHandler);
         this.mc.btn_musician.addEventListener(MouseEvent.CLICK,this.selectRoleHandler);
         this.mc.btn_sailor.addEventListener(MouseEvent.CLICK,this.selectRoleHandler);
         this.mc.btn_sniper.addEventListener(MouseEvent.CLICK,this.selectRoleHandler);
         this.mc.btn_soldier.addEventListener(MouseEvent.CLICK,this.selectRoleHandler);
         this.mc.btn_summoner.addEventListener(MouseEvent.CLICK,this.selectRoleHandler);
         this.mc.btn_swordsman.addEventListener(MouseEvent.CLICK,this.selectRoleHandler);
         this.mc.txt_input.addEventListener(KeyboardEvent.KEY_DOWN,this.keyHandler);
         this.mc.txt_input.addEventListener(KeyboardEvent.KEY_UP,this.keyHandler);
         AppFacade.instance.registerMediator(new CreateUserMediator(this));
         this.mc.visible = false;
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         addEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         var _loc2_:Number = this.bg.width - Core.stgW;
         var _loc3_:Number = this.bg.height - Core.stgH;
         startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_UP,this.downHandler);
         addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         stopDrag();
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         this.resize();
      }
      
      public function resize() : void
      {
         this.mc.y = Core.stgH - this.mc.height - 46;
         this.bg.y = Core.stgH - this.bg.height;
      }
      
      private function keyHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function getRandomNameHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(GET_RANDOMNAME,false,false,this.selectRole.toString()));
      }
      
      private function selectRoleHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this.selectRole == int(param1.currentTarget.name))
         {
            return;
         }
         this.selectRole = int(param1.currentTarget.name);
         this.mc.swapChildrenAt(this.mc.numChildren - 1,this.mc.getChildIndex(param1.currentTarget as DisplayObject));
         dispatchEvent(new DataEvent(CHANGE_ROLE,false,false,this.selectRole.toString()));
      }
      
      private function tweenOverHandler(param1:DisplayObject) : void
      {
         param1.parent && param1.parent.removeChild(param1);
      }
      
      private function enterGameHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new BaseEvent(ENTER_GAME,{
            "rname":this.mc.txt_input.text,
            "rid":this.selectRole
         }));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CreateUserMediator.NAME);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
         if(Environment.loadingParams.hasOwnProperty("attentionUrl"))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Attention,ModuleParams.act_Open));
         }
      }
      
      public function close() : void
      {
         if(Environment.loadingParams.hasOwnProperty("attentionUrl"))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Attention,ModuleParams.act_Close));
         }
      }
   }
}

