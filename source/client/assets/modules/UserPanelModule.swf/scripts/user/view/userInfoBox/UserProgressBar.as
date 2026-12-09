package user.view.userInfoBox
{
   import com.greensock.TweenMax;
   import flash.display.Shape;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class UserProgressBar extends UISprite
   {
      
      private var bloodBar:UISkin;
      
      private var bg_skin:UISkin;
      
      public var blood:Sprite;
      
      private var bloodMask:Shape;
      
      private var bloodMaxLen:int;
      
      private var movementMaxLen:int;
      
      private var cueSpeed:Number = 0.5;
      
      private var nowBlood:Number = 0;
      
      private var nowMovement:Number = 0;
      
      private var bloodMC:UISprite;
      
      public function UserProgressBar()
      {
         super();
         this.blood = new Sprite();
         this.blood.x = 6.5;
         this.blood.y = 5;
         addChild(this.blood);
         this.bloodBar = UIManager.getUISkin("blood");
         this.bloodMaxLen = this.bloodBar.height;
         this.blood.addChild(this.bloodBar);
         this.bloodMask = new Shape();
         this.bloodMask.graphics.beginBitmapFill(this.bloodBar.bitmapData.clone());
         this.bloodMask.graphics.drawRect(0,0,this.bloodBar.width,this.bloodBar.height);
         this.bloodMask.graphics.endFill();
         this.blood.addChild(this.bloodMask);
         this.blood.mask = this.bloodMask;
         this.bloodMC = new UISprite();
         this.bloodMC.x = 6.5;
         this.bloodMC.y = 5;
         this.bloodMC.alpha = 0;
         addChild(this.bloodMC);
         this.bloodMC.addChild(UIManager.getUISkin("blood"));
         this.updateBloodProgress(0,0);
      }
      
      public function updateBloodProgress(param1:int, param2:int, param3:Boolean = false, param4:Boolean = false) : void
      {
         this.bloodMC.setToolTip(Globalization.getString("sail.52") + "  " + param1 + "/" + param2,UISprite.LEFT_BOTTOM);
         if(param1 > param2)
         {
            param2 = param1;
         }
         var _loc5_:Number = param1 / param2;
         _loc5_ = 0;
         param2 == 0 && (_loc5_);
         if(param4 && _loc5_ < this.nowBlood)
         {
            return;
         }
         this.nowBlood = _loc5_;
         if(this.nowBlood <= 0)
         {
            TweenMax.isTweening(this.bloodMask) && TweenMax.killChildTweensOf(this.bloodMask.parent);
            this.bloodMask.y = this.bloodMaxLen + 1;
            return;
         }
         var _loc6_:Number = this.bloodMaxLen - (this.bloodMaxLen * _loc5_ >> 0) + 1;
         TweenMax.killChildTweensOf(this.bloodMask.parent);
         if(param3)
         {
            TweenMax.to(this.bloodMask,this.cueSpeed,{
               "y":_loc6_,
               "onComplete":this.myTestFun,
               "onCompleteParams":[this.bloodMask]
            });
         }
         else
         {
            this.bloodMask.y = _loc6_;
         }
      }
      
      private function myTestFun(param1:Shape) : void
      {
      }
   }
}

