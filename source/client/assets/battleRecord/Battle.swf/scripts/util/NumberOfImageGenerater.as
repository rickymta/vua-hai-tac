package util
{
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class NumberOfImageGenerater
   {
      
      private static var rec:Rectangle;
      
      public static const TYPE_HONG_CHENG:String = "num_bj";
      
      public static const TYPE_HONG:String = "num_hs";
      
      public static const TYPE_LAN:String = "num_lan";
      
      public static const TYPE_LU:String = "num_lu";
      
      public static const TYPE_ZI:String = "num_zi";
      
      public static const TYPE_ORANGE:String = "num_orange";
      
      public static const TYPE_DEEP_BLUE:String = "num_deep_blue";
      
      public static const TYPE_LIGHT_BLUE:String = "num_light_blue";
      
      public static const TYPE_GONGFANG:String = "num_gf";
      
      public static const TYPE_SHOUFANG:String = "num_sf";
      
      public function NumberOfImageGenerater()
      {
         super();
      }
      
      public static function generate(param1:int, param2:String = "num_hs", param3:uint = 0, param4:Boolean = false) : BitmapData
      {
         var _loc6_:BitmapData = null;
         var _loc8_:UISkin = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc14_:String = null;
         if(!rec)
         {
            rec = new Rectangle();
         }
         var _loc5_:String = param1.toString();
         if(param4 && param1 > 0)
         {
            _loc5_ = "+" + _loc5_;
         }
         var _loc7_:int = _loc5_.length;
         var _loc9_:Vector.<UISkin> = new Vector.<UISkin>();
         var _loc12_:int = 0;
         while(_loc12_ < _loc7_)
         {
            _loc14_ = _loc5_.charAt(_loc12_);
            _loc8_ = UIManager.getUISkin(getSkinName(_loc14_,param2));
            _loc9_.push(_loc8_);
            _loc10_ = _loc10_ + _loc8_.width + param3;
            if(_loc8_.height > _loc11_)
            {
               _loc11_ = _loc8_.height;
            }
            _loc12_++;
         }
         _loc6_ = new BitmapData(_loc10_,_loc11_,true,16777215);
         var _loc13_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < _loc9_.length)
         {
            if(_loc12_ > 0)
            {
               _loc13_ += _loc9_[_loc12_ - 1].bitmapData.rect.width + param3;
            }
            rec.x = _loc13_;
            if(_loc11_ == _loc9_[_loc12_].bitmapData.height)
            {
               rec.y = 0;
            }
            else
            {
               rec.y = Math.round((_loc11_ - _loc9_[_loc12_].bitmapData.height) / 2);
            }
            rec.width = _loc9_[_loc12_].bitmapData.rect.width;
            rec.height = _loc9_[_loc12_].bitmapData.rect.height;
            _loc6_.setVector(rec,_loc9_[_loc12_].bitmapData.getVector(_loc9_[_loc12_].bitmapData.rect));
            _loc12_++;
         }
         return _loc6_;
      }
      
      private static function getSkinName(param1:String, param2:String) : String
      {
         if(param1 == "-")
         {
            return param2 + "Subtract";
         }
         if(param1 == "+")
         {
            return param2 + "Plus";
         }
         return param2 + param1;
      }
   }
}

