package util
{
   import flash.geom.Point;
   
   public class BezierInstance
   {
      
      private var p0:Point;
      
      private var p1:Point;
      
      private var p2:Point;
      
      private var step:uint;
      
      private var ax:int;
      
      private var ay:int;
      
      private var bx:int;
      
      private var by:int;
      
      private var A:Number;
      
      private var B:Number;
      
      private var C:Number;
      
      private var total_length:Number;
      
      public function BezierInstance()
      {
         super();
      }
      
      private function s(param1:Number) : Number
      {
         return Math.sqrt(this.A * param1 * param1 + this.B * param1 + this.C);
      }
      
      private function L(param1:Number) : Number
      {
         var _loc2_:Number = Math.sqrt(this.C + param1 * (this.B + this.A * param1));
         var _loc3_:Number = 2 * this.A * param1 * _loc2_ + this.B * (_loc2_ - Math.sqrt(this.C));
         var _loc4_:Number = Math.log(this.B + 2 * Math.sqrt(this.A) * Math.sqrt(this.C));
         var _loc5_:Number = Math.log(this.B + 2 * this.A * param1 + 2 * Math.sqrt(this.A) * _loc2_);
         var _loc6_:Number = 2 * Math.sqrt(this.A) * _loc3_;
         var _loc7_:Number = (this.B * this.B - 4 * this.A * this.C) * (_loc4_ - _loc5_);
         return (_loc6_ + _loc7_) / (8 * Math.pow(this.A,1.5));
      }
      
      private function InvertL(param1:Number, param2:Number) : Number
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = param1;
         while(true)
         {
            _loc4_ = _loc3_ - (this.L(_loc3_) - param2) / this.s(_loc3_);
            if(Math.abs(_loc3_ - _loc4_) < 0.000001)
            {
               break;
            }
            _loc3_ = _loc4_;
         }
         return _loc4_;
      }
      
      public function init(param1:Point, param2:Point, param3:Point, param4:Number) : uint
      {
         this.p0 = param1;
         this.p1 = param2;
         this.p2 = param3;
         this.ax = this.p0.x - 2 * this.p1.x + this.p2.x;
         this.ay = this.p0.y - 2 * this.p1.y + this.p2.y;
         this.bx = 2 * this.p1.x - 2 * this.p0.x;
         this.by = 2 * this.p1.y - 2 * this.p0.y;
         this.A = 4 * (this.ax * this.ax + this.ay * this.ay);
         this.B = 4 * (this.ax * this.bx + this.ay * this.by);
         this.C = this.bx * this.bx + this.by * this.by;
         this.total_length = this.L(1);
         this.step = Math.floor(this.total_length / param4);
         if(this.total_length % param4 > param4 / 2)
         {
            ++this.step;
         }
         return this.step;
      }
      
      public function getAnchorPoint(param1:Number) : Array
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         if(param1 >= 0 && param1 <= this.step)
         {
            _loc2_ = param1 / this.step;
            _loc3_ = _loc2_ * this.total_length;
            _loc2_ = this.InvertL(_loc2_,_loc3_);
            _loc4_ = (1 - _loc2_) * (1 - _loc2_) * this.p0.x + 2 * (1 - _loc2_) * _loc2_ * this.p1.x + _loc2_ * _loc2_ * this.p2.x;
            _loc5_ = (1 - _loc2_) * (1 - _loc2_) * this.p0.y + 2 * (1 - _loc2_) * _loc2_ * this.p1.y + _loc2_ * _loc2_ * this.p2.y;
            _loc6_ = new Point((1 - _loc2_) * this.p0.x + _loc2_ * this.p1.x,(1 - _loc2_) * this.p0.y + _loc2_ * this.p1.y);
            _loc7_ = new Point((1 - _loc2_) * this.p1.x + _loc2_ * this.p2.x,(1 - _loc2_) * this.p1.y + _loc2_ * this.p2.y);
            _loc8_ = _loc7_.x - _loc6_.x;
            _loc9_ = _loc7_.y - _loc6_.y;
            _loc10_ = Math.atan2(_loc9_,_loc8_);
            _loc11_ = _loc10_ * 180 / Math.PI;
            return new Array(_loc4_,_loc5_,_loc11_);
         }
         return [];
      }
   }
}

