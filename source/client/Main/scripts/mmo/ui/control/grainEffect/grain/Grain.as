package mmo.ui.control.grainEffect.grain
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   
   public class Grain extends Sprite
   {
      
      private var _renderObj:DisplayObject;
      
      public var g:Number;
      
      public var gm:Gravity;
      
      public var iSpeed:Number;
      
      public var isAngle:Number;
      
      public var moveTime:int = 0;
      
      private var sx:Number = 0;
      
      private var sy:Number = 0;
      
      public function Grain(param1:Number, param2:Gravity, param3:Number, param4:Number)
      {
         super();
         this.g = param1;
         this.gm = param2;
         this.iSpeed = param3;
         this.isAngle = param4;
      }
      
      public function move() : void
      {
         ++this.moveTime;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         if(this.gm)
         {
            _loc1_ = Math.abs(Math.cos(this.gm.angle)) * this.g;
            _loc2_ = Math.abs(Math.sin(this.gm.angle)) * this.g;
            switch(this.gm.quadrant)
            {
               case 2:
                  _loc1_ = -_loc1_;
                  break;
               case 3:
                  _loc1_ = -_loc1_;
                  _loc2_ = -_loc2_;
                  break;
               case 4:
                  _loc2_ = -_loc2_;
                  break;
               case 33:
                  _loc1_ = -_loc1_;
                  break;
               case 44:
                  _loc2_ = -_loc2_;
            }
         }
         this.sx += _loc1_;
         this.sy += _loc2_;
         x += this.sx + Math.cos(this.isAngle) * this.iSpeed;
         y += this.sy + Math.sin(this.isAngle) * this.iSpeed;
      }
   }
}

