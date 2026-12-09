package application.view.battleInfo.boss
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Strong;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public final class BossRageAnimationProgressBar extends UISprite
   {
      
      private var uiskin:UISkin;
      
      private var skinMask:MovieClip;
      
      private var _persentTo:Number;
      
      private var skinWidth:int;
      
      public function BossRageAnimationProgressBar()
      {
         super();
         this.uiskin = UIManager.getUISkin("rageSkinStateUIOfBossBattle");
         this.uiskin.x = this.uiskin.width + 1;
         this.addChild(this.uiskin);
         this.skinMask = new (getDefinitionByName("bloodMasker") as Class)() as MovieClip;
         this.addChild(this.skinMask);
         this.uiskin.mask = this.skinMask;
         this.skinMask.width = this.uiskin.width;
         this.skinMask.height = this.uiskin.height;
         this._persentTo = 1;
         this.skinWidth = this.uiskin.width;
      }
      
      override public function dispose() : void
      {
         TweenMax.killTweensOf(this.uiskin);
         super.dispose();
      }
      
      public function set persentTo(param1:Number) : void
      {
         this._persentTo = param1;
         TweenMax.killTweensOf(this.uiskin);
         TweenMax.to(this.uiskin,2,{
            "x":this.skinWidth * (1 - this._persentTo),
            "ease":Strong.easeOut
         });
      }
   }
}

