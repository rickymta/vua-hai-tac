package gemExplore.view.ui.component
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.ui.GemUpgradeUI;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class IntegralGem extends UISprite
   {
      
      private var _isSelect:Boolean;
      
      private var _bg:UISkin;
      
      private var _gemIcon:Icon;
      
      private var _bombMc:MovieClip;
      
      private var _creamMc:MovieClip;
      
      private var _selectEffectArr:Array = [];
      
      private var _selectMoveEffect:MovieClip;
      
      private var _cancelEffect:MovieClip;
      
      private var _bombExplodeMc:MovieClip;
      
      private var _declineTween:TweenLite;
      
      private var _moveNum:int;
      
      private var _grainTween:TweenGrain;
      
      public var pointX:int;
      
      public var pointY:int;
      
      public var gemType:int;
      
      public var originalY:Number;
      
      public var baseIntegral:int;
      
      public var exp:int;
      
      public var gemCream:int;
      
      public var bombSpace:int;
      
      public var luckilyRate:Number = 1;
      
      public var disapperCompleteFn:Function;
      
      public function IntegralGem()
      {
         super();
         this._gemIcon = new Icon();
         this.addChild(this._gemIcon);
         this._gemIcon.mouseChildren = false;
         this._bombMc = AssetManager.getMc("Bomb");
         this._bombMc.stop();
         this._bombMc.x = 24;
         this._bombMc.y = 21;
         this._bombMc.mouseChildren = false;
         this._creamMc = AssetManager.getMc("GemCreamEffect");
         this._creamMc.stop();
         this._creamMc.mouseChildren = false;
         this.createSelectEffect();
         this._cancelEffect = AssetManager.getMc("gemCancelEffect");
         this._cancelEffect.x = 24;
         this._cancelEffect.y = 24;
         this._cancelEffect.gotoAndStop(1);
         this._cancelEffect.addEventListener(Event.COMPLETE,this.onPlayComplete);
         this._bombExplodeMc = AssetManager.getMc("BombExplode");
         this._bombExplodeMc.gotoAndStop(1);
         this._bombExplodeMc.addEventListener(Event.COMPLETE,this.onPlayComplete);
         this._grainTween = new TweenGrain();
         this._grainTween.addEventListener(TweenGrain.GRAIN_MOVE_COMPLETE,this.grainMoveComplete);
      }
      
      private function createSelectEffect() : void
      {
         var _loc2_:UISkin = null;
         this._selectMoveEffect = AssetManager.getMc("GemOverEffect");
         this._selectMoveEffect.gotoAndStop(1);
         this._selectMoveEffect.y = -2;
         this._selectMoveEffect.mouseEnabled = false;
         var _loc1_:int = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = UIManager.getUISkin("gemSelect" + _loc1_);
            this._selectEffectArr.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function onPlayComplete(param1:Event) : void
      {
         this._cancelEffect.parent && this._cancelEffect.parent.removeChild(this._cancelEffect);
         this._cancelEffect.gotoAndStop(1);
         this._bombExplodeMc.parent && this._bombExplodeMc.parent.removeChild(this._bombExplodeMc);
         this._bombExplodeMc.gotoAndStop(1);
         if(this.gemType == 0)
         {
            this.integralAddMove();
         }
         else
         {
            this.disapperCompleteFn && this.disapperCompleteFn();
         }
      }
      
      private function integralAddMove() : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:Point = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc1_:Point = this.localToGlobal(new Point(0,0));
         if(Boolean(this.parent) && Boolean(this.parent.parent))
         {
            _loc2_ = GemUpgradeUI(this.parent.parent).scoreSp;
            if(!_loc2_)
            {
               return;
            }
            _loc3_ = _loc2_.localToGlobal(new Point(0,0));
            _loc3_.x += 20;
            _loc4_ = (this.pointX + 1) * 0.08;
            _loc5_ = (this.pointY + 1) * 0.08;
            if(_loc4_ + _loc5_ < 0.5)
            {
               this._grainTween.grainMove(_loc1_,_loc3_,0.5 + Math.random() * 0.2);
            }
            else
            {
               this._grainTween.grainMove(_loc1_,_loc3_,_loc4_ + _loc5_);
            }
         }
      }
      
      private function grainMoveComplete(param1:Event) : void
      {
         this.disapperCompleteFn && this.disapperCompleteFn();
      }
      
      private function expBallComplete(param1:UISkin) : void
      {
         param1.parent && param1.parent.removeChild(param1);
         param1.dispose();
         param1 = null;
         --this._moveNum;
         if(this._moveNum <= 0)
         {
            this.disapperCompleteFn && this.disapperCompleteFn();
         }
      }
      
      public function setDefaultBg(param1:String) : void
      {
         this._bg = UIManager.getUISkin(param1);
         this.addChildAt(this._bg,0);
      }
      
      public function setGemInfo(param1:int, param2:Object) : void
      {
         var _loc3_:Object = ExploreUtil.getGemIntegralInfoById(param1);
         if(!_loc3_)
         {
            return;
         }
         if(param2.hasOwnProperty(_loc3_.luckilyColor))
         {
            this.luckilyRate = int(param2[_loc3_.luckilyColor]) / 10000;
         }
         else
         {
            this.luckilyRate = 1;
         }
         this.gemType = _loc3_.type;
         if(this.gemType == 0)
         {
            if(_loc3_.isSpecial == 1)
            {
               this._gemIcon.setData(this._creamMc);
               this._creamMc.gotoAndPlay(1);
            }
            else
            {
               this._gemIcon.setData("bitmaps/" + _loc3_.iconUrl);
            }
         }
         else
         {
            this._gemIcon.setData(this._bombMc);
            this._bombMc.gotoAndPlay(1);
         }
         this.baseIntegral = _loc3_.baseIntegral;
         this.bombSpace = _loc3_.bombSpace;
         this.exp = _loc3_.getExp;
         this.gemCream = _loc3_.gemCream;
         this.addChildAt(this._bg,0);
      }
      
      public function clear(param1:Boolean = true) : void
      {
         this._gemIcon.clear();
         this._bg.parent && this._bg.parent.removeChild(this._bg);
         this._isSelect = false;
         this.setSelectEffect(false);
         this.luckilyRate = 1;
         if(param1)
         {
            if(this.gemType == 1)
            {
               this._bombExplodeMc.gotoAndPlay(1);
               this.addChild(this._bombExplodeMc);
            }
            else
            {
               this._cancelEffect.gotoAndPlay(1);
               this.addChild(this._cancelEffect);
            }
         }
         else
         {
            this.integralAddMove();
         }
      }
      
      public function set isSelect(param1:Boolean) : void
      {
         this._isSelect = param1;
      }
      
      public function get isSelect() : Boolean
      {
         return this._isSelect;
      }
      
      public function setSelectEffect(param1:Boolean, param2:int = 3) : void
      {
         var _loc3_:UISkin = null;
         if(param1)
         {
            if(param2 == 3)
            {
               _loc3_ = this._selectEffectArr[0];
            }
            else if(param2 == 5)
            {
               _loc3_ = this._selectEffectArr[1];
            }
            else if(param2 == 7)
            {
               _loc3_ = this._selectEffectArr[2];
            }
            else
            {
               _loc3_ = this._selectEffectArr[3];
            }
            this.addChildAt(_loc3_,1);
            this.addChild(this._selectMoveEffect);
            this._selectMoveEffect.gotoAndPlay(1);
            this._selectMoveEffect.gem.addChild(this._gemIcon);
         }
         else
         {
            for each(_loc3_ in this._selectEffectArr)
            {
               _loc3_.parent && _loc3_.parent.removeChild(_loc3_);
            }
            this.addChild(this._gemIcon);
            this._selectMoveEffect.gotoAndStop(1);
            this._selectMoveEffect.parent && this._selectMoveEffect.parent.removeChild(this._selectMoveEffect);
         }
      }
      
      override public function dispose() : void
      {
         this._gemIcon.clear();
         this._grainTween.dispose();
         super.dispose();
      }
   }
}

