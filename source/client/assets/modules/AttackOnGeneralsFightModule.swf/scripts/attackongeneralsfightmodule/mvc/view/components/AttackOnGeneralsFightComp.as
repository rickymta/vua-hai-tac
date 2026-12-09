package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.controller.ModelPrepPathsCommand;
   import attackongeneralsfightmodule.mvc.controller.ModelRoleDeleteCommand;
   import attackongeneralsfightmodule.mvc.controller.ModelRoleRefreshCommand;
   import attackongeneralsfightmodule.mvc.controller.StartupCommand;
   import attackongeneralsfightmodule.mvc.model.DataProxy;
   import attackongeneralsfightmodule.mvc.model.ServiceProxy;
   import attackongeneralsfightmodule.mvc.view.AttackOnGeneralsFightMediator;
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class AttackOnGeneralsFightComp extends ModulePart
   {
      
      public static const NAME:String = "attackongeneralsfightmodule.mvc.view.components.AttackOnGeneralsFightComp";
      
      private var _facade:AppFacade;
      
      private var _fightLayer:FightLayerComp;
      
      private var _infoLayer:InfoLayerComp;
      
      private var _cd:UISprite;
      
      private var _playOnce:UISprite;
      
      public var fail:FailComp;
      
      public var showHander:Function;
      
      public function AttackOnGeneralsFightComp()
      {
         super();
         isLive = false;
         this._setup();
      }
      
      override public function show(param1:Object) : void
      {
         this.showHander && this.showHander(param1);
      }
      
      override public function close() : void
      {
         if(!isLive)
         {
            this._removeMVC();
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         this._disposeDisplayObject();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
         if(this._fightLayer)
         {
            if(this.fail)
            {
               this.fail.close();
               this.fail = null;
            }
            this._fightLayer.kill();
            this._fightLayer = null;
         }
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeMultiCommand(NoticeConst.ATTACK_ON_GENERALS_INIT_LANES,NoticeConst.ATTACK_ON_GENERALS_ROLE_REFRESH,NoticeConst.ATTACK_ON_GENERALS_ROLE_DELETE);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(AttackOnGeneralsFightMediator.NAME);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         this._fightLayer = addChild(new FightLayerComp()) as FightLayerComp;
         this._infoLayer = addChild(new InfoLayerComp()) as InfoLayerComp;
         this._playOnce = addChild(new UISprite()) as UISprite;
         this.layout();
         this._initMVC();
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.ATTACK_ON_GENERALS_INIT_LANES,ModelPrepPathsCommand);
         this._facade.registerCommand(NoticeConst.ATTACK_ON_GENERALS_ROLE_REFRESH,ModelRoleRefreshCommand);
         this._facade.registerCommand(NoticeConst.ATTACK_ON_GENERALS_ROLE_DELETE,ModelRoleDeleteCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,this);
         this._facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP);
      }
      
      public function layout() : void
      {
         this._fightLayer.layout();
         this._infoLayer.layout();
      }
      
      public function winPlay() : void
      {
         this._playOnce.dispose();
         this.playOnce(Texture.TEXT_PASS,-60,function():void
         {
            playOnce(Texture.TEXT_NEXT,-65);
         });
      }
      
      public function playOnce(param1:String, param2:Number = 0, param3:Function = null, param4:Boolean = false, param5:Number = 0) : MovieClip
      {
         var duration:Number;
         var mc:MovieClip = null;
         var complete:Function = null;
         var texture:String = param1;
         var offsetY:Number = param2;
         var fun:Function = param3;
         var fade:Boolean = param4;
         var delay:Number = param5;
         complete = function():void
         {
            if(Boolean(mc) && Boolean(mc.parent))
            {
               _playOnce.removeChild(mc);
               fun && fun();
            }
         };
         mc = this._playOnce.addChild(AssetManager.getMc(texture)) as MovieClip;
         mc.mouseChildren = false;
         mc.mouseEnabled = false;
         mc.x = Core.stgW >> 1;
         mc.y = (Core.stgH >> 1) + offsetY;
         mc.gotoAndStop(1);
         duration = mc.totalFrames / Core.stg.frameRate;
         mc.alpha = 1;
         if(fade)
         {
            TweenLite.from(mc,0.2,{"alpha":0});
            TweenLite.to(mc,duration,{
               "delay":0.2,
               "frame":mc.totalFrames
            });
            TweenLite.to(mc,0.2,{
               "delay":duration,
               "alpha":0,
               "onComplete":complete
            });
         }
         else
         {
            TweenLite.to(mc,duration,{
               "delay":delay,
               "frame":mc.totalFrames,
               "onComplete":complete
            });
         }
         return mc;
      }
      
      public function updateCD(param1:String = null) : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1)
         {
            if(this._cd == null)
            {
               this._cd = addChild(new UISprite()) as UISprite;
               this._cd.mouseChildren = false;
               this._cd.mouseEnabled = false;
            }
            this._cd.dispose();
            _loc7_ = param1.length;
            _loc6_ = 0;
            while(_loc6_ < _loc7_)
            {
               _loc5_ = param1.charAt(_loc6_);
               _loc4_ = Texture.NUM + _loc5_;
               _loc2_ = this._cd.addChild(UIManager.getUISkin(_loc4_)) as UISkin;
               if(_loc6_)
               {
                  _loc3_ = this._cd.getChildAt(_loc6_ - 1) as UISkin;
                  _loc2_.x = _loc3_.x + _loc3_.width;
               }
               _loc6_++;
            }
            this._cd.x = Core.stgW - this._cd.width >> 1;
            this._cd.y = Core.stgH - this._cd.height >> 1;
         }
         else if(this._cd)
         {
            this._cd.parent.removeChild(this._cd);
            this._cd.dispose();
            this._cd = null;
         }
      }
      
      public function openFail(param1:String, param2:int, param3:Number) : void
      {
         if(this.fail == null)
         {
            this.fail = new FailComp(param1,param2,param3);
            PopUpCenter.addPopUp(FailComp.NAME,this.fail,true,true);
         }
      }
      
      public function get fightLayer() : FightLayerComp
      {
         return this._fightLayer;
      }
      
      public function get infoLayer() : InfoLayerComp
      {
         return this._infoLayer;
      }
   }
}

