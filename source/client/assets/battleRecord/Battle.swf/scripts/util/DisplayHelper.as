package util
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   
   public class DisplayHelper
   {
      
      public function DisplayHelper()
      {
         super();
      }
      
      public static function addToCenter(param1:DisplayObject, param2:DisplayObjectContainer, param3:int = -1) : void
      {
         if(Boolean(param2) && Boolean(param1) && param2.contains(param1))
         {
            param1.x = (param2.width - param1.width) / 2;
            param1.y = (param2.height - param1.height) / 2;
            if(!param1.parent)
            {
               if(param3 < 0)
               {
                  param2.addChild(param1);
               }
               else if(param2.numChildren >= param3)
               {
                  param2.addChildAt(param1,param3);
               }
            }
         }
      }
      
      public static function removeFromStage(param1:DisplayObject) : Boolean
      {
         if(param1)
         {
            if(Boolean(param1) && param1 is MovieClip)
            {
               (param1 as MovieClip).stop();
            }
            if(param1.parent)
            {
               param1.parent.removeChild(param1);
               return true;
            }
         }
         return false;
      }
      
      public static function clearAllChildren(param1:DisplayObjectContainer) : void
      {
         if(param1)
         {
            while(param1.numChildren > 0)
            {
               param1.removeChildAt(0);
            }
         }
      }
      
      public static function scaleAt(param1:DisplayObject, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc5_:Matrix = param1.transform.matrix;
         _loc5_.translate(-param3,-param4);
         _loc5_.scale(param2,param2);
         _loc5_.translate(param3,param4);
         param1.transform.matrix = _loc5_;
      }
      
      public static function rotateAt(param1:DisplayObject, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc5_:Matrix = param1.transform.matrix;
         _loc5_.translate(-param3,-param4);
         _loc5_.rotate(param2);
         _loc5_.translate(param3,param4);
         param1.transform.matrix = _loc5_;
      }
      
      public static function flopAtCenter(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Matrix = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Matrix = null;
         var _loc7_:uint = 0;
         if(param1)
         {
            _loc2_ = param1.transform.matrix;
            if(_loc2_.a == 1)
            {
               _loc2_.a = -1;
            }
            else
            {
               _loc2_.a = 1;
            }
            param1.transform.matrix = _loc2_;
            _loc3_ = uint(param1.numChildren);
            _loc4_ = param1.width;
            _loc5_ = param1.height;
            _loc6_ = param1.transform.matrix;
            _loc7_ = 0;
            while(_loc7_ < _loc3_)
            {
               _loc2_ = param1.getChildAt(_loc7_).transform.matrix;
               _loc2_.translate(_loc6_.a * _loc4_,0);
               param1.getChildAt(_loc7_).transform.matrix = _loc2_;
               _loc7_++;
            }
         }
      }
      
      public static function flopAto1(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Matrix = null;
         if(param1)
         {
            _loc2_ = param1.transform.matrix;
            _loc2_.a = 1;
            param1.transform.matrix = _loc2_;
         }
      }
      
      public static function flopAto_1(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Matrix = null;
         if(param1)
         {
            _loc2_ = param1.transform.matrix;
            _loc2_.a = -1;
            param1.transform.matrix = _loc2_;
         }
      }
      
      public static function getScaleAtMatrix(param1:Number, param2:Number, param3:Number) : Matrix
      {
         var _loc4_:Matrix = new Matrix();
         _loc4_.translate(-param2,-param3);
         _loc4_.scale(param1,param1);
         _loc4_.translate(param2,param3);
         return _loc4_;
      }
      
      public static function resizeAt(param1:int, param2:int, param3:int, param4:int, param5:DisplayObject) : void
      {
         var _loc6_:int = param5.width;
         var _loc7_:int = param5.height;
         var _loc8_:Number = param1 / param5.width;
         var _loc9_:Number = param2 / param5.height;
         var _loc10_:int = param5.x + param3;
         var _loc11_:int = param5.y + param4;
         param5.scaleX = _loc8_;
         param5.scaleY = _loc9_;
         param5.x = param5.x + _loc6_ - param5.width * (param3 / _loc6_);
         param5.y = param5.y + _loc7_ - param5.height * (param4 / _loc7_);
      }
      
      public function getRotateAtMatrix(param1:Number, param2:Number, param3:Number) : Matrix
      {
         var _loc4_:Matrix = new Matrix();
         _loc4_.translate(-param2,-param3);
         _loc4_.rotate(param1);
         _loc4_.translate(param2,param3);
         return _loc4_;
      }
   }
}

