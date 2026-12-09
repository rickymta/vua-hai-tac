package mmo
{
   public final class Config
   {
      
      public static var sessionId:int;
      
      public static var serverID:String;
      
      public static var noTrace:Boolean;
      
      public static var noToken:Boolean;
      
      private static var _serverDebug:Boolean;
      
      private static var _battelDebug:Boolean;
      
      private static var _clientDebug:Boolean = false;
      
      public static var gm:Boolean = false;
      
      public static var scaleValue:int = 10000;
      
      private static var _mainURL:String = "";
      
      private static var _mainAssetsPath:String = "";
      
      public static const openSlotItem:int = 120009;
      
      public static const openDepotSlotItem:int = 120035;
      
      public static const overExpRate:int = 5000;
      
      public static const TOPLIMIT_TREASURE:int = 4;
      
      public static const TOPLIMIT_SOUL:int = 8;
      
      public static const TOPLIMIT_KITCHEN:int = 1;
      
      public static const TOPLIMIT_SMELT:int = 5;
      
      public static const TOPLIMIT_ALLBLUE_COLLECT:int = 7;
      
      public static const TOPLIMIT_ALLBLUE_BREED:int = 10;
      
      public static const TOPLIMIT_ORDER_TIMES:int = 11;
      
      public static const TOPLIMIT_CRUISE_TIMES:int = 12;
      
      public static const MAX_REBIRTHNUM:int = 999;
      
      public static const OPEN_RANK_LEVEL:int = 20;
      
      public static const REASOURCE_HOLD_OPENNEED:int = 50000;
      
      public static const DEVIL_MAX_NUM:int = 3;
      
      public static const SERVERIDS:Array = ["game002","game003","game004","game005","game006","game007","game008","game009","game010","game011","game012","game013"];
      
      public function Config()
      {
         super();
      }
      
      public static function get clientDebug() : Boolean
      {
         return _clientDebug;
      }
      
      public static function set clientDebug(param1:Boolean) : void
      {
         _clientDebug = param1;
      }
      
      public static function get serverDebug() : Boolean
      {
         return _serverDebug;
      }
      
      public static function get battelDebug() : Boolean
      {
         return _battelDebug;
      }
      
      public static function set battelDebug(param1:Boolean) : void
      {
         _battelDebug = param1;
      }
      
      public static function set serverDebug(param1:Boolean) : void
      {
         _serverDebug = param1;
      }
      
      public static function get mainURL() : String
      {
         return _mainURL;
      }
      
      public static function set mainURL(param1:String) : void
      {
         _mainURL = param1;
      }
      
      public static function get mainAssetsPath() : String
      {
         return _mainAssetsPath;
      }
      
      public static function set mainAssetsPath(param1:String) : void
      {
         _mainAssetsPath = param1;
      }
      
      public static function getXMLPath() : String
      {
         return _mainAssetsPath + "/assets/xmls/";
      }
      
      public static function getBitmapPath() : String
      {
         return _mainAssetsPath + "/assets/bitmaps/";
      }
      
      public static function getSWFPath() : String
      {
         return _mainAssetsPath + "/assets/swfs/";
      }
      
      public static function getSoundPath() : String
      {
         return _mainAssetsPath + "/assets/sounds/";
      }
      
      public static function getModulePath() : String
      {
         return _mainAssetsPath + "/modules/";
      }
      
      public static function getBattlePath() : String
      {
         return _mainAssetsPath + "/battle/";
      }
   }
}

