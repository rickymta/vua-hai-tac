package util
{
   public class XMLTool
   {
      
      public function XMLTool()
      {
         super();
      }
      
      public static function getXMLPropertyFromObject(param1:uint, param2:Object, param3:String) : String
      {
         var _loc4_:String = "";
         var _loc5_:XML = param2[param1];
         if(_loc5_)
         {
            _loc4_ = _loc5_["@" + param3];
         }
         return _loc4_;
      }
      
      public static function getXMLFromXML(param1:uint, param2:XML, param3:String) : XML
      {
         var protoData:XML = null;
         var id:uint = param1;
         var xml:XML = param2;
         var propertyName:String = param3;
         protoData = xml.army.(@id == id)[0];
         return protoData;
      }
      
      public static function getXMLListfProperty(param1:XMLList, param2:String) : String
      {
         var _loc3_:String = "";
         if(param1)
         {
            _loc3_ = param1["@" + param2];
         }
         return _loc3_;
      }
      
      public static function getXMLfProperty(param1:XML, param2:String) : String
      {
         var _loc3_:String = "";
         if(param1)
         {
            _loc3_ = param1["@" + param2];
         }
         return _loc3_;
      }
   }
}

