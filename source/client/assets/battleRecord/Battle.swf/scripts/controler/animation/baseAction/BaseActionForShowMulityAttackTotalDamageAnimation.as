package controler.animation.baseAction
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import mmo.Core;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.NumberOfImageGenerater;
   
   public final class BaseActionForShowMulityAttackTotalDamageAnimation extends BaseAction
   {
      
      private var _animation:MovieClip;
      
      private var _numberContainer:MovieClip;
      
      private var fixPostion:Point;
      
      private var damageType:int;
      
      private var _sendHpEvent:Boolean = true;
      
      private var totalHurt:int;
      
      private var hid:uint;
      
      public function BaseActionForShowMulityAttackTotalDamageAnimation(param1:int, param2:uint, param3:Point = null)
      {
         super();
         this.hid = param2;
         this.totalHurt = param1;
      }
      
      override public function start() : void
      {
         var _loc1_:PlayerModel = null;
         var _loc2_:BitmapData = null;
         var _loc3_:Bitmap = null;
         this._animation = SourceManager.instance.getMovieClipAnimation("totalDamageMC");
         if(this._animation)
         {
            _loc1_ = PlayerListModel.instance.indexPlayer(this.hid);
            this._animation.mouseChildren = false;
            this._animation.mouseEnabled = false;
            if(_loc1_ != null)
            {
               this._animation.x = _loc1_.playerUI.currentPosition.x + _loc1_.playerUI.headPoint.x;
               this._animation.y = _loc1_.playerUI.currentPosition.y + _loc1_.playerUI.headPoint.y - 60;
            }
            else
            {
               this._animation.x = Core.stgW / 2;
               this._animation.y = Core.stgH / 2 - this._animation.height / 2 - Core.stgH * 0.1;
            }
            _loc2_ = NumberOfImageGenerater.generate(this.totalHurt,NumberOfImageGenerater.TYPE_HONG,0,false);
            _loc3_ = new Bitmap(_loc2_);
            this._numberContainer = this._animation.getChildByName("numberContainer") as MovieClip;
            if(this._numberContainer != null)
            {
               this._numberContainer.addChild(_loc3_);
               _loc3_.x = -_loc3_.width / 2;
               _loc3_.y = -_loc3_.height / 2;
               SourceManager.instance.magicLayer.addChild(this._animation);
               this._animation.addFrameScript(this._animation.totalFrames - 1,this.onComplete);
               this._animation.gotoAndPlay(2);
            }
         }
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
         super.dispose();
      }
   }
}

