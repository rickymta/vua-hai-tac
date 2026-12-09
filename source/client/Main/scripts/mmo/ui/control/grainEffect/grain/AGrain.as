package mmo.ui.control.grainEffect.grain
{
   import flash.display.Bitmap;
   import game.manager.AssetManager;
   
   public class AGrain extends Grain
   {
      
      public function AGrain(param1:Number, param2:Gravity, param3:Number, param4:Number, param5:String)
      {
         super(param1,param2,param3,param4);
         var _loc6_:Bitmap = new Bitmap();
         _loc6_.bitmapData = AssetManager.getImgData(param5);
         _loc6_.scaleX = 0.5;
         _loc6_.scaleY = 0.5;
         this.addChild(_loc6_);
      }
      
      override public function move() : void
      {
         super.move();
         this.hide();
      }
      
      private function hide() : void
      {
         var _loc1_:Number = 1 - 0.1 * int(moveTime / 1);
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         this.alpha = _loc1_;
      }
   }
}

