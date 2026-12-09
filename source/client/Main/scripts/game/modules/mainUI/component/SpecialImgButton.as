package game.modules.mainUI.component
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   
   public class SpecialImgButton extends ImgButton
   {
      
      private var effect:MovieClip;
      
      public function SpecialImgButton(param1:Vector.<UISkin>, param2:int = 66, param3:int = 78, param4:Boolean = false)
      {
         var _loc6_:BitmapData = null;
         super(param1);
         var _loc5_:Sprite = new Sprite();
         if(param4)
         {
            _loc6_ = param1[0].getOriginalBitmapData();
            param2 = _loc6_.width;
            param3 = _loc6_.height;
         }
         _loc5_.addChild(new Bitmap(new BitmapData(param2,param3)));
         addChild(_loc5_);
         this.mask = _loc5_;
      }
      
      public function showEffect(param1:MovieClip) : void
      {
         this.hideEffect();
         this.effect = param1;
         addChild(this.effect);
      }
      
      public function hideEffect() : void
      {
         this.effect && this.effect.stop();
         this.effect && this.effect.parent && removeChild(this.effect);
         this.effect = null;
      }
      
      public function getFirstImgWidth() : int
      {
         if(!skinArr.length)
         {
            return 0;
         }
         return skinArr[0].getOriginalBitmapData().width;
      }
      
      public function getFirstImgHeight() : int
      {
         if(!skinArr.length)
         {
            return 0;
         }
         return skinArr[0].getOriginalBitmapData().height;
      }
      
      override public function get width() : Number
      {
         return skin.width;
      }
      
      override public function get height() : Number
      {
         return skin.height;
      }
   }
}

