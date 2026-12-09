package util
{
   import flash.utils.ByteArray;
   import mmo.Config;
   
   public class ChineseString
   {
      
      // VHT: international short scale (1000 per level) instead of Chinese 万/亿 (10000 per level).
      public static var LEVELS:Array = ["","nghìn","triệu","tỷ","nghìn tỷ"];
      
      public static var ingoreLevel:int = -1;
      
      public function ChineseString()
      {
         super();
      }
      
      public static function convertString(param1:String) : String
      {
         var _loc2_:int = param1.length;
         var _loc3_:String = "";
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ += convertChar(param1.charAt(_loc4_));
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function convertChar(param1:String) : String
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeMultiByte(param1.charAt(0),"cn-gb");
         var _loc3_:int = _loc2_[0] << 8;
         _loc3_ += _loc2_[1];
         if(isIn(45217,45252,_loc3_))
         {
            return "a";
         }
         if(isIn(45253,45760,_loc3_))
         {
            return "b";
         }
         if(isIn(45761,46317,_loc3_))
         {
            return "c";
         }
         if(isIn(46318,46825,_loc3_))
         {
            return "d";
         }
         if(isIn(46826,47009,_loc3_))
         {
            return "e";
         }
         if(isIn(47010,47296,_loc3_))
         {
            return "f";
         }
         if(isIn(47297,47613,_loc3_))
         {
            return "g";
         }
         if(isIn(47614,48118,_loc3_))
         {
            return "h";
         }
         if(isIn(48119,49061,_loc3_))
         {
            return "j";
         }
         if(isIn(49062,49323,_loc3_))
         {
            return "k";
         }
         if(isIn(49324,49895,_loc3_))
         {
            return "l";
         }
         if(isIn(49896,50370,_loc3_))
         {
            return "m";
         }
         if(isIn(50371,50613,_loc3_))
         {
            return "n";
         }
         if(isIn(50614,50621,_loc3_))
         {
            return "o";
         }
         if(isIn(50622,50905,_loc3_))
         {
            return "p";
         }
         if(isIn(50906,51386,_loc3_))
         {
            return "q";
         }
         if(isIn(51387,51445,_loc3_))
         {
            return "r";
         }
         if(isIn(51446,52208,_loc3_))
         {
            return "s";
         }
         if(isIn(52218,52697,_loc3_))
         {
            return "t";
         }
         if(isIn(52698,52979,_loc3_))
         {
            return "w";
         }
         if(isIn(52980,53640,_loc3_))
         {
            return "x";
         }
         if(isIn(53689,54480,_loc3_))
         {
            return "y";
         }
         if(isIn(54481,55289,_loc3_))
         {
            return "z";
         }
         return "0";
      }
      
      private static function isIn(param1:int, param2:int, param3:int) : Boolean
      {
         return param3 >= param1 && param3 <= param2;
      }
      
      public static function isChinese(param1:String) : Boolean
      {
         if(convertChar(param1) == "0")
         {
            return false;
         }
         return true;
      }
      
      public static function sort(param1:Array, param2:String = "") : Array
      {
         var _loc6_:* = undefined;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc3_:ByteArray = new ByteArray();
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         for each(_loc6_ in param1)
         {
            if(param2 == "")
            {
               _loc3_.writeMultiByte(String(_loc6_).charAt(0),"gb2312");
            }
            else
            {
               _loc3_.writeMultiByte(String(_loc6_[param2]).charAt(0),"gb2312");
            }
         }
         _loc3_.position = 0;
         _loc7_ = _loc3_.length / 2;
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc4_[_loc4_.length] = {
               "a":_loc3_[_loc8_ * 2],
               "b":_loc3_[_loc8_ * 2 + 1],
               "c":param1[_loc8_]
            };
            _loc8_++;
         }
         _loc4_.sortOn(["a","b"],[Array.DESCENDING | Array.NUMERIC]);
         for each(_loc9_ in _loc4_)
         {
            _loc5_[_loc5_.length] = _loc9_.c;
         }
         return _loc5_;
      }
      
      public static function desNumInSingle(param1:Number, param2:String = "万", param3:String = "亿", param4:uint = 1) : String
      {
         return desNumbyScale(param1,1,param4);
      }
      
      public static function desNum(param1:Number, param2:int = -1, param3:Array = null) : String
      {
         return desNumbyScale(param1);
      }
      
      public static function convertIntegerStr(param1:String) : String
      {
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc2_:int = Math.floor(param1.length / 4);
         var _loc3_:int = param1.length % 4;
         var _loc4_:String = "";
         if(_loc3_ > 0)
         {
            if(ingoreLevel >= _loc2_ + 1)
            {
               return _loc4_;
            }
            _loc4_ += convertNumToString(param1.substr(0,_loc3_),_loc2_);
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = param1.substring(_loc7_,_loc7_ + 4);
            if(ingoreLevel < _loc2_ - _loc6_ - 1)
            {
               _loc7_ = _loc3_ + _loc6_ * 4;
               _loc4_ += convertNumToString(_loc5_,_loc2_ - _loc6_ - 1);
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      private static function convertNumToString(param1:String, param2:int) : String
      {
         var _loc3_:String = "";
         var _loc4_:int = param1.length;
         if(Number(param1) - 0 < 0.00001)
         {
            return _loc3_;
         }
         if(_loc4_ > 0)
         {
            param1 += LEVELS[param2];
         }
         return param1;
      }
      
      // VHT: 1234567 -> "1.234.567" (Vietnamese thousands separator).
      public static function groupDigits(param1:Number) : String
      {
         var _loc2_:Boolean = param1 < 0;
         var _loc3_:String = Math.floor(Math.abs(param1)).toString();
         var _loc4_:String = "";
         var _loc5_:int = _loc3_.length;
         while(_loc5_ > 3)
         {
            _loc4_ = "." + _loc3_.substr(_loc5_ - 3,3) + _loc4_;
            _loc5_ -= 3;
         }
         _loc4_ = _loc3_.substr(0,_loc5_) + _loc4_;
         if(_loc2_)
         {
            _loc4_ = "-" + _loc4_;
         }
         return _loc4_;
      }

      // VHT: floor to param2 decimals, drop trailing zeros, decimal comma: 2.19 -> "2,1".
      private static function decimalStr(param1:Number, param2:uint) : String
      {
         var _loc3_:Number = Math.pow(10,param2);
         var _loc4_:Number = Math.floor(param1 * _loc3_ + 0.0000001) / _loc3_;
         var _loc5_:String = cutZero(_loc4_.toFixed(param2));
         return _loc5_.replace(".",",");
      }

      // VHT: highest level whose unit (1000^level) is <= param1, at most param2.
      private static function levelOf(param1:Number, param2:int) : int
      {
         var _loc3_:int = param2;
         while(_loc3_ > 0)
         {
            if(param1 >= Math.pow(1000,_loc3_))
            {
               return _loc3_;
            }
            _loc3_--;
         }
         return 0;
      }

      // VHT: below param2 the full number ("99.999"), otherwise "350 nghìn", "4 triệu", "2,1 tỷ".
      public static function numFloorToString(param1:Number, param2:int = 10000) : String
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         if(param1 == 0)
         {
            return "0";
         }
         if(param1 < param2)
         {
            return groupDigits(param1);
         }
         _loc3_ = levelOf(param1,LEVELS.length - 1);
         if(_loc3_ == 0)
         {
            return groupDigits(param1);
         }
         _loc4_ = param1 / Math.pow(1000,_loc3_);
         if(_loc4_ < 10)
         {
            return decimalStr(_loc4_,1) + " " + LEVELS[_loc3_];
         }
         return Math.floor(_loc4_) + " " + LEVELS[_loc3_];
      }

      // VHT: compact form for tight labels (DepositPlanModule): "999", "100k", "1,5k", "2,7tr", "2,1 tỷ", "3 nghìn tỷ".
      public static function numShort(param1:Number) : String
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:String = null;
         if(param1 < 0)
         {
            return "-" + numShort(-param1);
         }
         if(param1 < 1000)
         {
            return String(Math.floor(param1));
         }
         _loc2_ = levelOf(param1,LEVELS.length - 1);
         _loc3_ = param1 / Math.pow(1000,_loc2_);
         _loc4_ = _loc3_ < 10 ? decimalStr(_loc3_,1) : String(Math.floor(_loc3_));
         if(_loc2_ == 1)
         {
            return _loc4_ + "k";
         }
         if(_loc2_ == 2)
         {
            return _loc4_ + "tr";
         }
         return _loc4_ + " " + LEVELS[_loc2_];
      }

      // VHT: same parameters as the original; scale 1000 and international unit names.
      public static function desNumbyScale(param1:Number, param2:int = 1, param3:uint = 0, param4:Boolean = false, param5:int = -1, param6:int = 1) : String
      {
         var _loc7_:String = "";
         var _loc8_:int = 0;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         if(param1 < param2 || param1 < 10000)
         {
            return param1.toString();
         }
         _loc8_ = LEVELS.length - 1;
         if(param5 != -1 && param5 < _loc8_)
         {
            _loc8_ = param5;
         }
         while(_loc8_ > 0)
         {
            _loc9_ = Math.pow(1000,_loc8_);
            if(param1 >= _loc9_)
            {
               if(_loc7_ != "")
               {
                  _loc7_ += " ";
               }
               if(param6 <= 1)
               {
                  _loc10_ = param4 ? Math.floor(param1 / _loc9_) : param1 / _loc9_;
                  _loc7_ += decimalStr(_loc10_,param3) + " " + LEVELS[_loc8_];
                  break;
               }
               _loc7_ += Math.floor(param1 / _loc9_) + " " + LEVELS[_loc8_];
               param1 -= Math.floor(param1 / _loc9_) * _loc9_;
               param6--;
            }
            _loc8_--;
         }
         if(_loc7_ == "")
         {
            return param1.toString();
         }
         return _loc7_;
      }
      
      private static function cutZero(param1:String) : String
      {
         var _loc3_:String = null;
         var _loc2_:Boolean = true;
         while(_loc2_)
         {
            _loc3_ = param1.charAt(param1.length - 1);
            if(param1.indexOf(".") != -1 && _loc3_ == "0")
            {
               param1 = param1.substr(0,param1.length - 1);
            }
            else if(_loc3_ == ".")
            {
               param1 = param1.substr(0,param1.length - 1);
               _loc2_ = false;
            }
            else
            {
               _loc2_ = false;
            }
         }
         return param1;
      }
   }
}

