package display.movieclip2bitmap
{
   import battleConfig.BattleConfiger;
   import display.BitmapDataListADT;
   import flash.display.BitmapData;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import sourceManager.AnimationJumpFrameConfigFile;
   
   public class MovieClipToBitmapDataTranslater
   {
      
      private static var ignor:uint = 999999;
      
      private static var transMatrix:Matrix = new Matrix();
      
      public function MovieClipToBitmapDataTranslater()
      {
         super();
      }
      
      public static function movieClipToBitmap(param1:MovieClip, param2:AnimationJumpFrameConfigFile = null) : BitmapDataListADT
      {
         var _loc9_:Boolean = false;
         var _loc10_:String = null;
         var _loc13_:int = 0;
         var _loc14_:BitmapData = null;
         var _loc17_:String = null;
         var _loc18_:Rectangle = null;
         var _loc20_:Rectangle = null;
         var _loc22_:BitmapData = null;
         var _loc23_:FrameLabel = null;
         var _loc24_:Rectangle = null;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Number = BattleConfiger.scale;
         transMatrix.a = _loc4_;
         transMatrix.d = _loc4_;
         var _loc5_:BitmapDataListADT = new BitmapDataListADT();
         var _loc6_:uint = uint(param1.totalFrames);
         var _loc7_:uint = 1;
         var _loc8_:Vector.<BitmapData> = new Vector.<BitmapData>();
         var _loc11_:Array = [];
         var _loc12_:Array = [];
         var _loc15_:Array = param1.currentLabels;
         var _loc16_:uint = 0;
         var _loc19_:Boolean = true;
         var _loc21_:uint = 0;
         while(_loc21_ < _loc6_)
         {
            if(Boolean(_loc15_) && _loc15_.length > 0)
            {
               _loc23_ = _loc15_[_loc16_] as FrameLabel;
               while(Boolean(_loc23_) && _loc23_.frame == _loc7_)
               {
                  if(_loc7_ <= 1 && _loc23_.name.indexOf("speed") >= 0)
                  {
                     _loc17_ = _loc23_.name;
                  }
                  else if(Boolean(_loc23_.name) && _loc23_.name.indexOf("sound") < 0)
                  {
                     _loc11_.push(_loc7_);
                  }
                  else
                  {
                     _loc12_.push(_loc23_);
                  }
                  _loc16_++;
                  _loc23_ = _loc15_[_loc16_] as FrameLabel;
               }
            }
            param1.gotoAndStop(_loc7_);
            _loc24_ = param1.getBounds(param1);
            if(!param2 || !param2.isGapFrame(_loc7_))
            {
               _loc19_ = !_loc19_;
               if((_loc19_) && false)
               {
                  _loc3_ = -1;
                  _loc5_.copyLast();
               }
               else
               {
                  _loc25_ = Math.ceil(_loc24_.width) * _loc4_;
                  _loc26_ = Math.ceil(_loc24_.height) * _loc4_;
                  if(_loc25_ > 0 && _loc26_ > 0)
                  {
                     _loc22_ = new BitmapData(_loc25_,_loc26_,true,0);
                  }
                  else
                  {
                     _loc22_ = new BitmapData(1,1,true,16777215);
                  }
                  transMatrix.tx = (-_loc24_.x + 2) * _loc4_;
                  transMatrix.ty = (-_loc24_.y + 1) * _loc4_;
                  _loc22_.draw(param1,transMatrix);
                  _loc5_.pushOneBitmap(_loc22_,new Point(_loc24_.x * _loc4_,_loc24_.y * _loc4_));
                  _loc14_ = _loc22_;
                  _loc18_ = _loc24_;
               }
               _loc3_++;
            }
            else
            {
               if(!_loc19_)
               {
                  _loc18_ = _loc24_;
               }
               _loc5_.pushOneBitmap(_loc14_,new Point(_loc18_.x * _loc4_,_loc18_.y * _loc4_));
            }
            _loc7_++;
            _loc21_++;
         }
         _loc5_.speed = _loc17_;
         _loc5_.preEndList = _loc11_;
         _loc5_.soundNameList = _loc12_;
         param1.stop();
         param1.mouseChildren = false;
         param1.mouseEnabled = false;
         return _loc5_;
      }
   }
}

