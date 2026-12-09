package mmo.ui.control.grainEffect.grain
{
   import flash.display.Bitmap;
   import game.manager.AssetManager;
   
   public class RadiateGrain extends Grain
   {
      
      public var shotRate:Number = 0.4;
      
      public var ivScope:Array = [6,8];
      
      public var iSpeedLoss:Number;
      
      public function RadiateGrain(param1:Number, param2:Gravity, param3:int, param4:Number, param5:Number, param6:String, param7:Number)
      {
         super(param1,param2,param3,param4);
         var _loc8_:Bitmap = new Bitmap();
         _loc8_.bitmapData = AssetManager.getImgData(param6);
         _loc8_.scaleX = param7;
         _loc8_.scaleY = param7;
         this.addChild(_loc8_);
         this.iSpeedLoss = param5;
      }
      
      public function shot(param1:String) : AGrain
      {
         var _loc2_:AGrain = null;
         if(Math.random() < this.shotRate)
         {
            _loc2_ = new AGrain(0,null,Math.random() * (this.ivScope[1] - this.ivScope[0]) + this.ivScope[0],Math.random() * 2 * Math.PI,param1);
            _loc2_.x = this.width / 2 + x - _loc2_.width / 2;
            _loc2_.y = this.height / 2 + y - _loc2_.height / 2;
         }
         return _loc2_;
      }
      
      override public function move() : void
      {
         super.move();
         if(this.iSpeed > 0)
         {
            this.iSpeed -= this.iSpeedLoss;
         }
         else
         {
            this.iSpeed = 0;
         }
      }
   }
}

