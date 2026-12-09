package mmo.utils.dataLoader.tools
{
   import flash.utils.ByteArray;
   import mmo.utils.dataLoader.model.FixBitmapData;
   import mmo.utils.dataLoader.model.FrameArray;
   
   public class TzReader
   {
      
      public function TzReader()
      {
         super();
      }
      
      public static function read(param1:ByteArray) : FrameArray
      {
         var _loc7_:FixBitmapData = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:FixBitmapData = null;
         var _loc2_:FrameArray = new FrameArray();
         var _loc3_:int = param1.readShort();
         var _loc4_:String = param1.readMultiByte(_loc3_,"utf8");
         _loc2_.maxFrame = param1.readShort();
         _loc2_.speed = param1.readShort();
         _loc2_.isLoop = Boolean(param1.readByte());
         var _loc5_:int = param1.readByte();
         var _loc6_:int = param1.readShort();
         param1.readInt();
         param1.readInt();
         param1.readInt();
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ = new FixBitmapData();
            _loc9_ = param1.readShort();
            _loc7_.ox = _loc7_.fx = param1.readShort();
            _loc7_.fy = param1.readShort();
            _loc7_.key = _loc4_ + "_" + _loc9_;
            _loc2_[_loc9_] = _loc7_;
            _loc8_++;
         }
         switch(_loc5_)
         {
            case 2:
               _loc8_ = 0;
               while(_loc8_ < _loc5_)
               {
                  _loc10_ = _loc8_ * _loc2_.maxFrame;
                  if(!_loc2_[_loc10_])
                  {
                     _loc11_ = _loc10_ + _loc2_.maxFrame;
                     _loc12_ = _loc10_;
                     while(_loc12_ < _loc11_)
                     {
                        _loc7_ = new FixBitmapData();
                        _loc13_ = int(!(_loc12_ / _loc2_.maxFrame >> 0));
                        _loc14_ = _loc12_ % _loc2_.maxFrame;
                        _loc15_ = _loc2_[_loc13_ * _loc2_.maxFrame + _loc14_];
                        _loc7_.sourceData = _loc15_;
                        _loc7_.hasReverse = true;
                        _loc7_.fx = _loc15_.fx;
                        _loc7_.fy = _loc15_.fy;
                        _loc7_.ox = _loc15_.ox;
                        _loc2_[_loc12_] = _loc7_;
                        _loc12_++;
                     }
                  }
                  _loc8_++;
               }
               break;
            case 1:
         }
         return _loc2_;
      }
   }
}

