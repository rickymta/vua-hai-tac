package game.xmlParsers.valuableBook
{
   import util.Globalization;
   
   public class ValuableBookManager
   {
      
      public static var bookXML:XMLList;
      
      private static var _nodeXml:XMLList;
      
      public static var bookNodeIdArr:Array = [];
      
      private static var _tipsText:String = "";
      
      public function ValuableBookManager()
      {
         super();
      }
      
      public static function initXMLData(param1:XML) : void
      {
         var _loc2_:XML = null;
         bookXML = param1.valuablebook;
         for each(_loc2_ in bookXML)
         {
            bookNodeIdArr.push(int(_loc2_.@nodeId));
         }
      }
      
      public static function isOpenAll(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         for each(_loc2_ in bookNodeIdArr)
         {
            if(param1.indexOf(_loc2_) == -1)
            {
               return false;
            }
         }
         return true;
      }
      
      public static function getNextNodeTips(param1:Array) : Array
      {
         var nodeId:int = 0;
         var lastNodeIndex:int = 0;
         var openNodeIds:Array = param1;
         if(openNodeIds != null && openNodeIds.length == 0)
         {
            _nodeXml = bookXML.(@nodeId == 1);
            _tipsText = _nodeXml.@openTips;
         }
         else
         {
            for each(nodeId in bookNodeIdArr)
            {
               if(openNodeIds.indexOf(nodeId) != -1)
               {
                  lastNodeIndex = bookNodeIdArr.indexOf(nodeId);
                  if(lastNodeIndex != bookNodeIdArr.length - 1)
                  {
                     _nodeXml = bookXML.(@nodeId == bookNodeIdArr[lastNodeIndex + 1]);
                     _tipsText = _nodeXml.@openTips;
                  }
                  else
                  {
                     _tipsText = Globalization.getString("valueBook.8");
                  }
               }
            }
         }
         return _tipsText.split("|");
      }
      
      public static function isInNodeIds(param1:int) : Boolean
      {
         return bookNodeIdArr.indexOf(param1) != -1 ? true : false;
      }
      
      public static function isLastNode(param1:int) : Boolean
      {
         return param1 == bookNodeIdArr[bookNodeIdArr.length - 1] ? true : false;
      }
      
      public static function transferStr(param1:String) : String
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc2_:String = param1;
         var _loc3_:Array = _loc2_.match(/\{.+?\}/g);
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.replace(/\{|\}/g,"");
            _loc6_ = _loc5_.split("●");
            _loc5_ = "<font color=\'#" + _loc6_[0] + "\'>" + _loc6_[1] + "</font>";
            _loc2_ = _loc2_.replace(_loc4_,_loc5_);
         }
         return _loc2_;
      }
   }
}

