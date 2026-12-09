package game.xmlParsers.exchange
{
   import game.manager.XmlManager;
   
   public class IntegralExchangeManager
   {
      
      private static var _instance:IntegralExchangeManager;
      
      public static const TYPE_RED:int = 1;
      
      public static const TYPE_PURPLE:int = 2;
      
      public static const TYPE_TREASURE:String = "treasure";
      
      public static const TYPE_SMELT:String = "smelt";
      
      public function IntegralExchangeManager()
      {
         super();
      }
      
      public static function get instance() : IntegralExchangeManager
      {
         _instance = _instance || new IntegralExchangeManager();
         return _instance;
      }
      
      public function teasureIntegralByQuality(param1:int) : Array
      {
         var _loc6_:Array = null;
         var _loc2_:String = String(XmlManager.getXml("exchange").exchange.@teasureIntegral);
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = String(_loc3_[_loc5_]).split("|");
            if(_loc6_[0] == param1)
            {
               return _loc6_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public function getIntegralList(param1:String) : Array
      {
         var _loc7_:Array = null;
         var _loc2_:String = "";
         if(param1 == TYPE_TREASURE)
         {
            _loc2_ = String(XmlManager.getXml("exchange").exchange.@teasureIntegral);
         }
         else if(param1 == TYPE_SMELT)
         {
            _loc2_ = String(XmlManager.getXml("exchange").exchange.@gradeIntegral);
         }
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Array = [];
         var _loc6_:uint = 0;
         while(_loc6_ < _loc4_)
         {
            if(String(_loc3_[_loc6_]) != "")
            {
               _loc7_ = String(_loc3_[_loc6_]).split("|");
               _loc5_.push(this.createIntegralData(param1,_loc7_));
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      private function createIntegralData(param1:String, param2:Array) : Object
      {
         var _loc3_:Object = {};
         _loc3_.iconIndex = param2[0];
         if(param1 == TYPE_SMELT)
         {
            _loc3_.integralType = param2[1];
            _loc3_.integral = param2[2];
         }
         else if(param1 == TYPE_TREASURE)
         {
            _loc3_.redIntegral = param2[1];
            _loc3_.purpleIntegral = param2[2];
         }
         return _loc3_;
      }
      
      public function getCostScoreByTempID(param1:int, param2:String) : Array
      {
         var _loc7_:Array = null;
         var _loc3_:String = "";
         if(param2 == TYPE_TREASURE)
         {
            _loc3_ = String(XmlManager.getXml("exchange").exchange.@teasureHat_Cloak);
         }
         else if(param2 == TYPE_SMELT)
         {
            _loc3_ = String(XmlManager.getXml("exchange").exchange.@exchangeRingAndMagic);
         }
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = String(_loc4_[_loc6_]).split("|");
            if(_loc7_[2] == param1)
            {
               return _loc7_;
            }
            _loc6_++;
         }
         return null;
      }
      
      public function getExchangeItem(param1:String) : Array
      {
         var _loc7_:Array = null;
         var _loc8_:Object = null;
         var _loc2_:String = "";
         if(param1 == TYPE_SMELT)
         {
            _loc2_ = String(XmlManager.getXml("exchange").exchange.@exchangeRingAndMagic);
         }
         else if(param1 == TYPE_TREASURE)
         {
            _loc2_ = String(XmlManager.getXml("exchange").exchange.@teasureHat_Cloak);
         }
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(String(_loc3_[_loc6_]) != "")
            {
               _loc7_ = String(_loc3_[_loc6_]).split("|");
               _loc8_ = {};
               _loc8_.integralType = _loc7_[0];
               _loc8_.integral = _loc7_[1];
               _loc8_.tempId = _loc7_[2];
               _loc5_.push(_loc8_);
            }
            _loc6_++;
         }
         return _loc5_;
      }
   }
}

