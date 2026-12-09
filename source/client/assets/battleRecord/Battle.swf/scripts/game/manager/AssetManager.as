package game.manager
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.system.ApplicationDomain;
   import flash.utils.Dictionary;
   
   public class AssetManager
   {
      
      private static var dic:Dictionary = new Dictionary(true);
      
      public function AssetManager()
      {
         super();
      }
      
      private static function getClass(param1:String) : Class
      {
         var className:String = param1;
         var cl:Class = null;
         try
         {
            cl = ApplicationDomain.currentDomain.getDefinition(className) as Class;
         }
         catch(e:Error)
         {
            trace(className + " 域取资源不存在");
            throw e;
         }
         return cl;
      }
      
      public static function getImgData(param1:String) : BitmapData
      {
         var _loc2_:Class = getClass(param1);
         if(!_loc2_)
         {
            return null;
         }
         return new _loc2_() as BitmapData;
      }
      
      public static function getImg(param1:String) : Bitmap
      {
         return new Bitmap(getImgData(param1));
      }
      
      public static function getMc(param1:String) : MovieClip
      {
         var _loc2_:Class = getClass(param1);
         if(!_loc2_)
         {
            return null;
         }
         return new _loc2_() as MovieClip;
      }
      
      public static function getObject(param1:String) : Object
      {
         var _loc2_:Class = getClass(param1);
         if(!_loc2_)
         {
            return null;
         }
         return new _loc2_();
      }
      
      public static function getGlobal_ImgData(param1:String) : BitmapData
      {
         var _loc3_:Class = null;
         var _loc2_:BitmapData = dic[param1];
         if(!_loc2_)
         {
            _loc3_ = getClass(param1);
            _loc2_ = new _loc3_() as BitmapData;
            dic[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      public static function getGlobal_Img(param1:String) : Bitmap
      {
         return new Bitmap(getGlobal_ImgData(param1));
      }
   }
}

