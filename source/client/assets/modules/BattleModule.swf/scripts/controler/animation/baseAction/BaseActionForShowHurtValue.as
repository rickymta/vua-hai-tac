package controler.animation.baseAction
{
   import controler.BattleConstNames;
   import controler.EventBrige;
   import customEvent.PlayerPropertyChange;
   import display.AttactionNumber;
   import display.PlayerRole;
   import display.RenderManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.NumberOfImageGenerater;
   
   public final class BaseActionForShowHurtValue extends BaseAction implements IIgnorable
   {
      
      private var _target:PlayerRole;
      
      private var _hurtValue:int;
      
      private var _animation:MovieClip;
      
      private var _numberContainer:MovieClip;
      
      private var _reacallFunction:Function;
      
      private var _angry:Array;
      
      private var _start:Point;
      
      private var _damageType:int;
      
      private var _sendHpEvent:Boolean = true;
      
      private var _totoalTime:uint;
      
      private var _started:Boolean;
      
      private var _isPlayEffect:Boolean;
      
      public var random:Boolean;
      
      private var currentFrame:uint = 1;
      
      public function BaseActionForShowHurtValue(param1:uint, param2:int, param3:Array = null, param4:Point = null, param5:int = 1, param6:Boolean = true)
      {
         super();
         this._target = PlayerListModel.instance.indexPlayer(param1).playerUI;
         this._damageType = param5;
         this._hurtValue = param2;
         this._isPlayEffect = param6;
         this._angry = param3;
         this._start = param4;
      }
      
      override public function start() : void
      {
         var _loc1_:PlayerModel = null;
         var _loc2_:PlayerPropertyChange = null;
         var _loc3_:AttactionNumber = null;
         var _loc4_:String = null;
         var _loc5_:BitmapData = null;
         var _loc6_:Bitmap = null;
         var _loc7_:PlayerPropertyChange = null;
         if(this._started == true)
         {
            throw new Error("started");
         }
         if(this._target)
         {
            if(!this._isPlayEffect)
            {
               _loc2_ = new PlayerPropertyChange();
               _loc2_.uid = this._target.uid;
               _loc2_.changeValue = this._hurtValue;
               _loc2_.changePropertyType = BattleConstNames.MAX_HP_CHANGE;
               EventBrige.instance.dispatchEvent(_loc2_);
               return;
            }
            this._started = true;
            this.currentFrame = 1;
            _loc1_ = PlayerListModel.instance.indexPlayer(this._target.uid);
            if(Boolean(_loc1_) && _loc1_.teamid == 1)
            {
               this._animation = SourceManager.instance.getMovieClipAnimation("HpUpBaseLeft");
            }
            else
            {
               this._animation = SourceManager.instance.getMovieClipAnimation("HPUpBase");
            }
            this._animation.stop();
            if(this._animation.getChildByName("_UpHp"))
            {
               _loc3_ = new AttactionNumber();
               this._numberContainer = this._animation.getChildByName("_UpHp") as MovieClip;
               _loc4_ = this.typeToBitmapType(this._damageType,this._hurtValue);
               _loc5_ = NumberOfImageGenerater.generate(-this._hurtValue,_loc4_,0,true);
               _loc6_ = new Bitmap(_loc5_);
               this._numberContainer.addChild(_loc6_);
            }
            this._totoalTime = this._animation.totalFrames;
            this._animation.addFrameScript(5,this.onPre);
            if(!this._start)
            {
               this._animation.x = (this._target as DisplayObject).x - (this._target as DisplayObject).width / 2;
               this._animation.y = (this._target as DisplayObject).y - (this._target as DisplayObject).height;
            }
            else
            {
               this._animation.x = this._start.x;
               this._animation.y = this._start.y;
            }
            this._animation.x = this._target.currentPosition.x + this._target.headCenterPoint.x + 5 + SourceManager.getRandomInt(-10,10);
            this._animation.y = this._target.currentPosition.y + this._target.headPoint.y - 25 + SourceManager.getRandomInt(-10,10);
            this._animation.y = Math.max(250,this._animation.y);
            SourceManager.instance.magicLayer.addChild(this._animation);
            this._animation.gotoAndStop(1);
            if(this._sendHpEvent)
            {
               _loc7_ = new PlayerPropertyChange();
               _loc7_.uid = this._target.uid;
               _loc7_.changeValue = this._hurtValue;
               _loc7_.changePropertyType = BattleConstNames.HP_CHANGE;
               EventBrige.instance.dispatchEvent(_loc7_);
            }
            RenderManager.instance.addToRenderList(this);
            this.sendAngryEvt();
         }
      }
      
      override public function upDate() : void
      {
         ++this.currentFrame;
         if(this._animation)
         {
            this._animation.gotoAndStop(this._animation.currentFrame + 1);
         }
         else
         {
            RenderManager.instance.removeFromRenderList(this);
         }
         if(this._totoalTime <= this.currentFrame)
         {
            RenderManager.instance.removeFromRenderList(this);
            this.onComplete();
         }
      }
      
      private function typeToBitmapType(param1:uint, param2:int) : String
      {
         if(param1 == 1)
         {
            if(param2 > 0)
            {
               return NumberOfImageGenerater.TYPE_HONG;
            }
            return NumberOfImageGenerater.TYPE_LU;
         }
         if(param1 == BattleConstNames.KILL_INDEX)
         {
            return NumberOfImageGenerater.TYPE_HONG_CHENG;
         }
         if(param1 == BattleConstNames.WATER_INDEX)
         {
            return NumberOfImageGenerater.TYPE_DEEP_BLUE;
         }
         if(param1 == BattleConstNames.WIND_INDEX)
         {
            return NumberOfImageGenerater.TYPE_LIGHT_BLUE;
         }
         if(param1 == BattleConstNames.FIRE_INDEX)
         {
            return NumberOfImageGenerater.TYPE_ORANGE;
         }
         if(param1 == BattleConstNames.THUDER_INDEX)
         {
            return NumberOfImageGenerater.TYPE_ZI;
         }
         return NumberOfImageGenerater.TYPE_HONG;
      }
      
      private function sendAngryEvt() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:Object = null;
         var _loc4_:PlayerPropertyChange = null;
         if(this._angry)
         {
            _loc1_ = this._angry.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = this._angry[_loc2_];
               if(_loc3_.hasOwnProperty("change") && _loc3_.change != 0 && _loc3_.hasOwnProperty("uid"))
               {
                  _loc4_ = new PlayerPropertyChange();
                  _loc4_.uid = _loc3_.uid;
                  _loc4_.changeValue = _loc3_.change;
                  _loc4_.changePropertyType = BattleConstNames.RAGE_CHANGE;
                  EventBrige.instance.dispatchEvent(_loc4_);
               }
               _loc2_++;
            }
         }
      }
      
      private function onPre() : void
      {
         if(this._animation)
         {
            this._animation.addFrameScript(5,null);
         }
         if(this._reacallFunction != null)
         {
            this._reacallFunction();
         }
         this._reacallFunction = null;
      }
      
      private function onComplete() : void
      {
         this.dispatchCompleteEvent();
         this.removeAnimation();
      }
      
      private function removeAnimation() : void
      {
         var _loc1_:Bitmap = null;
         if(this._animation)
         {
            this._animation.stop();
            this._animation.addFrameScript(this._animation.totalFrames - 1,null);
            while(Boolean(this._numberContainer) && this._numberContainer.numChildren > 0)
            {
               _loc1_ = this._numberContainer.getChildAt(0) as Bitmap;
               if(_loc1_ != null)
               {
                  _loc1_.bitmapData.dispose();
                  _loc1_ = null;
               }
               this._numberContainer.removeChildAt(0);
            }
            if(this._animation.parent)
            {
               this._animation.parent.removeChild(this._animation);
            }
            this._numberContainer = null;
            this._animation = null;
         }
      }
      
      override public function dispose() : void
      {
         this.removeAnimation();
         if(this._target)
         {
            this.removeListeners(this._target as IEventDispatcher);
         }
         this._target = null;
         this._reacallFunction = null;
         super.dispose();
      }
      
      public function clone() : BaseActionForShowHurtValue
      {
         return new BaseActionForShowHurtValue(this._target.uid,this._hurtValue);
      }
      
      public function get sendHpEvent() : Boolean
      {
         return this._sendHpEvent;
      }
      
      public function set sendHpEvent(param1:Boolean) : void
      {
         this._sendHpEvent = param1;
      }
      
      public function set reacallFunction(param1:Function) : void
      {
         this._reacallFunction = param1;
      }
   }
}

