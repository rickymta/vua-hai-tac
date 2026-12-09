package achievement.ui
{
   import achievement.mediator.AchievementPresentionMediator;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   
   public class AchievementPresentationPart extends UISprite implements IModulePart
   {
      
      private var _ui:Sprite;
      
      private var presentSWF:MovieClip;
      
      public var showHandle:Function;
      
      private var rtKeep:RealTimer;
      
      private var rtLast:RealTimer;
      
      private var apSwfPool:Array;
      
      public function AchievementPresentationPart()
      {
         super();
         this.isLive = true;
         this._ui = new Sprite();
         addChild(this._ui);
         AppFacade.instance.registerMediator(new AchievementPresentionMediator(this));
         this.apSwfPool = new Array();
         this.rtKeep = new RealTimer(0,null,60000,1);
         this.rtKeep.addEventListener(RealTimerEvent.Complete,this.onRtKeepComplete);
         this.rtLast = new RealTimer(0,null,60000,1);
         this.rtLast.addEventListener(RealTimerEvent.Complete,this.onRtLastComplete);
         this.mouseEnabled = false;
         this.mouseChildren = false;
      }
      
      private function onRtLastComplete(param1:RealTimerEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_LAST_ONLINE_ACHIEVEMENTS);
      }
      
      public function show(param1:Object) : void
      {
         x = 630;
         y = 650;
         this.showHandle(param1);
      }
      
      private function onRtKeepComplete(param1:RealTimerEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_KEEP_ONLINE_ACHIEVEMENTS);
      }
      
      public function stopRtKeep() : void
      {
         this.rtKeep.reset();
         this.rtKeep = null;
      }
      
      public function stopRtLast() : void
      {
         this.rtLast.reset();
         this.rtLast = null;
      }
      
      public function resetRtKeep(param1:Number) : void
      {
         this.rtKeep.reset();
         this.rtKeep.totalTime = param1;
         this.rtKeep.start();
      }
      
      public function resetRtLast(param1:Number) : void
      {
         this.rtLast.reset();
         this.rtLast.totalTime = param1;
         this.rtLast.start();
      }
      
      public function playPresent(param1:String, param2:String, param3:int, param4:String) : void
      {
         var ico:Icon = null;
         var ap:MovieClip = null;
         var achievementName:String = param1;
         var icoName:String = param2;
         var score:int = param3;
         var achievementDes:String = param4;
         ap = this.getFreeAp();
         if(!ap)
         {
            ap = AssetManager.getMc("AchievementPresent");
            this.apSwfPool.push(ap);
            this._ui.addChild(ap);
            ico = new Icon();
            ap.panel.mcIconContainer.addChild(ico);
         }
         ap.visible = false;
         ap.isReadying = true;
         ico = ap.panel.mcIconContainer.getChildAt(0) as Icon;
         if(Core.dataLib.chkData(icoName))
         {
            ap.isReadying = false;
            ico.setData(Core.dataLib.getImg(icoName));
            this.playCartoon(ap,achievementName,score,achievementDes);
         }
         else
         {
            Core.dataLib.load([icoName],function():void
            {
               ap.isReadying = false;
               ico.setData(Core.dataLib.getImg(icoName));
               playCartoon(ap,achievementName,score,achievementDes);
            });
         }
      }
      
      private function playCartoon(param1:MovieClip, param2:String, param3:int, param4:String) : void
      {
         param1.y = this.getTopApY() - 110;
         param1.visible = true;
         param1.panel.txtName.text = param2;
         param1.panel.txtScore.text = param3.toString();
         param1.panel.txtDes.text = param4;
         param1.gotoAndPlay(1);
      }
      
      private function getFreeAp() : MovieClip
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this.apSwfPool)
         {
            if(Boolean(_loc1_) && Boolean(!_loc1_.visible) && !_loc1_.isReadying)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function getTopApY() : Number
      {
         var _loc2_:MovieClip = null;
         var _loc1_:Number = 0;
         for each(_loc2_ in this.apSwfPool)
         {
            if(Boolean(_loc2_) && _loc2_.visible)
            {
               if(_loc2_.y < _loc1_)
               {
                  _loc1_ = _loc2_.y;
               }
            }
         }
         return _loc1_;
      }
      
      private function IsApSwfPoolHas() : Boolean
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this.apSwfPool)
         {
            if(Boolean(_loc1_) && !_loc1_.visible)
            {
               return true;
            }
         }
         return false;
      }
      
      public function close() : void
      {
      }
   }
}

