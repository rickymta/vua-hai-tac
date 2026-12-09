package util
{
   public class HTMLForTextField
   {
      
      public function HTMLForTextField()
      {
         super();
      }
      
      public static function getFontTag(param1:String = "", param2:uint = 16777215, param3:uint = 0, param4:String = null) : String
      {
         var _loc7_:String = null;
         var _loc5_:String = "<font ";
         var _loc6_:String = "";
         if(param3 > 0)
         {
            _loc6_ = " size=\'" + param3 + "\' ";
            _loc5_ += _loc6_;
         }
         if(param4 != null)
         {
            _loc7_ = " face=\'" + param4 + "\' ";
            _loc5_ += _loc7_;
         }
         var _loc8_:String = "color=\'#" + param2.toString(16) + "\' ";
         _loc5_ += _loc8_;
         _loc5_ = _loc5_ + ">";
         _loc5_ = _loc5_ + param1;
         return _loc5_ + "</font>";
      }
      
      public static function getHerfTag(param1:String, param2:String, param3:String = "_blank") : String
      {
         return "<a href=\'" + param2 + "\' target=\'" + param3 + "\' >" + param1 + "</a>";
      }
      
      public static function getBoldTag(param1:String = "") : String
      {
         return "<b>" + param1 + "</b>";
      }
      
      public static function getUnderlineTag(param1:String = "") : String
      {
         return "<u>" + param1 + "</u>";
      }
   }
}

