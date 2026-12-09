package application.view.battleInfo.boss
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Strong;
   import fl.motion.ColorMatrix;
   import flash.display.MovieClip;
   import flash.filters.ColorMatrixFilter;
   import flash.utils.getDefinitionByName;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class BossBloodAnimationProgressBar extends UISprite
   {
      
      private var uiskin:UISkin;
      
      private var skinMask:MovieClip;
      
      private var _persentTo:Number;
      
      private var skinWidth:int;
      
      public function BossBloodAnimationProgressBar()
      {
         super();
         this.uiskin = UIManager.getUISkin("bloodSkinOfBossBattle");
         this.addChild(this.uiskin);
         this.skinMask = new (getDefinitionByName("bloodMasker") as Class)() as MovieClip;
         this.addChild(this.skinMask);
         this.uiskin.mask = this.skinMask;
         this.tr();
         this._persentTo = 1;
         this.skinWidth = this.uiskin.width;
      }
      
      private function tr() : void
      {
         var _loc1_:ColorMatrix = new ColorMatrix();
         var _loc2_:ColorMatrixFilter = new ColorMatrixFilter();
         _loc1_.SetBrightnessMatrix(170);
         _loc2_.matrix = _loc1_.GetFlatArray();
         this.uiskin.filters = [_loc2_];
      }
      
      public function get persentTo() : Number
      {
         return this._persentTo;
      }
      
      public function set persentTo(param1:Number) : void
      {
         this._persentTo = param1;
         TweenMax.killTweensOf(this.uiskin);
         TweenMax.killChildTweensOf(this);
         TweenMax.to(this.uiskin,4,{
            "x":this.skinWidth * (1 - this._persentTo),
            "ease":Strong.easeOut
         });
      }
   }
}

